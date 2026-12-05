clear; close all; clc

fs = 48000;
Nf = 2048;

%% ---------- TRAINING DATA ----------
trainFolder = 'Training_Data/Clean_Inputs';
trainFiles = dir(fullfile(trainFolder,'*.mat'));

trainData = {};
trainNames = {};

for k = 1:length(trainFiles)
    S = load(fullfile(trainFiles(k).folder, trainFiles(k).name));
    fn = fieldnames(S);

    x = S.(fn{1});
    x = x - mean(x);
    x = x ./ max(abs(x));

    trainData{end+1} = x;
    trainNames{end+1} = erase(trainFiles(k).name,'.mat');
end

nTrain = length(trainData);

TP = [];
T = [];

for c = 1:nTrain
    for i = 1:25
        st = floor(rand*Nf/10) + 1;
        x = trainData{c}(st:end);

        Ak = abs(speechPMFCC(x,Nf,fs));
        feats = Ak';

        TP = [TP; feats];

        target = 0.1 * ones(size(feats,1), nTrain);
        target(:,c) = 0.9;
        T = [T; target];
    end
end

TD = [];
for c = 1:nTrain
    TD = [TD; (c-1)*ones(sum(T(:,c)==0.9),1)];
end


%% ---------- TEST DATA (BSS) ----------
testFolder = 'Training_Data/BSS_Outputs';
testFiles = dir(fullfile(testFolder,'*.mat'));

TT = [];
TL = [];
TLD = [];

for k = 1:length(testFiles)

    fname = testFiles(k).name;

    % ignore metadata files if needed
    if startsWith(fname,'names')
        continue
    end

    S = load(fullfile(testFiles(k).folder, fname));
    fn = fieldnames(S);

    x = S.(fn{1});
    x = x - mean(x);
    x = x ./ max(abs(x));

    % extract class index from filename like sh0_1 -> class 0
    tok = regexp(fname,'sh(\d+)_','tokens');

    if isempty(tok)
        continue
    end

    classID = str2double(tok{1}{1}) + 1;

    Ak = abs(speechPMFCC(x,Nf,fs));
    feats = Ak';

    TT = [TT; feats];

    target = 0.1 * ones(size(feats,1), nTrain);
    target(:,classID) = 0.9;
    TL = [TL; target];

    TLD = [TLD; (classID-1)*ones(size(feats,1),1)];
end


%% ---------- FORMAT ----------
TP = TP';
TT = TT';
T = T';
TL = TL';

save TP.mat TP
save TT.mat TT
save T.mat T
save TL.mat TL
save TD.mat TD
save TLD.mat TLD


%% ---------- OPTIONAL PLAYBACK ----------
for k = 1:nTrain
    sound(trainData{k}, fs)
    pause(1)
end


%% =========================================================
function MFCCk = speechPMFCC(x,Nf,Fs)

x = x(:);

nn = floor(log2(length(x)));
nL = 2^nn;

if nL < Nf
    MFCCk = zeros(25,1);
    return
end

x = x(1:nL);

nseg = floor(2*nL/Nf - 1);

if nseg < 1
    MFCCk = zeros(25,1);
    return
end

X = zeros(nseg, Nf/2);

for i = 1:nseg
    sp = x((i-1)*Nf/2 + 1 : (i-1)*Nf/2 + Nf);
    sp = sp .* hamming(Nf);
    sp = abs(fft(sp)) / Nf;
    X(i,:) = sp(1:Nf/2)';
end

flow = 300;
fhigh = 4000;
n = 27;
nfft = Nf;

mlow = 1125*log(1 + flow/700);
mhigh = 1125*log(1 + fhigh/700);
Mel = linspace(mlow,mhigh,n);

for i = 1:length(Mel)
    h(i) = 700*(exp(Mel(i)/1125)-1);
    f(i) = floor((nfft+1)*h(i)/Fs);
end

H = zeros(26,Nf/2);

for m = 2:(n-1)
    for k = f(m-1):f(m)
        H(m-1,k) = (k-f(m-1))/(f(m)-f(m-1));
    end
    for k = f(m)+1:f(m+1)
        H(m-1,k) = (f(m+1)-k)/(f(m+1)-f(m));
    end
end

E = H * X';

for i = 1:(n-2)
    MFCCk(i,:) = sum(E(i,:));
end
end