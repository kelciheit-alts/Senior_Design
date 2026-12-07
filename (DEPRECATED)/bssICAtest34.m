% code verification based on the paper
% "Analysis of traffic-induced vibration bt blind source separation 
% with application in building monitoring
% Mathematics and comuter simulations 80 (2010) 2374-2385
% sources
% m=4, n=3
close all; clear all; clc;
%% clean inputs
%[y1,Fs] = audioread('Training_Data/DSP_Test/KC1.wav');
%[y2,~] = audioread('Training_Data/DSP_Test/KK4.wav');
%[y3,~] = audioread('Training_Data/DSP_Test/AT3.wav');

%% physical mixing inputs
%[y1,Fs] = audioread('Training_Data/Mixed_Inputs/names0.wav');
%[y2,~] = audioread('Training_Data/Mixed_Inputs/names1.wav');
%[y3,~] = audioread('Training_Data/Mixed_Inputs/names2.wav');
%[y4,~] = audioread('Training_Data/Mixed_Inputs/names3.wav');

clean = 1; % determines if it artificially mixes or not

%% Function
s1 = (y1(:,1))';
s2 = (y2(:,1))';
s3 = (y3(:,1))';

%s2=[s2 s2 s2];
NT=min(min(length(s1),length(s2)),length(s3));
fs=44100;T=1/fs;
t=[0:NT-1]*T;

s1=s1(1:NT);s2=s2(1:NT);s3=s3(1:NT);
s1=s1/max(abs(s1));
s2=s2/max(abs(s2));
s3=s3/max(abs(s3));

if clean % ideal mixing
    x1 = s1+0.25*s2+0.25*s3;
    x2 = s2+0.25*s1+0.25*s3;
    x3 = s3+0.25*s2+0.25*s1;
    x4 = 0.6*s1-0.25*s2-0.25*s3;
else % physical mixing
    x1 = y1(1:NT, 1)'; 
    x2 = y2(1:NT, 1)';
    x3 = y3(1:NT, 1)';
    x4 = y4(1:NT, 1)';
    
    x1 = x1 - mean(x1);
    x2 = x2 - mean(x2);
    x3 = x3 - mean(x3);
    x4 = x4 - mean(x4);
end

NN=length(s1);
S1=2*abs(fft(s1))/NN;S2=2*abs(fft(s2))/NN;S3=2*abs(fft(s3))/NN;
S1(1)=S1(1)/2;S2(1)=S2(1)/2;S3(1)=S3(1)/2;

X1=2*abs(fft(x1))/NN;X2=2*abs(fft(x2))/NN;X3=2*abs(fft(x3))/NN;X4=2*abs(fft(x4))/NN;
X1(1)=X1(1)/2;X2(1)=X2(1)/2;X3(1)=X3(1)/2;X4(1)=X4(1)/2;

f=[0:NN-1]*fs/NN;
subplot(7,1,1);plot(t,s1);ylabel('s1(t)');
subplot(7,1,2);plot(t,s2);ylabel('s2(t)');
subplot(7,1,3);plot(t,s3);ylabel('s3(t)');
subplot(7,1,4);plot(t,x1);ylabel('x1(t)');
subplot(7,1,5);plot(t,x2);ylabel('x2(t)');
subplot(7,1,6);plot(t,x3);ylabel('x3(t)');
subplot(7,1,7);plot(t,x4);ylabel('x4(t)');
figure (2)
subplot(7,1,1);plot(f(1:NN/2),S1(1:NN/2));ylabel('S1(f)');
subplot(7,1,2),;plot(f(1:NN/2),S2(1:NN/2));ylabel('S2(f)');
subplot(7,1,3);plot(f(1:NN/2),S3(1:NN/2));ylabel('S3(f)');
subplot(7,1,4);plot(f(1:NN/2),X1(1:NN/2));ylabel('X1(f)');
subplot(7,1,5),;plot(f(1:NN/2),X2(1:NN/2));ylabel('X2(f)');
subplot(7,1,6);plot(f(1:NN/2),X3(1:NN/2));ylabel('X3(f)');
subplot(7,1,7),;plot(f(1:NN/2),X4(1:NN/2));ylabel('X4(f)');
% BSS algorithm This is just for 3 variable case
m1=4;n1=3;

