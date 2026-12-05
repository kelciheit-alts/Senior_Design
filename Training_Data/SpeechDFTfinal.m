clear;clc;
%% Initialization
dataFolder = fullfile(fileparts(mfilename('fullpath')), 'Clean_Inputs');

folders = ["Open #1", "Close #2", "Pinch #3", "Point #4", ...
           "Grab #5", "Soft #6", "Gentle #7", "Medium #8", ...
           "Hard #9", "Balloon #10"];

fs = 48000;
Nf = 2048;
numClasses = numel(folders);

TP = [];  % Training pattern features
T  = [];  % One-hot target labels

TT=[]; % test pattern features
TL=[]; % test target vectors (desired)

rng(1); % SEED

for folderNum = 1:numClasses
    label = 0.1 * ones(1, numClasses);
    label(folderNum) = 0.9;

    for prefix = ["KC", "KK", "AA"]
        % Splitting training and testing samples randomly
        if prefix == "AA" && folderNum > 5 % Temp since Tony only has first 5 commands
            continue
        end
        
        clipOrder = randperm(5);
        trainClips = clipOrder(1:4);
        testClips  = clipOrder(5);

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
            if ismember(fileNum, trainClips)
                nExamples = 25;
                isTraining = true;
            else
                nExamples = 10;
                isTraining = false;
            end

            maxStart = floor(Nf / 10);
            starts = randi(maxStart, 1, nExamples);
            
            for i = 1:nExamples
                Ak = abs(speechPMFCC(x(starts(i):end), Nf, fs));

                if isTraining
                    TP = [TP; Ak(:)'];
                    T = [T; label];
                else
                    TT = [TT; Ak(:)'];
                    TL = [TL; label];
                end
            end
        end
    end
end

TP=TP';TT=TT';T=T';TL=TL';
TD=[0*ones(1,25) 1*ones(1,25) 2*ones(1,25) 3*ones(1,25) 4*ones(1,25) 5*ones(1,25) 6*ones(1,25) 7*ones(1,25) 8*ones(1,25) 9*ones(1,25)];
TD=TD';
TLD=[0*ones(1,10) 1*ones(1,10) 2*ones(1,10) 3*ones(1,10) 4*ones(1,10) 5*ones(1,10) 6*ones(1,10) 7*ones(1,10) 8*ones(1,10) 9*ones(1,10)];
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