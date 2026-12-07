clear;clear s;clc;close all;

%% Initialization
load('Train_Model\trainedANN.mat')
s=serialport('COM3',9600); % create serial communication object
pause(2);
cleanup = onCleanup (@() clear('s')); % cleanup bluetooth connection

%% Runtime
    Nf=2048;
    flag = 1;
    while (flag == 1)
        disp('load data=');
        xx=input("1,2,3,4=>");
        if xx == 0
            flag = 0;
            break;
        end
        if xx ==1
           load Training_Data/Clean_Inputs/KC_0.mat
           x=KC_0;
        end
        if xx==2
           load Training_Data/Clean_Inputs/KC_1.mat
           x=KC_1;
        end
        if xx ==3
           load Training_Data/Clean_Inputs/KC_2.mat
           x=KC_2;
        end
        if xx == 4
           load Training_Data/Clean_Inputs/KC_3.mat
           x=KC_3;
        end
        x=x-mean(x);x=x/max(abs(x));
        st=floor(rand*Nf/2);
        x=x(st:length(x));
        fs=48000;
            Ak = speechPMFCC(x,Nf,fs);
            U0 = mean(Ak,2)';
            
            Y1 = W1*[1 U0]';
            U1 = sigmoid1d(Y1); U1 = U1';
            
            Y2 = W2*[1 U1]';
            U2 = sigmoid1d(Y2); U2 = U2';
            
            Y3 = W3*[1 U2]';
            U3 = sigmoid1d(Y3); U3 = U3';
        % play the sound
        [~, cls] = max(U3);
        
        if cls == 1
            sound(KC_0/max(abs(KC_0)),fs);
            write(s, '1', "char");
            pause(5);
            write(s, '0', "char");
            pause(5);
        elseif cls == 2
            sound(KC_1/max(abs(KC_1)),fs);
            write(s, '2', "char");
            pause(5);
            write(s, '0', "char");
            pause(5);
        elseif cls == 3
            sound(KC_2/max(abs(KC_2)),fs);
            write(s, '3', "char");
            pause(5);
            write(s, '0', "char");
            pause(5);
        elseif cls == 4
            sound(KC_3/max(abs(KC_3)),fs);
            write(s, '4', "char");
            pause(5);
            write(s, '0', "char");
            pause(5);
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