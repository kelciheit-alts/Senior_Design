clear all; close all; clc

%% BSS 
%clean = 1;

%[y1,Fs] = audioread('ClippedRecordings/KK3.wav');
%[y2,~] = audioread('ClippedRecordings/AT2.wav');

%audio = {y1, y2};
%[sh1,sh2] = bssICA24(50,audio,clean);

%[y1,~] = audioread('ClippedRecordings/KK1.wav');
%[y2,~] = audioread('ClippedRecordings/AT3.wav');

%audio = {y1, y2};
%[sh3,sh4] = bssICA24(50,audio,clean);

%[y1,~] = audioread('ClippedRecordings/KK2.wav');
%[y2,~] = audioread('ClippedRecordings/AT2.wav');

%audio = {y1, y2};
%[sh5,sh6] = bssICA24(50,audio,clean);

%% Raw Training
load 'ClippedRecordings/AT1.mat'
load 'ClippedRecordings/AT2.mat'
load 'ClippedRecordings/AT3.mat'
load 'ClippedRecordings/AT4.mat'

%% Data normalization
AT1=(AT1-mean(AT1)); AT1=AT1/max(abs(AT1)); 
AT2=(AT2-mean(AT2)); AT2=AT2/max(abs(AT2));
AT3=(AT3-mean(AT3)); AT3=AT3/max(AT3);
AT4=(AT4-mean(AT4)); AT4=AT4/max(AT4);

% plot the data 
subplot(4,1,1),plot(AT1);
subplot(4,1,2),plot(AT2);
subplot(4,1,3),plot(AT3);
subplot(4,1,4),plot(AT4);
fs=48000;
Nf=2048; % frame size
st_1=floor(rand(1,25)*Nf/10)+1;
st_2=floor(rand(1,25)*Nf/10)+1;
st_3=floor(rand(1,25)*Nf/10)+1;
st_4=floor(rand(1,25)*Nf/10)+1;
TP=[];  % training patern features
T=[];   % taget vectors
for i=1:25
    x=AT1(st_1(i):length(AT1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.9 0.1 0.1 0.1]];
end
for i=1:25
    x=AT2(st_2(i):length(AT2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.9 0.1 0.1]];
end
for i=1:25
    x=AT3(st_3(i):length(AT3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.9 0.1]];
end
for i=1:25
    x=AT4(st_4(i):length(AT4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.9]];
end


st_1=floor(rand(1,10)*Nf/10)+1;
st_2=floor(rand(1,10)*Nf/10)+1;
st_3=floor(rand(1,10)*Nf/10)+1;
st_4=floor(rand(1,10)*Nf/10)+1;

TT=[]; % test pattern features
TL=[]; % test target vectors (desired)
for i=1:10
    x=AT1(st_1(i):length(AT1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.9 0.1 0.1 0.1]];
end
for i=1:10
    x=AT2(st_2(i):length(AT2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.9 0.1 0.1]];
end
for i=1:10
    x=AT3(st_3(i):length(AT3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.9 0.1]];
end
for i=1:10
    x=AT4(st_4(i):length(AT4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.9]];
end


TP=TP';TT=TT';T=T';TL=TL';
TD=[0*ones(1,25) 1*ones(1,25) 2*ones(1,25) 3*ones(1,25)];
TD=TD';
TLD=[0*ones(1,10) 1*ones(1,10) 2*ones(1,10) 3*ones(1,10)];
TLD=TLD';
save TP.mat;
save TT.mat;
save T.mat; % for MATLAB ANN
save TL.mat % for MATLAB ANN
save TD.mat;
save TLD.mat;
sound(AT1,fs);
pause(1)
sound(AT2,fs);
pause(1)
sound(AT3,fs);
pause(1)
sound(AT4,fs);
pause(1)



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


