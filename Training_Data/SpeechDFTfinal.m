clear;clc;
%% Initialization
dataFolder = fullfile(fileparts(mfilename('fullpath')), 'Clean_Inputs');

folders = ["Open #1", "Close #2", "Pinch #3", "Point #4", ...
           "Grab #5", "Soft #6", "Gentle #7", "Medium #8", ...
           "Hard #9", "Balloon #10", "Noise"];

commandFolders = folders(1:10);
numClasses = numel(folders);

% Noise had a different naming convention
%{
noiseFolder = fullfile(dataFolder, "Noise");
noiseNames = ["OMch01","OMch02","OMch03","OMch04", ...
              "OMch05","OMch06","OMch07","OMch08", ...
              "SCch01","SCch02","SCch03","SCch04", ...
              "SCch05","SCch06","SCch07"];

noise = struct();

for k = 1:numel(noiseNames)
    name = noiseNames(k);
    filepath = fullfile(noiseFolder, name + ".mat");

    if ~isfile(filepath)
        error("Noise file not found: %s", filepath);
    end

    S = load(filepath);
    if ~isfield(S, name)
        error("Variable '%s' not found inside %s", name, filepath);
    end

    noise.(name) = S.(name);
end
%}

% audio parameters
fs = 48000;
Nf = 2048;

TP = [];  % Training pattern features
T  = [];  % One-hot target labels

TT = []; % test pattern features
TL = []; % test target vectors (desired)

rng(1); % SEED

for folderNum = 1:numel(commandFolders)
    for prefix = ["KC", "KK", "AA"]

        for fileNum = 1:5
            variableName = sprintf('%s_%d_%d', prefix, folderNum, fileNum);
            filepath = fullfile(dataFolder, folders(folderNum), ...
                                [variableName '.mat']);

            if ~isfile(filepath)
                warning('File not found: %s', filepath);
                continue
            end
            
            %% Normalization
            S = load(filepath);
            if ~isfield(S, variableName)
                warning('Variable %s missing from %s', variableName, filepath);
                continue
            end

            x = S.(variableName);
            x = x(:);
            x = x - mean(x);

            peak = max(abs(x));
            if peak > 0
                x = x / peak;
            end

            %% Labeling
            % assigining between training and testing

            maxStart = numel(x) - Nf + 1;
            label = 0.1 * ones(1, numClasses);
            label(folderNum) = 0.9;

            if (prefix == "KC"|| prefix == "AA")
                starts = randi(maxStart, 1, 25);

                for i = 1:numel(starts)
                    segment = x(starts(i):starts(i) + Nf - 1);
                    Ak = abs(speechPMFCC(segment, Nf, fs));
                    TP = [TP; Ak(:)'];
                    T = [T; label];
                end
            else
                starts = randi(maxStart, 1, 10);

                for i = 1:numel(starts)
                    segment = x(starts(i):starts(i) + Nf - 1);
                    Ak = abs(speechPMFCC(segment, Nf, fs));
                    TT = [TT; Ak(:)'];
                    TL = [TL; label];
                end
            end
        end
    end
end
%% Noise
%{
noiseTrainingSignals = {noise.OMch03,noise.OMch04,noise.OMch05,noise.OMch06,...
    noise.OMch07,noise.OMch08,noise.SCch04,noise.SCch05,noise.SCch06,noise.SCch07};

noiseTestingSignals  = {noise.OMch01,noise.OMch02,noise.SCch01,noise.SCch02,noise.SCch03};

noiseLabel = 0.1 * ones(1, numClasses);
noiseLabel(11) = 0.9;

for k = 1:numel(noiseTrainingSignals)
    x = noiseTrainingSignals{k}(:);
    x = x - mean(x);
    peak = max(abs(x));
    if peak > 0
        x = x / peak;
    end

    maxStart = numel(x) - Nf + 1;
    if maxStart < 1
        warning('Training noise recording %d is too short.', k);
        continue
    end

    starts = randi(maxStart, 1, 25);
    for i = 1:numel(starts)
        segment = x(starts(i):starts(i)+Nf-1);
        Ak = abs(speechPMFCC(segment, Nf, fs));
        TP = [TP; Ak(:)'];
        T = [T; noiseLabel];
    end
end

for k = 1:numel(noiseTestingSignals)
    x = noiseTestingSignals{k}(:);
    x = x - mean(x);
    peak = max(abs(x));
    if peak > 0
        x = x / peak;
    end

    maxStart = numel(x) - Nf + 1;
    if maxStart < 1
        warning('Testing noise recording %d is too short.', k);
        continue
    end

    starts = randi(maxStart, 1, 10);
    for i = 1:numel(starts)
        segment = x(starts(i):starts(i)+Nf-1);
        Ak = abs(speechPMFCC(segment, Nf, fs));
        TT = [TT; Ak(:)'];
        TL = [TL; noiseLabel];
    end
end
%}

%% plot the data 
figure;
plot(KC2_1);
title('Raw Signal: KC2_1');

figure;
plot(KK8_2);
title('Raw Signal: KK8_2');

%% Compute and automatically plot the MFCCs
figure;
mfcc(KC2_1, fs);
title('MFCC: KC2_1');

figure;
mfcc(KK8_2, fs);
title('MFCC: KK8_2');

%% Saving Labels and Training/Testing Sets
ns=5; % # of samples
np=2; % # of people
TP=TP';TT=TT';T=T';TL=TL';
TD=[0*ones(1,ns*np*25) 1*ones(1,ns*np*25) 2*ones(1,ns*np*25) 3*ones(1,ns*np*25) ...
    4*ones(1,ns*np*25) 5*ones(1,ns*np*25) 6*ones(1,ns*np*25) 7*ones(1,ns*np*25) ...
    8*ones(1,ns*np*25) 9*ones(1,ns*np*25) 10*ones(1,ns*np*25)];
TD=TD';
np=1; % # of people
TLD=[0*ones(1,ns*np*10) 1*ones(1,ns*np*10) 2*ones(1,ns*np*10) 3*ones(1,ns*np*10) ...
     4*ones(1,ns*np*10) 5*ones(1,ns*np*10) 6*ones(1,ns*np*10) 7*ones(1,ns*np*10) ...
     8*ones(1,ns*np*10) 9*ones(1,ns*np*10) 10*ones(1,ns*np*10)];
TLD=TLD';
save('../Train_Model/TP.mat');
save('../Train_Model/TT.mat');
save('../Train_Model/T.mat'); % for MATLAB ANN
save('../Train_Model/TL.mat'); % for MATLAB ANN
save('../Train_Model/TD.mat');
save('../Train_Model/TLD.mat');


%%%%%%%%%%%%%%%%%%%%%
%% LOCAL FUNCTIONS %%
%%%%%%%%%%%%%%%%%%%%%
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