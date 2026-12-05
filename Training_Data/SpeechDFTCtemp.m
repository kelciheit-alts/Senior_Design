clear;clc;

%% Raw Training
dataFolder = fullfile(fileparts(mfilename('fullpath')), 'Clean_Inputs');

folders = ["Open #1", "Close #2", "Pinch #3", "Point #4", ...
           "Grab #5", "Soft #6", "Gentle #7", "Medium #8", ...
           "Hard #9", "Balloon #10"];

for folderNum = 1:10
    folder = folders(folderNum);

    for prefix = ["KC", "KK"]
        for fileNum = 1:5
            filename = sprintf('%s_%d_%d.mat', prefix, folderNum, fileNum);
            filepath = fullfile(dataFolder, folder, filename);

            if isfile(filepath)
                load(filepath);
            else
                fprintf('Not found: %s\n', filepath);
            end
        end
    end
end


%% Data normalization
%KC_0=(KC_0-mean(KC_0)); KC_0=KC_0/max(abs(KC_0));
%KC_1=(KC_1-mean(KC_1)); KC_1=KC_1/max(abs(KC_1));
%KC_2=(KC_2-mean(KC_2)); KC_2=KC_2/max(abs(KC_2));
%KC_3=(KC_3-mean(KC_3)); KC_3=KC_3/max(abs(KC_3));
%KC_4=(KC_4-mean(KC_4)); KC_4=KC_4/max(abs(KC_4));
%KK_0=(KK_0-mean(KK_0)); KK_0=KK_0/max(abs(KK_0));
%KK_1=(KK_1-mean(KK_1)); KK_1=KK_1/max(abs(KK_1));
%KK_2=(KK_2-mean(KK_2)); KK_2=KK_2/max(abs(KK_2));
%KK_3=(KK_3-mean(KK_3)); KK_3=KK_3/max(abs(KK_3));
%KK_4=(KK_4-mean(KK_4)); KK_4=KK_4/max(abs(KK_4));

% plot the data 
%subplot(5,1,1),plot(KC_0);
%subplot(5,1,2),plot(KC_1);
%subplot(5,1,3),plot(KC_2);
%subplot(5,1,4),plot(KC_3);
%subplot(5,1,5),plot(KC_4);
%figure
%subplot(5,1,1),plot(KK_0);
%subplot(5,1,2),plot(KK_1);
%subplot(5,1,3),plot(KK_2);
%subplot(5,1,4),plot(KK_3);
%subplot(5,1,5),plot(KK_4);

%fs=48000;
%Nf=2048; % frame size
%st_1=floor(rand(1,25)*Nf/10)+1;
%st_2=floor(rand(1,25)*Nf/10)+1;
%st_3=floor(rand(1,25)*Nf/10)+1;
%st_4=floor(rand(1,25)*Nf/10)+1;
%st_5=floor(rand(1,25)*Nf/10)+1;
%st_6=floor(rand(1,25)*Nf/10)+1;
%st_7=floor(rand(1,25)*Nf/10)+1;
%st_8=floor(rand(1,25)*Nf/10)+1;
%st_9=floor(rand(1,25)*Nf/10)+1;
%st_10=floor(rand(1,25)*Nf/10)+1;

TP=[];  % training patern features
T=[];   % taget vectors
% Kelsie
%{
for i=1:25
    x=KC_0(st_1(i):length(KC_0));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.9 0.1 0.1 0.1 0.1]];
end
for i=1:25
    x=KC_1(st_2(i):length(KC_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.9 0.1 0.1 0.1]];
end
for i=1:25
    x=KC_2(st_3(i):length(KC_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.9 0.1 0.1]];
end
for i=1:25
    x=KC_3(st_4(i):length(KC_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.9 0.1]];
end
for i=1:25
    x=KC_4(st_5(i):length(KC_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.9]];
end
%}
% Kate
%{
for i=1:25
    x=KK_0(st_6(i):length(KK_0));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.9 0.1 0.1 0.1 0.1]];
end
for i=1:25
    x=KK_1(st_7(i):length(KK_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.9 0.1 0.1 0.1]];
end
for i=1:25
    x=KK_2(st_8(i):length(KK_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.9 0.1 0.1]];
end
for i=1:25
    x=KK_3(st_9(i):length(KK_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.9 0.1]];
end
for i=1:25
    x=KK_4(st_10(i):length(KK_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.9]];
end

%st_1=floor(rand(1,10)*Nf/10)+1;
%st_2=floor(rand(1,10)*Nf/10)+1;
%st_3=floor(rand(1,10)*Nf/10)+1;
%st_4=floor(rand(1,10)*Nf/10)+1;
%st_5=floor(rand(1,10)*Nf/10)+1;
st_6=floor(rand(1,10)*Nf/10)+1;
st_7=floor(rand(1,10)*Nf/10)+1;
st_8=floor(rand(1,10)*Nf/10)+1;
st_9=floor(rand(1,10)*Nf/10)+1;
st_10=floor(rand(1,10)*Nf/10)+1;

TT=[]; % test pattern features
TL=[]; % test target vectors (desired)
% Kelsie
%{
for i=1:10
    x=KC_0(st_1(i):length(KC_0));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.9 0.1 0.1 0.1 0.1]];
end
for i=1:10
    x=KC_1(st_2(i):length(KC_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.9 0.1 0.1 0.1]];
end
for i=1:10
    x=KC_2(st_3(i):length(KC_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.9 0.1 0.1]];
end
for i=1:10
    x=KC_3(st_4(i):length(KC_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.9 0.1]];
end
for i=1:10
    x=KC_4(st_5(i):length(KC_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.9]];
end
%}
% Kate
for i=1:10
    x=KK_0(st_6(i):length(KK_0));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.9 0.1 0.1 0.1 0.1]];
end
for i=1:10
    x=KK_1(st_7(i):length(KK_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.9 0.1 0.1 0.1]];
end
for i=1:10
    x=KK_2(st_8(i):length(KK_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.9 0.1 0.1]];
end
for i=1:10
    x=KK_3(st_9(i):length(KK_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.9 0.1]];
end
for i=1:10
    x=KK_4(st_10(i):length(KK_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.9]];
end

TP=TP';TT=TT';T=T';TL=TL';
TD=[0*ones(1,25) 1*ones(1,25) 2*ones(1,25) 3*ones(1,25) 4*ones(1,25)];
TD=TD';
TLD=[0*ones(1,10) 1*ones(1,10) 2*ones(1,10) 3*ones(1,10) 4*ones(1,10)];
TLD=TLD';
save TP.mat;
save TT.mat;
save T.mat; % for MATLAB ANN
save TL.mat % for MATLAB ANN
save TD.mat;
save TLD.mat;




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
%}