% step 1
%  perform whitening
Rx(1,1)=sum(x1.*x1)/NN;
Rx(1,2)=sum(x1.*x2)/NN;
Rx(1,3)=sum(x1.*x3)/NN;
Rx(1,4)=sum(x1.*x4)/NN;

Rx(2,1)=sum(x2.*x1)/NN;
Rx(2,2)=sum(x2.*x2)/NN;
Rx(2,3)=sum(x2.*x3)/NN;
Rx(2,4)=sum(x2.*x4)/NN;

Rx(3,1)=sum(x3.*x1)/NN;
Rx(3,2)=sum(x3.*x2)/NN;
Rx(3,3)=sum(x3.*x3)/NN;
Rx(3,4)=sum(x3.*x4)/NN;

Rx(4,1)=sum(x4.*x1)/NN;
Rx(4,2)=sum(x4.*x2)/NN;
Rx(4,3)=sum(x4.*x3)/NN;
Rx(4,4)=sum(x4.*x4)/NN;

[V D]=eig(Rx);

[d1 ind]=sort(diag(D),'descend');
for i=1:m1
    DI(i,i)=D(ind(i),ind(i));
end
sigma2=(1/(m1-n1))*sum(DI(n1+1:m1,n1+1:m1));
for i=1:n1 % reduced to n dimension
    Hp(:,i)=V(:,ind(i));
end

%for i=1:n1
%    for j=1:m1
%        if Hp(j,i) < 0
%            Hp(j,i)=-Hp(j,i);
%        end
%    end
%end
%if D(1,1) < D(2,2)
%    a=D(1,1);
%    D(1,1)=D(2,2);
%    D(2,2)=a;
%    a=H(:,1);
%    H(:,1)=H(:,2);
%    H(:,2)=a;
%end
%if D(2,2) < D(3,3)
%    a=D(2,2);
%    D(2,2)=D(3,3);
%    D(3,3)=a;
%    a=H(:,2);
%    H(:,2)=H(:,3);
%    H(:,3)=a;
%end
%if D(3,3) < D(4,4)
%    a=D(3,3);
%    D(3,3)=D(4,4);
%    D(4,4)=a;
%    a=H(:,3);
%    H(:,3)=H(:,4);
%    H(:,4)=a;
%end

for i=1:n1
    Dp(i,i) = (DI(i,i) - sigma2)^(-1/2); 
end
%Hp=H;
Wh=Dp*Hp';
for n=1:NT
    xw(1,n)=Wh(1,1)*x1(n)+Wh(1,2)*x2(n)+Wh(1,3)*x3(n)+Wh(1,4)*x4(n);
    xw(2,n)=Wh(2,1)*x1(n)+Wh(2,2)*x2(n)+Wh(2,3)*x3(n)+Wh(2,4)*x4(n);
    xw(3,n)=Wh(3,1)*x1(n)+Wh(3,2)*x2(n)+Wh(3,3)*x3(n)+Wh(3,4)*x4(n);
end  % done with whitening
K=1000;
% step 2
for k=1:K
 Rw11(k)=sum(xw(1,k+1:NN).*xw(1,1:NN-k))/(NN-k);
 Rw12(k)=sum(xw(1,k+1:NN).*xw(2,1:NN-k))/(NN-k);
 Rw13(k)=sum(xw(1,k+1:NN).*xw(3,1:NN-k))/(NN-k);
 
 Rw21(k)=sum(xw(2,k+1:NN).*xw(1,1:NN-k))/(NN-k);
 Rw22(k)=sum(xw(2,k+1:NN).*xw(2,1:NN-k))/(NN-k);
 Rw23(k)=sum(xw(2,k+1:NN).*xw(3,1:NN-k))/(NN-k);
 
 Rw31(k)=sum(xw(3,k+1:NN).*xw(1,1:NN-k))/(NN-k);
 Rw32(k)=sum(xw(3,k+1:NN).*xw(2,1:NN-k))/(NN-k);
 Rw33(k)=sum(xw(3,k+1:NN).*xw(3,1:NN-k))/(NN-k);
