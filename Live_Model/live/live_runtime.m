clear; clear s; clc; close all;

%% Initialization
load('..\..\Train_Model\trainedCNN.mat')

ANN = 0; CNN = 1; % manually selects which model is chosen above

%s = serialport('COM3',9600); % create serial communication object
%pause(2);
%cleanup = onCleanup (@() clear('s')); % cleanup connection

% STFT parameters
frameDuration = 0.064;     % 64 ms
hopDuration   = 0.016;     % 16 ms

% GCC-PHAT parameters
maxDelaySeconds = 0.0015;  % Maximum inter-channel delay
activityThresholdDB = -35; % Speech activity threshold

% Target speaker selection
delayBinWidth =6;% 1.5;    % Delay clustering resolution
targetTolerance = 1.25;    % Delay tolerance in samples

% MVDR parameters
diagonalLoading = 1e-3;

% Wiener post-filter
gainFloor = 0.08;
frequencySmoothLength = 5;

% Diagnostic plotting
showPlots = true;

%% Live Microphone Setup
fs = 48000;              % Microphone sample rate
frameLength = 48000 * 2; % Capture 2 seconds of live audio per prediction
speechThreshold = 0.015; % Background noise filter

% Create the audio recorder object
deviceReader = audioDeviceReader('SampleRate', fs, ...
                                 'SamplesPerFrame', frameLength, ...
                                 'NumChannels', 2);
setup(deviceReader);     % Warm up the audio hardware

disp('Live microphone listening... Press Ctrl+C in the command window to stop.');

%% Push-To-Talk State Configuration
global isRecording;
isRecording = false;


