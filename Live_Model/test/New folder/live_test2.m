clear;clear s;clc;close all;

%% Initialization
load('Train_Model\trainedCNN.mat')

ANN = 0; CNN = 1; % manually selects which model is chosen above

s=serialport('COM3',9600); % create serial communication object
pause(2);
cleanup = onCleanup (@() clear('s')); % cleanup bluetooth connection

%% Runtime
    Nf=2048;
    flag = 1;
    while (flag == 1)
        disp('load data=');
        xx=input("0 (break),1,2,3,4,5=>");
        if xx == 0
            flag = 0;
            break;
        end
        if xx == 1
           load Training_Data/Clean_Inputs/KK_0.mat
           x=KK_0;
        end
        if xx == 2
           load Training_Data/Clean_Inputs/KK_1.mat
           x=KK_1;
        end
        if xx ==3
           load Training_Data/Clean_Inputs/KK_2.mat
           x=KK_2;
        end
        if xx == 4
           load Training_Data/Clean_Inputs/KK_3.mat
           x=KK_3;
        end
        if xx == 5
           load Training_Data/Clean_Inputs/KK_4.mat
           x=KK_4;
        end
        
        if ANN
            x=x-mean(x);x=x/max(abs(x));
            Nf=2048;
            st=floor(rand*Nf/10)+1;
            x=x(st:length(x));
            fs=48000;
            Ak=abs(speechPMFCC(x,Nf,fs));
            cls=classify(convnet,Ak);
            fs=48000;
            cls=double(cls);
        elseif CNN
            Nf=2048;
            x=x-mean(x);x=x/max(abs(x));
            st=floor(rand*Nf/10)+1;
            x=x(st:length(x));
            fs=48000;
            Ak=abs(speechPMFCC(x,Nf,fs));
            cls=classify(convnet,[Ak Ak]); % for some reasons need input twice
            fs=48000;
            cls=double(cls);
        end
        
        if cls == 1
            sound(KK_0/max(abs(KK_0)),fs);
            write(s, '1', "char");
            pause(2);
        elseif cls == 2
            sound(KK_1/max(abs(KK_1)),fs);
            write(s, '2', "char");
            pause(2);
        elseif cls == 3
            sound(KK_2/max(abs(KK_2)),fs);
            write(s, '3', "char");
            pause(2);
        elseif cls == 4
            sound(KK_3/max(abs(KK_3)),fs);
            write(s, '4', "char");
            pause(2);
        elseif cls == 5
            sound(KK_4/max(abs(KK_4)),fs);
            write(s, '5', "char");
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