end
  Rw=[];
  for k=1:K
      Rw=[Rw [Rw11(k) Rw12(k) Rw13(k);Rw21(k) Rw22(k) Rw23(k);Rw31(k) Rw32(k) Rw33(k)]];
  end
  [U D1]=jdiag(Rw,10^(-8));
  aa=U'*Wh;
  %W=pinv(Wh); %psuedo inverse 
  %A=W*U;
  %aa=A'*inv(Rx);
 for n=1:NT
    %sh(1,n)=U(1,1)*xw(1,n)+U(2,1)*xw(2,n);
    %sh(2,n)=U(1,2)*xw(1,n)+U(2,2)*xw(2,n);
    sh(1,n)=aa(1,1)*x1(n)+aa(1,2)*x2(n)+aa(1,3)*x3(n)+aa(1,4)*x4(n);
    sh(2,n)=aa(2,1)*x1(n)+aa(2,2)*x2(n)+aa(2,3)*x3(n)+aa(2,4)*x4(n);   
    sh(3,n)=aa(3,1)*x1(n)+aa(3,2)*x2(n)+aa(3,3)*x3(n)+aa(3,4)*x4(n);
 end
figure(3)
sh1=sh(1,:);
sh2=sh(2,:);
sh3=sh(3,:);
NN=length(s1);
S1=2*abs(fft(s1))/NN;S2=2*abs(fft(s2))/NN;S3=2*abs(fft(s3))/NN;
S1(1)=S1(1)/2;S2(1)=S2(1)/2;S3(1)=S3(1)/2;
Sh1=2*abs(fft(sh1))/NN;Sh2=2*abs(fft(sh2))/NN;Sh3=2*abs(fft(sh3))/NN;
Sh1(1)=Sh1(1)/2;Sh2(1)=Sh2(1)/2;Sh3(1)=Sh3(1)/2;
f=[0:NN-1]*fs/NN;
subplot(6,1,1);plot(t,s1);ylabel('s1(t)');
subplot(6,1,2),plot(t,s2);ylabel('s2(t)');
subplot(6,1,3);plot(t,s3);ylabel('s3(t)');
subplot(6,1,4);plot(t,sh1);ylabel('sh1(t)');
subplot(6,1,5),plot(t,sh2);ylabel('sh2(t)');
subplot(6,1,6);plot(t,sh3);ylabel('sh3(t)');
figure (4)
subplot(6,1,1);plot(f(1:NN/2),S1(1:NN/2));ylabel('S1(f)');
subplot(6,1,2),plot(f(1:NN/2),S2(1:NN/2));ylabel('S2(f)');
subplot(6,1,3);plot(f(1:NN/2),S3(1:NN/2));ylabel('S3(f)');
subplot(6,1,4);plot(f(1:NN/2),Sh1(1:NN/2));ylabel('Sh1(f)');
subplot(6,1,5),plot(f(1:NN/2),Sh2(1:NN/2));ylabel('Sh2(f)');
subplot(6,1,6);plot(f(1:NN/2),Sh3(1:NN/2));ylabel('Sh3(f)');

fprintf("Mixed\n");
%sound(s1/max(abs(s1)),fs)
%pause(3)
%sound(s2/max(abs(s2)),fs)
%pause(3)
%sound(s3/max(abs(s3)),fs)
%pause(3)
%sound(s4/max(abs(s4)),fs)
%pause

fprintf("Mixed\n");
sound(x1/max(abs(x1)),fs)
pause(3)
sound(x2/max(abs(x2)),fs)
pause(3)
sound(x3/max(abs(x3)),fs)
pause(3)
sound(x4/max(abs(x4)),fs)
pause

fprintf("BSS\n");
sound(sh1/max(abs(sh1)),fs)
pause(3)
sound(sh2/max(abs(sh2)),fs)
pause(3)
sound(sh3/max(abs(sh3)),fs)

names0 = sh1;
names1 = sh2;
names2 = sh3;

save Training_Data/BSS_Outputs/names0.mat;
save Training_Data/BSS_Outputs/names1.mat;
save Training_Data/BSS_Outputs/names2.mat;