%% Runtime
Nf = 2048;
while true
    % 1. Acquire Live Audio Data
    disp('Listening for audio input...');
    x_stereo = deviceReader(); % Captures a 2-second chunk of audio
    
    % Check if the captured audio is mostly silence to avoid false triggers
    rmsEnergy = rms(x_stereo);

    if rmsEnergy < speechThreshold
        continue; 
    end
    
    disp('Processing voice input...');

    % 2. Normalize and Preprocess Audio
    nn=0.0*randn(2,length(x_stereo(:,1)))';
    xL = x_stereo(:,1)+nn(:,1);
    xR = x_stereo(:,2)+nn(:,2);
    
    % Remove DC components
    xL = xL - mean(xL);
    xR = xR - mean(xR);

    xL = xL / max(abs(xL));
    xR = xR / max(abs(xR));
    
    % Random offset logic
    st = floor(rand * Nf / 10) + 1;
    xL = xL(st:length(xL));
    xR = xR(st:length(xR));

    %% 3. STFT PARAMETERS

    Nfft = 2^nextpow2(round(frameDuration*fs));
    hop  = round(hopDuration*fs);
    
    if mod(Nfft,2) ~= 0
        Nfft = Nfft + 1;
    end
    
    nFreq = Nfft/2 + 1;
    
    % Square-root Hamming window
    n = (0:Nfft-1)';
    win = sqrt(0.54 - 0.46*cos(2*pi*n/Nfft));
    
    fprintf('FFT length: %d\n',Nfft);
    fprintf('Hop size: %d samples\n',hop);
    
    %% 4. COMPUTE TWO-CHANNEL STFT
    
    XL = localSTFT(xL,Nfft,hop,win);
    XR = localSTFT(xR,Nfft,hop,win);
    
    [nFreqCheck,nFrames] = size(XL);
    
    assert(nFreqCheck == nFreq,'Unexpected STFT dimension.');
    
    fprintf('Number of STFT frames: %d\n',nFrames);
    
    %% 5. SPEECH ACTIVITY DETECTION
    
    frameEnergy = zeros(1,nFrames);
    
    for m = 1:nFrames
        frameEnergy(m) = sqrt(mean( ...
            abs(XL(:,m)).^2 + abs(XR(:,m)).^2));
    end
    
    maxEnergy = max(frameEnergy);
    
    if maxEnergy < 1e-10
        error('Input audio appears to be silent.');
    end
    
    energyDB = 20*log10(frameEnergy/(maxEnergy+eps)+eps);
    
    speechActive = energyDB > activityThresholdDB;
    
    if nnz(speechActive) < 3
        error('Insufficient active speech frames.');
    end
    
    fprintf('Active speech frames: %d / %d\n', ...
        nnz(speechActive),nFrames);
    
    %% 6. GCC-PHAT TIME-DELAY ESTIMATION
    
    maxLag = min(round(maxDelaySeconds*fs),Nfft/4);
    
    delayEstimates = nan(1,nFrames);
    
    for m = 1:nFrames
    
        if ~speechActive(m)
            continue;
        end
    
        XLfull = fft(real(ifft(XL(:,m),Nfft)));
        XRfull = fft(real(ifft(XR(:,m),Nfft)));
    
        % Cross-power spectrum
        crossSpectrum = XRfull .* conj(XLfull);
    
        % PHAT normalization
        crossPHAT = crossSpectrum ./ (abs(crossSpectrum)+eps);
    
        % GCC-PHAT correlation
        gcc = fftshift(real(ifft(crossPHAT)));
    
        lags = (-Nfft/2:Nfft/2-1)';
    
        valid = find(abs(lags) <= maxLag);
    
        [~,ind] = max(abs(gcc(valid)));
    
        peakIndex = valid(ind);
    
        delay = lags(peakIndex);
    
        % Sub-sample parabolic peak interpolation
        if peakIndex > 1 && peakIndex < Nfft
    
            a = abs(gcc(peakIndex-1));
            b = abs(gcc(peakIndex));
            c = abs(gcc(peakIndex+1));
    
            denominator = a - 2*b + c;
    
            if abs(denominator) > eps
                delta = 0.5*(a-c)/denominator;
                delta = max(-0.5,min(0.5,delta));
                delay = delay + delta;
            end
        end
    
        delayEstimates(m) = delay;
    
    end
    
    %% 7. AUTOMATIC DOMINANT SPEAKER ESTIMATION
    
    activeIndices = find(speechActive);
    activeDelays = delayEstimates(activeIndices);
    
    validDelay = isfinite(activeDelays);
    
    activeIndices = activeIndices(validDelay);
    activeDelays = activeDelays(validDelay);
    
    if isempty(activeDelays)
        error('Unable to estimate inter-channel delays.');
    end
    
    % Weighted spatial delay histogram.
    % More energetic frames contribute more strongly.
    
    binID = round(activeDelays/delayBinWidth);
    
    minBin = min(binID);
    maxBin = max(binID);
    
    weights = frameEnergy(activeIndices)';
    
    histogramEnergy = accumarray(binID'-minBin+1,weights,[maxBin-minBin+1,1],@sum,0);
    
    [~,dominantBin] = max(histogramEnergy);
    
    dominantDelayBin = dominantBin + minBin - 1;
    
    candidateFrames = ...
        abs(binID-dominantDelayBin) <= 1;
    
    if ~any(candidateFrames)
        error('Unable to identify dominant speaker.');
    end
    
    % Refine dominant delay using the median.
    targetDelay = median(activeDelays(candidateFrames));
    
    % Identify frames associated with the selected speaker.
    targetFrames = false(1,nFrames);
    
    targetFrames(activeIndices) = ...
        abs(activeDelays-targetDelay) <= targetTolerance;
    
    interferenceFrames = speechActive & ~targetFrames;
    
    if nnz(targetFrames) < 3
        warning('Target speaker estimate is weak.');
        targetFrames(activeIndices(candidateFrames)) = true;
        interferenceFrames = speechActive & ~targetFrames;
    end
    
    fprintf('\nTarget speaker spatial delay: %.3f samples\n', ...
        targetDelay);
    
    fprintf('Target delay: %.3f ms\n', ...
        1000*targetDelay/fs);
    
    fprintf('Estimated target frames: %d\n',nnz(targetFrames));
    fprintf('Estimated interference frames: %d\n', ...
        nnz(interferenceFrames));
    
    if nnz(interferenceFrames) < 3
        warning(['Few competing-speaker frames detected. ', ...
            'Separation performance may be limited.']);
    end
    
    %% 8. MVDR BEAMFORMING
    
    Y = zeros(nFreq,nFrames);
    
    % Use non-target speech frames to estimate interference covariance.
    noiseIndices = find(interferenceFrames);
    
    % Fallback when no reliable interference-only frames exist.
    if numel(noiseIndices) < 3
        noiseIndices = find(speechActive);
    end
    
    frequencies = (0:nFreq-1)'*fs/Nfft;
    
    for k = 1:nFreq
    
        % Estimate interference covariance matrix
        Rn = zeros(2,2);
    
        for ii = 1:numel(noiseIndices)
    
            m = noiseIndices(ii);
    
            v = [XL(k,m); XR(k,m)];
    
            Rn = Rn + v*v';
    
        end
    
        Rn = Rn/(numel(noiseIndices)+eps);
    
        % Diagonal loading
        loadValue = diagonalLoading * ...
            max(real(trace(Rn))/2,1e-10);
    
        Rn = Rn + loadValue*eye(2);
    
        % Target steering vector
        omega = 2*pi*frequencies(k)/fs;
    
        a = [1; exp(-1i*omega*targetDelay)];
    
        % MVDR weights
        u = Rn\a;
    
        denominator = real(a'*u);
    
        if denominator < 1e-12
            w = a/2;
        else
            w = u/(denominator+eps);
        end
    
        % Beamformer output
        for m = 1:nFrames
    
            v = [XL(k,m); XR(k,m)];
    
            Y(k,m) = w'*v;
    
        end
    
    end
    
    fprintf('MVDR beamforming completed.\n');
    
    %% 9. WIENER POST-FILTER
    
    % Estimate target and interference power after beamforming.
    
    targetIndices = find(targetFrames);
    noiseIndices = find(interferenceFrames);
    
    if numel(targetIndices) < 3
        targetIndices = find(speechActive);
    end
    
    if numel(noiseIndices) < 3
        % Conservative fallback: do not estimate aggressive suppression.
        noisePower = 0.05*mean(abs(Y).^2,2);
    else
        noisePower = mean(abs(Y(:,noiseIndices)).^2,2);
    end
    
    targetObservedPower = ...
        mean(abs(Y(:,targetIndices)).^2,2);
    
    % Nonnegative target power estimate
    targetPower = max(targetObservedPower-noisePower,0);
    
    % Wiener gain
    wienerGain = targetPower ./ ...
        (targetPower+noisePower+eps);
    
    % Smooth gains across frequency
    filterLength = frequencySmoothLength;
    
    kernel = ones(filterLength,1)/filterLength;
    
    wienerGain = conv(wienerGain,kernel,'same');
    
    % Prevent excessive suppression
    wienerGain = max(gainFloor,min(1,wienerGain));
    
    % Apply spectral gain
    Yenhanced = Y .* repmat(wienerGain,1,nFrames);
    
    fprintf('Wiener post-filter completed.\n');
    
    %% 10. INVERSE STFT
    
    y = localISTFT(Yenhanced,Nfft,hop,win,length(xL));
    
    % Remove DC offset
    y = y - mean(y);
    
    % Prevent digital clipping
    peak = max(abs(y));
    
    if peak > 0.99
        y = 0.99*y/peak;
    end
    
    % 3. Extract Features and Predict
    if ANN
        Ak = abs(speechPMFCC(y, Nf, fs));
        cls = classify(convnet, Ak);
        cls = double(cls);
    elseif CNN
        Ak = abs(speechPMFCC(y, Nf, fs));
        cls = classify(convnet, [Ak Ak]); % Input twice as required by your network
        cls = double(cls);
    end
    
    % 4. Output Actions (Serial Writing & Playback)
    fprintf('Predicted Class: %d\n', cls);
    
    if cls == 1
        fprintf('open\n');
        %write(s, '1', "char");
        pause(2);
    elseif cls == 2
        fprintf('close\n');
        %write(s, '2', "char");
        pause(2);
    elseif cls == 3
        fprintf('pinch\n');
        %write(s, '3', "char");
        pause(2);
    elseif cls == 4
        fprintf('grab -> open\n');
        %write(s, '4', "char"); % fix very temp until open is retrained
        pause(2);
    elseif cls == 5
        fprintf('point\n');
        %write(s, '5', "char");
        pause(2);
    elseif cls == 6
        fprintf('soft\n');
        %write(s, '5', "char");
        pause(2);
    elseif cls == 7
        fprintf('gentle\n');
        %write(s, '5', "char");
        pause(2);
    elseif cls == 8
        fprintf('medium\n');
        %write(s, '5', "char");
        pause(2);
    elseif cls == 9
        fprintf('hard\n');
        %write(s, '5', "char");
        pause(2);
    elseif cls == 10
        fprintf('balloon\n');
        %write(s, '5', "char");
        pause(2);
    end
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    function y=sigmoid1d(x)
        y=1./(1+exp(-x));
    end
    function yp=dsigmoid1d(x)
        y=1./(1+exp(-x));
        yp=y.*(1-y);
    end
    
    function MFCCk=speechPMFCC(x,Nf,Fs)
    nn=floor(log2(length(x)));nL=2^nn;
    x=x(1:nL); % power of 2;
    nseg=2*nL/Nf -1; % 50% overlap
    for i=1:nseg
      spch(:,i)=x((i-1)*Nf/2+1:(i-1)*Nf/2+Nf);
      spch(:,i)=spch(:,i).*hamming(Nf); % windowed sequence 
      spch(:,i)=abs(fft(spch(:,i)))/Nf;
      x(i,1:Nf/2)=spch(1:Nf/2,i)';
    end
    flow=300;
    fhigh=4000;
    nfft=Nf;
    n=27; %number of linespacing = (number of filter banks +2)
    %K=(nfft/2)+1;
    %Filter bank computation
    %MEL frequency estimation
    mlow=1125*log(1+(flow/700));
    mhigh=1125*log(1+(fhigh/700));
    Mel=linspace(mlow,mhigh,n);
    %converting back to Frequency domain
    for i=1:length(Mel)
        h(i)=700*(exp(Mel(i)/1125)-1);
        f(i) = floor((nfft+1)*h(i)/Fs);
    end
    H=zeros(26,Nf/2);
    
    %generation Of filter Banks
        for m =2:(n-1)
               for k=f(m-1):f(m)
                    H(m-1,k)=(k-f(m-1))/(f(m)-f(m-1));
               end
               for k=f(m)+1:f(m+1)
                    H(m-1,k)=(f(m+1)-k)/(f(m+1)-f(m));
               end
        end
        %applying filter bank to Power spectrum
        E=H*x';
        for i=1:(n-2)
         MFCCk(i,:)=sum(E(i,:));
        end
        %Elog=log2(Esum);
        %MFCCk=dct(Elog') %since Elog(1)=infinity i am skipping it to calculate dct
    end
    
    
    function Ak=speechPspectrum(x,Nf)
    nn=floor(log2(length(x)));nL=2^nn;
    x=x(1:nL); % power of 2;
    nseg=2*nL/Nf -1; % 50% overlap
    for i=1:nseg
      spch(:,i)=x((i-1)*Nf/2+1:(i-1)*Nf/2+Nf);
      spch(:,i)=spch(:,i).*hamming(Nf); % windowed sequence 
      spch(:,i)=abs(fft(spch(:,i)))/Nf;
    end
      Ak=abs(sum(spch'))/nseg; %
      Ak=Ak';
    end

    function S = localSTFT(x,Nfft,hop,win)

    x = x(:);

    % Zero padding
    xpad = [zeros(Nfft,1); x; zeros(Nfft,1)];

    starts = 1:hop:(length(xpad)-Nfft+1);

    nFrames = length(starts);

    S = zeros(Nfft/2+1,nFrames);

    for m = 1:nFrames

        idx = starts(m):starts(m)+Nfft-1;

        frame = xpad(idx).*win;

        spectrum = fft(frame,Nfft);

        S(:,m) = spectrum(1:Nfft/2+1);

    end

    end
    
    function y = localISTFT(S,Nfft,hop,win,originalLength)

    nFrames = size(S,2);

    xLength = Nfft + ...
        (nFrames-1)*hop + Nfft;

    output = zeros(xLength,1);
    normalization = zeros(xLength,1);

    for m = 1:nFrames

        % Reconstruct Hermitian spectrum
        fullSpectrum = zeros(Nfft,1);

        fullSpectrum(1:Nfft/2+1) = S(:,m);

        fullSpectrum(Nfft/2+2:end) = ...
            conj(S(Nfft/2:-1:2,m));

        frame = real(ifft(fullSpectrum));

        idx = (m-1)*hop+1:(m-1)*hop+Nfft;

        output(idx) = output(idx)+frame.*win;

        normalization(idx) = ...
            normalization(idx)+win.^2;

    end

    output = output./max(normalization,1e-10);

    % Remove initial and final padding
    y = output(Nfft+1:Nfft+originalLength);

    end