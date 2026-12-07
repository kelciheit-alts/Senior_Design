classdef speech2new < matlab.System & mat_lab.system.mixin.Propagates
    %% ================================================================
    % TWO-CHANNEL STEREO SPEECH ENHANCEMENT
    % Competing speakers + background noise
    %
    % Input:  c0_0.wav (2-channel WAV)
    % Output: enhanced_mono.wav (1-channel WAV)
    %
    % Classical DSP:
    %   1. STFT
    %   2. GCC-PHAT time-delay estimation
    %   3. Automatic dominant spatial speaker selection
    %   4. Two-channel MVDR beamforming
    %   5. Wiener spectral post-filtering
    %   6. Inverse STFT
    %
    % No neural networks required.
    % ================================================================

    properties (Nontunable)
        WindowLength = 512;
        Overlap = 256;
    end

    % Pre-computed constants or internal states
    properties (Access = private)
        pSTFT
        pISTFT
    end

    methods (Access = protected)
        function setupImpl(obj)
            % Perform one-time calculations, such as computing constants
        end

        function y = stepImpl(obj,u)
            % Implement algorithm. Calculate y as a function of input u and
            % internal states.
            obj.pSTFT = dsp.STFT('Window', hanning(obj.WindowLength), 'OverlapLength', obj.Overlap);
            obj.pISTFT = dsp.ISTFT('Window', hanning(obj.WindowLength), 'OverlapLength', obj.Overlap);
        end
        
        function enhanced_mono = stepImpl(obj, mic_input)
             %% 1. CONFIGURATION
             X = obj.pSTFT(mic_input);

             % STFT parameters
             frameDuration = 0.064;       % 64 ms
             hopDuration   = 0.016;       % 16 ms
            
             % GCC-PHAT parameters
             maxDelaySeconds = 0.0015;    % Maximum inter-channel delay
             activityThresholdDB = -35;  % Speech activity threshold
            
             % Target speaker selection
             delayBinWidth =6;% 1.5;   !!!!Dr. Tan: change this delay width is significant, 11/12,2026      % Delay clustering resolution
             targetTolerance = 1.25;      % Delay tolerance in samples
            
             % MVDR parameters
             diagonalLoading = 1e-3;
            
             % Wiener post-filter
             gainFloor = 0.08;
             frequencySmoothLength = 5;
            
             % Diagnostic plotting
             showPlots = true;
             %% 2. READ STEREO INPUT
             [x, fs] = audioread(inputFile);

             if size(x,2) ~= 2
                error('Input must be a stereo WAV file with exactly two channels.');
             end
             nn=0.0*randn(2,length(x(:,1)))';
             xL = x(:,1)+nn(:,1);
             xR = x(:,2)+nn(:,2);
            
             % Remove DC components
             xL = xL - mean(xL);
             xR = xR - mean(xR);
            
            
             % Equalize channel scale to avoid trivial channel imbalance
             % while preserving their relative spatial information.
             fprintf('Input sampling rate: %d Hz\n',fs);
             fprintf('Input duration: %.2f seconds\n',length(xL)/fs);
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
             enhanced_mono = obj.pISTFT(Y_enhanced);
        end

        function resetImpl(obj)
            % Initialize / reset internal properties
            reset(obj.pSTFT);
            reset(obj.pISTFT);
        end

        %% Simulink Framework Rules
        function num = getNumInputsImpl(~)
            num = 1; % 1 stereo input matrix
        end
        function num = getNumOutputsImpl(~)
            num = 1; % 1 mono output matrix
        end
        function out = getOutputSizeImpl(obj)
            out = [obj.WindowLength, 1];
        end
        function out = getOutputDataTypeImpl(~)
            out = "double";
        end
        function out = isOutputComplexImpl(~)
            out = false;
        end
    end
end
