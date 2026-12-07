close all; clear all; clc
% Machine fault detection using three layer CNN

% TP, TT, T, TL are signal features generated from Program 14.7
load('../Train_Model/TP.mat'); %training samples
load('../Train_Model/TT.mat'); %test samples
load('../Train_Model/T.mat'); % labels for training samples
load('../Train_Model/TL.mat'); %labels for test samples

ns=5; % # of samples
np=2; % # of people

train_x=TP;
test_x=TT;
%train_y =T;
train_y=categorical([0*ones(1,ns*np*25) 1*ones(1,ns*np*25) 2*ones(1,ns*np*25) ...
    3*ones(1,ns*np*25) 4*ones(1,ns*np*25) 5*ones(1,ns*np*25) 6*ones(1,ns*np*25) ...
    7*ones(1,ns*np*25) 8*ones(1,ns*np*25) 9*ones(1,ns*np*25)]);
%test_y=TL;
np=1; % # of people
test_y=categorical([0*ones(1,ns*np*10) 1*ones(1,ns*np*10) 2*ones(1,ns*np*10) ...
    3*ones(1,ns*np*10) 4*ones(1,ns*np*10) 5*ones(1,ns*np*10) 6*ones(1,ns*np*10) ...
    7*ones(1,ns*np*10) 8*ones(1,ns*np*10) 9*ones(1,ns*np*10)]);
layers = [sequenceInputLayer(25)
     convolution1dLayer(3, 16, 'Padding', 'same')
     tanhLayer
     maxPooling1dLayer(2, 'Padding', 'same')
     convolution1dLayer(3,10, 'Padding', 'same')
     sigmoidLayer
     maxPooling1dLayer(2, 'Padding', 'same')
    fullyConnectedLayer(160)
    tanhLayer
    fullyConnectedLayer(80)
    sigmoidLayer
    fullyConnectedLayer(10)
    softmaxLayer
    classificationLayer];

options = trainingOptions('adam',...
    'MaxEpochs',6000,...
    'MiniBatchSize',50,...
    'Plots','training-progress');
convnet = trainNetwork(train_x,train_y,layers,options);
%convnet = trainnet(train_x,train_y,layers,options);
class=classify(convnet,test_x);
plotconfusion(test_y,class);
class=double(class);
test_y=double(test_y);
accuracy=(sum(class==test_y)./numel(test_y))

save('../Train_Model/trainedCNN.mat', 'convnet');

disp('hit Enter key to do the test')
pause

flag = 1;
while (flag == 1)
    disp('load data=');
    xx=input("0 (end),1,2,3,4,5,6,7,8,9,10=>");
    if xx == 0
        flag = 0;
        break;
    end
    if xx ==1
       load('../Training_Data/Clean_Inputs/.mat_old/KK_0.mat')
       x=KK_0;
    end
    if xx==2
       load('../Training_Data/Clean_Inputs/.mat_old/KK_1.mat')
       x=KK_1;
    end
    if xx ==3
       load('../Training_Data/Clean_Inputs/.mat_old/KK_2.mat')
       x=KK_2;
    end
    if xx == 4
       load('../Training_Data/Clean_Inputs/.mat_old/KK_3.mat')
       x=KK_3;
    end
    if xx == 5
       load('../Training_Data/Clean_Inputs/.mat_old/KK_4.mat')
       x=KK_4;
    end
    if xx == 6
       load('../Training_Data/Clean_Inputs/Soft #6/KC_6_1.mat')
       x=KC_6_1;
    end
    if xx == 7
       load('../Training_Data/Clean_Inputs/Gentle #7/AA_7_4.mat')
       x=AA_7_4;
    end
    if xx == 8
       load('../Training_Data/Clean_Inputs/Medium #8/KK_8_4.mat')
       x=KK_8_4;
    end
    if xx == 9
       load('../Training_Data/Clean_Inputs/Hard #9/KC_9_1.mat')
       x=KC_9_1;
    end
    if xx == 10
       load('../Training_Data/Clean_Inputs/Balloon #10/KK_10_2.mat')
       x=KK_10_2;
    end
    
    Nf=2048;
    x=x-mean(x);x=x/max(abs(x));
    st=floor(rand*Nf/10)+1;
    x=x(st:length(x));
    fs=48000;
        Ak=abs(speechPMFCC(x,Nf,fs));
        class=classify(convnet,[Ak Ak]); % for some reasons need input twice
    fs=48000;
    class=double(class);

    % play the sound
    if class == 1
        sound(KK_0/max(abs(KK_0)),fs);
    elseif class == 2
        sound(KK_1/max(abs(KK_1)),fs);
    elseif class == 3
        sound(KK_2/max(abs(KK_2)),fs);
    elseif class == 4
        sound(KK_3/max(abs(KK_3)),fs);
    elseif class == 5
        sound(KK_4/max(abs(KK_4)),fs);
    elseif class == 6
        sound(KC_6_1/max(abs(KC_6_1)),fs);
    elseif class == 7
        sound(AA_7_4/max(abs(AA_7_4)),fs);
    elseif class == 8
        sound(KK_8_4/max(abs(KK_8_4)),fs);
    elseif class == 9
        sound(KC_9_1/max(abs(KC_9_1)),fs);
    elseif class == 10
        sound(KK_10_2/max(abs(KK_10_2)),fs);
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