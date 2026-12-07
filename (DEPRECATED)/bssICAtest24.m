% code verification beased on the paper
% "Analysis of traffic-induced vibration bt blind source separation 
% with application in building monitoring
% Methematics and comuter simulations 80 (2010) 2374-2385
%
close all; clear all; clc;
[y1,Fs] = audioread('Training_Data/Clean_Inputs/KCnames.wav');
[y2,Fs] = audioread('Training_Data/Clean_Inputs/KKnames.wav');
%[y3,Fs] = audioread('Training_Data/Clean_Inputs/KC_2.wav');
%[y4,Fs] = audioread('Training_Data/Clean_Inputs/KC_3.wav');

s1 = (y1(:,1))';
s2 = (y2(:,1))';
%s3 = (y3(:,1))';
%s4 = (y4(:,1))';

s2=[s2 s2 s2];
NT=min(length(s1),length(s2));
fs=44100;T=1/fs;
t=[0:NT-1]*T;
s1=s1(1:NT);s2=s2(1:NT);
s1=s1/max(abs(s1));
s2=s2/max(abs(s2));
x1=s1+0.5*s2;
x2=s2+0.5*s1;

NN=length(s1);
S1=2*abs(fft(s1))/NN;S2=2*abs(fft(s2))/NN;
S1(1)=S1(1)/2;S2(1)=S2(1)/2;
X1=2*abs(fft(x1))/NN;X2=2*abs(fft(x2))/NN;
X1(1)=X1(1)/2;X2(1)=X2(1)/2;

f=[0:NN-1]*fs/NN;
subplot(4,1,1);plot(t,s1);ylabel('s1(t)');
subplot(4,1,2);plot(t,s2);ylabel('s2(t)');
subplot(4,1,3);plot(t,x1);ylabel('x1(t)');
subplot(4,1,4);plot(t,x2);ylabel('x2(t)');
figure (2)
subplot(4,1,1);plot(f(1:NN/2),S1(1:NN/2));ylabel('S1(f)');
subplot(4,1,2),;plot(f(1:NN/2),S2(1:NN/2));ylabel('S2(f)');
subplot(4,1,3);plot(f(1:NN/2),X1(1:NN/2));ylabel('X1(f)');
subplot(4,1,4),;plot(f(1:NN/2),X2(1:NN/2));ylabel('X2(f)');
% BSS algorithm This is just for 2 variabke case
% 
% step 1
%  perform whitening
Rx(1,1)=sum(x1.*x1)/NN;
Rx(1,2)=sum(x1.*x2)/NN;
Rx(2,1)=Rx(1,2);
Rx(2,2)=sum(x2.*x2)/NN;
[H D]=eig(Rx);
if D(1,1) < D(2,2)
    a=D(1,1);
   D(1,1)=D(2,2);
    D(2,2)=a;
    a=H(:,1);
    H(:,1)=H(:,2);
    H(:,2)=a;
end
for i=1:2
   Dp(i,i)=D(i,i).^(-1/2);
end
Hp=H;
Wh=Dp*Hp';
for n=1:NT
    xw(1,n)=Wh(1,1)*x1(n)+Wh(1,2)*x2(n);
    xw(2,n)=Wh(2,1)*x1(n)+Wh(2,2)*x2(n);
end  % done with whitening
K=50;
% step 2
for k=1:K
 Rw11(k)=sum(xw(1,k+1:NN).*xw(1,1:NN-k))/(NN-k);
 Rw12(k)=sum(xw(1,k+1:NN).*xw(2,1:NN-k))/(NN-k);
 Rw21(k)=sum(xw(2,k+1:NN).*xw(1,1:NN-k))/(NN-k);
 Rw22(k)=sum(xw(2,k+1:NN).*xw(2,1:NN-k))/(NN-k);
end
  Rw=[];
  for k=1:K
      Rw=[Rw [Rw11(k) Rw12(k);Rw21(k) Rw22(k)] ];
  end
  [U D1]=jdiag(Rw,10^(-8));
  %aa=U'*Wh;
  W=pinv(Wh); %psuedo inverse 
  A=W*U;
  aa=A'*inv(Rx);
 for n=1:NT
    %sh(1,n)=U(1,1)*xw(1,n)+U(2,1)*xw(2,n);
    %sh(2,n)=U(1,2)*xw(1,n)+U(2,2)*xw(2,n);
    sh(1,n)=aa(1,1)*x1(n)+aa(1,2)*x2(n);
    sh(2,n)=aa(2,1)*x1(n)+aa(2,2)*x2(n);
 end
figure(3)
sh1=sh(1,:);
sh2=sh(2,:);
NN=length(s1);
S1=2*abs(fft(s1))/NN;S2=2*abs(fft(s2))/NN;
S1(1)=S1(1)/2;S2(1)=S2(1)/2;
Sh1=2*abs(fft(sh1))/NN;Sh2=2*abs(fft(sh2))/NN;
Sh1(1)=Sh1(1)/2;Sh2(1)=Sh2(1)/2;
f=[0:NN-1]*fs/NN;
subplot(4,1,1);plot(t,s1);ylabel('s1(t)');
subplot(4,1,2),;plot(t,s2);ylabel('s2(t)');
subplot(4,1,3);plot(t,sh1);ylabel('sh1(t)');
subplot(4,1,4),;plot(t,sh2);ylabel('sh2(t)');
figure (4)
subplot(4,1,1);plot(f(1:NN/2),S1(1:NN/2));ylabel('S1(f)');
subplot(4,1,2),;plot(f(1:NN/2),S2(1:NN/2));ylabel('S2(f)');
subplot(4,1,3);plot(f(1:NN/2),Sh1(1:NN/2));ylabel('Sh1(f)');
subplot(4,1,4),;plot(f(1:NN/2),Sh2(1:NN/2));ylabel('Sh2(f)');
%sound(s1/max(abs(s1)),fs)
%pause(3)
%sound(s2/max(abs(s2)),fs)
%pause
%sound(x1/max(abs(x1)),fs)
%pause(3)
%sound(x2/max(abs(x2)),fs)
%pause
%sound(sh1/max(abs(sh1)),fs)
%pause(3)
%sound(sh2/max(abs(sh2)),fs)

KCnames_X1_cleaned = sh1;
KCnames_X2_cleaned = sh2;
%KC_X3_cleaned = sh3;

save Training_Data/BSS_Outputs/KCnames_X1_cleaned.mat;
save Training_Data/BSS_Outputs/KCnames_X2_cleaned.mat;
%save Training_Data/BSS_Outputs/KC_X3_cleaned.mat;