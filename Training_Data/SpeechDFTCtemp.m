clear;clc;

fs = 48000;

%% Raw Training
dataFolder = fullfile(fileparts(mfilename('fullpath')), 'Clean_Inputs');

folders = ["Open #1", "Close #2", "Pinch #3", "Point #4", ...
           "Grab #5", "Soft #6", "Gentle #7", "Medium #8", ...
           "Hard #9", "Balloon #10"];

for folderNum = 1:10
    folder = folders(folderNum);

    for prefix = ["KC", "KK", "AA"]
        for fileNum = 1:5
            filename = sprintf('%s_%d_%d.mat', prefix, folderNum, fileNum);
            filepath = fullfile(dataFolder, folder, filename);

            if ~isfile(filepath)
                fprintf('Not found: %s\n', filepath);
                continue
            end

            S = load(filepath);
            fields = fieldnames(S);

            if isempty(fields)
                warning('No variables in %s', filepath);
                continue
            end

            variableName = sprintf('%s%d_%d', prefix, folderNum, fileNum);
            assignin('base', variableName, S.(fields{1}));
        end
    end
end

pause(2);

%% Data normalization
KC1_1=(KC1_1-mean(KC1_1)); KC1_1=KC1_1/max(abs(KC1_1));
KC1_2=(KC1_2-mean(KC1_2)); KC1_2=KC1_2/max(abs(KC1_2));
KC1_3=(KC1_3-mean(KC1_3)); KC1_3=KC1_3/max(abs(KC1_3));
KC1_4=(KC1_4-mean(KC1_4)); KC1_4=KC1_4/max(abs(KC1_4));
KC1_5=(KC1_5-mean(KC1_5)); KC1_5=KC1_5/max(abs(KC1_5));
KC2_1=(KC2_1-mean(KC2_1)); KC2_1=KC2_1/max(abs(KC2_1));
KC2_2=(KC2_2-mean(KC2_2)); KC2_2=KC2_2/max(abs(KC2_2));
KC2_3=(KC2_3-mean(KC2_3)); KC2_3=KC2_3/max(abs(KC2_3));
KC2_4=(KC2_4-mean(KC2_4)); KC2_4=KC2_4/max(abs(KC2_4));
KC2_5=(KC2_5-mean(KC2_5)); KC2_5=KC2_5/max(abs(KC2_5));
KC3_1=(KC3_1-mean(KC3_1)); KC3_1=KC3_1/max(abs(KC3_1));
KC3_2=(KC3_2-mean(KC3_2)); KC3_2=KC3_2/max(abs(KC3_2));
KC3_3=(KC3_3-mean(KC3_3)); KC3_3=KC3_3/max(abs(KC3_3));
KC3_4=(KC3_4-mean(KC3_4)); KC3_4=KC3_4/max(abs(KC3_4));
KC3_5=(KC3_5-mean(KC3_5)); KC3_5=KC3_5/max(abs(KC3_5));
KC4_1=(KC4_1-mean(KC4_1)); KC4_1=KC4_1/max(abs(KC4_1));
KC4_2=(KC4_2-mean(KC4_2)); KC4_2=KC4_2/max(abs(KC4_2));
KC4_3=(KC4_3-mean(KC4_3)); KC4_3=KC4_3/max(abs(KC4_3));
KC4_4=(KC4_4-mean(KC4_4)); KC4_4=KC4_4/max(abs(KC4_4));
KC4_5=(KC4_5-mean(KC4_5)); KC4_5=KC4_5/max(abs(KC4_5));
KC5_1=(KC5_1-mean(KC5_1)); KC5_1=KC5_1/max(abs(KC5_1));
KC5_2=(KC5_2-mean(KC5_2)); KC5_2=KC5_2/max(abs(KC5_2));
KC5_3=(KC5_3-mean(KC5_3)); KC5_3=KC5_3/max(abs(KC5_3));
KC5_4=(KC5_4-mean(KC5_4)); KC5_4=KC5_4/max(abs(KC5_4));
KC5_5=(KC5_5-mean(KC5_5)); KC5_5=KC5_5/max(abs(KC5_5));
KC6_1=(KC6_1-mean(KC6_1)); KC6_1=KC6_1/max(abs(KC6_1));
KC6_2=(KC6_2-mean(KC6_2)); KC6_2=KC6_2/max(abs(KC6_2));
KC6_3=(KC6_3-mean(KC6_3)); KC6_3=KC6_3/max(abs(KC6_3));
KC6_4=(KC6_4-mean(KC6_4)); KC6_4=KC6_4/max(abs(KC6_4));
KC6_5=(KC6_5-mean(KC6_5)); KC6_5=KC6_5/max(abs(KC6_5));
KC7_1=(KC7_1-mean(KC7_1)); KC7_1=KC7_1/max(abs(KC7_1));
KC7_2=(KC7_2-mean(KC7_2)); KC7_2=KC7_2/max(abs(KC7_2));
KC7_3=(KC7_3-mean(KC7_3)); KC7_3=KC7_3/max(abs(KC7_3));
KC7_4=(KC7_4-mean(KC7_4)); KC7_4=KC7_4/max(abs(KC7_4));
AA7_5=(AA7_5-mean(AA7_5)); AA7_5=AA7_5/max(abs(AA7_5));
KC8_1=(KC8_1-mean(KC8_1)); KC8_1=KC8_1/max(abs(KC8_1));
KC8_2=(KC8_2-mean(KC8_2)); KC8_2=KC8_2/max(abs(KC8_2));
KC8_3=(KC8_3-mean(KC8_3)); KC8_3=KC8_3/max(abs(KC8_3));
KC8_4=(KC8_4-mean(KC8_4)); KC8_4=KC8_4/max(abs(KC8_4));
KC8_5=(KC8_5-mean(KC8_5)); KC8_5=KC8_5/max(abs(KC8_5));
KC9_1=(KC9_1-mean(KC9_1)); KC9_1=KC9_1/max(abs(KC9_1));
KC9_2=(KC9_2-mean(KC9_2)); KC9_2=KC9_2/max(abs(KC9_2));
KC9_3=(KC9_3-mean(KC9_3)); KC9_3=KC9_3/max(abs(KC9_3));
KC9_4=(KC9_4-mean(KC9_4)); KC9_4=KC9_4/max(abs(KC9_4));
KC9_5=(KC9_5-mean(KC9_5)); KC9_5=KC9_5/max(abs(KC9_5));
KC10_1=(KC10_1-mean(KC10_1)); KC10_1=KC10_1/max(abs(KC10_1));
KC10_2=(KC10_2-mean(KC10_2)); KC10_2=KC10_2/max(abs(KC10_2));
KC10_3=(KC10_3-mean(KC10_3)); KC10_3=KC10_3/max(abs(KC10_3));
KC10_4=(KC10_4-mean(KC10_4)); KC10_4=KC10_4/max(abs(KC10_4));
KC10_5=(KC10_5-mean(KC10_5)); KC10_5=KC10_5/max(abs(KC10_5));

KK1_1=(KK1_1-mean(KK1_1)); KK1_1=KK1_1/max(abs(KK1_1));
KK1_2=(KK1_2-mean(KK1_2)); KK1_2=KK1_2/max(abs(KK1_2));
KK1_3=(KK1_3-mean(KK1_3)); KK1_3=KK1_3/max(abs(KK1_3));
KK1_4=(KK1_4-mean(KK1_4)); KK1_4=KK1_4/max(abs(KK1_4));
KK1_5=(KK1_5-mean(KK1_5)); KK1_5=KK1_5/max(abs(KK1_5));
KK2_1=(KK2_1-mean(KK2_1)); KK2_1=KK2_1/max(abs(KK2_1));
KK2_2=(KK2_2-mean(KK2_2)); KK2_2=KK2_2/max(abs(KK2_2));
KK2_3=(KK2_3-mean(KK2_3)); KK2_3=KK2_3/max(abs(KK2_3));
KK2_4=(KK2_4-mean(KK2_4)); KK2_4=KK2_4/max(abs(KK2_4));
KK2_5=(KK2_5-mean(KK2_5)); KK2_5=KK2_5/max(abs(KK2_5));
KK3_1=(KK3_1-mean(KK3_1)); KK3_1=KK3_1/max(abs(KK3_1));
KK3_2=(KK3_2-mean(KK3_2)); KK3_2=KK3_2/max(abs(KK3_2));
KK3_3=(KK3_3-mean(KK3_3)); KK3_3=KK3_3/max(abs(KK3_3));
KK3_4=(KK3_4-mean(KK3_4)); KK3_4=KK3_4/max(abs(KK3_4));
KK3_5=(KK3_5-mean(KK3_5)); KK3_5=KK3_5/max(abs(KK3_5));
KK4_1=(KK4_1-mean(KK4_1)); KK4_1=KK4_1/max(abs(KK4_1));
KK4_2=(KK4_2-mean(KK4_2)); KK4_2=KK4_2/max(abs(KK4_2));
KK4_3=(KK4_3-mean(KK4_3)); KK4_3=KK4_3/max(abs(KK4_3));
KK4_4=(KK4_4-mean(KK4_4)); KK4_4=KK4_4/max(abs(KK4_4));
KK4_5=(KK4_5-mean(KK4_5)); KK4_5=KK4_5/max(abs(KK4_5));
KK5_1=(KK5_1-mean(KK5_1)); KK5_1=KK5_1/max(abs(KK5_1));
KK5_2=(KK5_2-mean(KK5_2)); KK5_2=KK5_2/max(abs(KK5_2));
KK5_3=(KK5_3-mean(KK5_3)); KK5_3=KK5_3/max(abs(KK5_3));
KK5_4=(KK5_4-mean(KK5_4)); KK5_4=KK5_4/max(abs(KK5_4));
KK5_5=(KK5_5-mean(KK5_5)); KK5_5=KK5_5/max(abs(KK5_5));
KK6_1=(KK6_1-mean(KK6_1)); KK6_1=KK6_1/max(abs(KK6_1));
KK6_2=(KK6_2-mean(KK6_2)); KK6_2=KK6_2/max(abs(KK6_2));
KK6_3=(KK6_3-mean(KK6_3)); KK6_3=KK6_3/max(abs(KK6_3));
KK6_4=(KK6_4-mean(KK6_4)); KK6_4=KK6_4/max(abs(KK6_4));
KK6_5=(KK6_5-mean(KK6_5)); KK6_5=KK6_5/max(abs(KK6_5));
KK7_1=(KK7_1-mean(KK7_1)); KK7_1=KK7_1/max(abs(KK7_1));
KK7_2=(KK7_2-mean(KK7_2)); KK7_2=KK7_2/max(abs(KK7_2));
KK7_3=(KK7_3-mean(KK7_3)); KK7_3=KK7_3/max(abs(KK7_3));
KK7_4=(KK7_4-mean(KK7_4)); KK7_4=KK7_4/max(abs(KK7_4));
KK7_5=(KK7_5-mean(KK7_5)); KK7_5=KK7_5/max(abs(KK7_5));
KK8_1=(KK8_1-mean(KK8_1)); KK8_1=KK8_1/max(abs(KK8_1));
KK8_2=(KK8_2-mean(KK8_2)); KK8_2=KK8_2/max(abs(KK8_2));
KK8_3=(KK8_3-mean(KK8_3)); KK8_3=KK8_3/max(abs(KK8_3));
KK8_4=(KK8_4-mean(KK8_4)); KK8_4=KK8_4/max(abs(KK8_4));
KK8_5=(KK8_5-mean(KK8_5)); KK8_5=KK8_5/max(abs(KK8_5));
KK9_1=(KK9_1-mean(KK9_1)); KK9_1=KK9_1/max(abs(KK9_1));
KK9_2=(KK9_2-mean(KK9_2)); KK9_2=KK9_2/max(abs(KK9_2));
KK9_3=(KK9_3-mean(KK9_3)); KK9_3=KK9_3/max(abs(KK9_3));
KK9_4=(KK9_4-mean(KK9_4)); KK9_4=KK9_4/max(abs(KK9_4));
KK9_5=(KK9_5-mean(KK9_5)); KK9_5=KK9_5/max(abs(KK9_5));
KK10_1=(KK10_1-mean(KK10_1)); KK10_1=KK10_1/max(abs(KK10_1));
KK10_2=(KK10_2-mean(KK10_2)); KK10_2=KK10_2/max(abs(KK10_2));
KK10_3=(KK10_3-mean(KK10_3)); KK10_3=KK10_3/max(abs(KK10_3));
KK10_4=(KK10_4-mean(KK10_4)); KK10_4=KK10_4/max(abs(KK10_4));
KK10_5=(KK10_5-mean(KK10_5)); KK10_5=KK10_5/max(abs(KK10_5));

AA1_1=(AA1_1-mean(AA1_1)); AA1_1=AA1_1/max(abs(AA1_1));
AA1_2=(AA1_2-mean(AA1_2)); AA1_2=AA1_2/max(abs(AA1_2));
AA1_3=(AA1_3-mean(AA1_3)); AA1_3=AA1_3/max(abs(AA1_3));
AA1_4=(AA1_4-mean(AA1_4)); AA1_4=AA1_4/max(abs(AA1_4));
AA1_5=(AA1_5-mean(AA1_5)); AA1_5=AA1_5/max(abs(AA1_5));
AA2_1=(AA2_1-mean(AA2_1)); AA2_1=AA2_1/max(abs(AA2_1));
AA2_2=(AA2_2-mean(AA2_2)); AA2_2=AA2_2/max(abs(AA2_2));
AA2_3=(AA2_3-mean(AA2_3)); AA2_3=AA2_3/max(abs(AA2_3));
AA2_4=(AA2_4-mean(AA2_4)); AA2_4=AA2_4/max(abs(AA2_4));
AA2_5=(AA2_5-mean(AA2_5)); AA2_5=AA2_5/max(abs(AA2_5));
AA3_1=(AA3_1-mean(AA3_1)); AA3_1=AA3_1/max(abs(AA3_1));
AA3_2=(AA3_2-mean(AA3_2)); AA3_2=AA3_2/max(abs(AA3_2));
AA3_3=(AA3_3-mean(AA3_3)); AA3_3=AA3_3/max(abs(AA3_3));
AA3_4=(AA3_4-mean(AA3_4)); AA3_4=AA3_4/max(abs(AA3_4));
AA3_5=(AA3_5-mean(AA3_5)); AA3_5=AA3_5/max(abs(AA3_5));
AA4_1=(AA4_1-mean(AA4_1)); AA4_1=AA4_1/max(abs(AA4_1));
AA4_2=(AA4_2-mean(AA4_2)); AA4_2=AA4_2/max(abs(AA4_2));
AA4_3=(AA4_3-mean(AA4_3)); AA4_3=AA4_3/max(abs(AA4_3));
AA4_4=(AA4_4-mean(AA4_4)); AA4_4=AA4_4/max(abs(AA4_4));
AA4_5=(AA4_5-mean(AA4_5)); AA4_5=AA4_5/max(abs(AA4_5));
AA5_1=(AA5_1-mean(AA5_1)); AA5_1=AA5_1/max(abs(AA5_1));
AA5_2=(AA5_2-mean(AA5_2)); AA5_2=AA5_2/max(abs(AA5_2));
AA5_3=(AA5_3-mean(AA5_3)); AA5_3=AA5_3/max(abs(AA5_3));
AA5_4=(AA5_4-mean(AA5_4)); AA5_4=AA5_4/max(abs(AA5_4));
AA5_5=(AA5_5-mean(AA5_5)); AA5_5=AA5_5/max(abs(AA5_5));
AA6_1=(AA6_1-mean(AA6_1)); AA6_1=AA6_1/max(abs(AA6_1));
AA6_2=(AA6_2-mean(AA6_2)); AA6_2=AA6_2/max(abs(AA6_2));
AA6_3=(AA6_3-mean(AA6_3)); AA6_3=AA6_3/max(abs(AA6_3));
AA6_4=(AA6_4-mean(AA6_4)); AA6_4=AA6_4/max(abs(AA6_4));
AA6_5=(AA6_5-mean(AA6_5)); AA6_5=AA6_5/max(abs(AA6_5));
AA7_1=(AA7_1-mean(AA7_1)); AA7_1=AA7_1/max(abs(AA7_1));
AA7_2=(AA7_2-mean(AA7_2)); AA7_2=AA7_2/max(abs(AA7_2));
AA7_3=(AA7_3-mean(AA7_3)); AA7_3=AA7_3/max(abs(AA7_3));
AA7_4=(AA7_4-mean(AA7_4)); AA7_4=AA7_4/max(abs(AA7_4));
AA7_5=(AA7_5-mean(AA7_5)); AA7_5=AA7_5/max(abs(AA7_5));
AA8_1=(AA8_1-mean(AA8_1)); AA8_1=AA8_1/max(abs(AA8_1));
AA8_2=(AA8_2-mean(AA8_2)); AA8_2=AA8_2/max(abs(AA8_2));
AA8_3=(AA8_3-mean(AA8_3)); AA8_3=AA8_3/max(abs(AA8_3));
AA8_4=(AA8_4-mean(AA8_4)); AA8_4=AA8_4/max(abs(AA8_4));
AA8_5=(AA8_5-mean(AA8_5)); AA8_5=AA8_5/max(abs(AA8_5));
AA9_1=(AA9_1-mean(AA9_1)); AA9_1=AA9_1/max(abs(AA9_1));
AA9_2=(AA9_2-mean(AA9_2)); AA9_2=AA9_2/max(abs(AA9_2));
AA9_3=(AA9_3-mean(AA9_3)); AA9_3=AA9_3/max(abs(AA9_3));
AA9_4=(AA9_4-mean(AA9_4)); AA9_4=AA9_4/max(abs(AA9_4));
AA9_5=(AA9_5-mean(AA9_5)); AA9_5=AA9_5/max(abs(AA9_5));
AA10_1=(AA10_1-mean(AA10_1)); AA10_1=AA10_1/max(abs(AA10_1));
AA10_2=(AA10_2-mean(AA10_2)); AA10_2=AA10_2/max(abs(AA10_2));
AA10_3=(AA10_3-mean(AA10_3)); AA10_3=AA10_3/max(abs(AA10_3));
AA10_4=(AA10_4-mean(AA10_4)); AA10_4=AA10_4/max(abs(AA10_4));
AA10_5=(AA10_5-mean(AA10_5)); AA10_5=AA10_5/max(abs(AA10_5));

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

fs=48000;
Nf=2048; % frame size
st=floor(rand(1,25)*Nf/10)+1;
n = 25;
TP=[];  % training patern features
T=[];   % taget vectors
%% Kelsie
for i=1:n
    x=KC1_1(st(i):length(KC1_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC1_2(st(i):length(KC1_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC1_3(st(i):length(KC1_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC1_4(st(i):length(KC1_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC1_5(st(i):length(KC1_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_1(st(i):length(KC2_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_2(st(i):length(KC2_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_3(st(i):length(KC2_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_4(st(i):length(KC2_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_5(st(i):length(KC2_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_1(st(i):length(KC3_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_2(st(i):length(KC3_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_3(st(i):length(KC3_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_4(st(i):length(KC3_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_5(st(i):length(KC3_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_1(st(i):length(KC4_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_2(st(i):length(KC4_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_3(st(i):length(KC4_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_4(st(i):length(KC4_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_5(st(i):length(KC4_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_1(st(i):length(KC5_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_2(st(i):length(KC5_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_3(st(i):length(KC5_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_4(st(i):length(KC5_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_5(st(i):length(KC5_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_1(st(i):length(KC6_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_2(st(i):length(KC6_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_3(st(i):length(KC6_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_4(st(i):length(KC6_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_5(st(i):length(KC6_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_1(st(i):length(KC7_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_2(st(i):length(KC7_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_3(st(i):length(KC7_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_4(st(i):length(KC7_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_5(st(i):length(KC7_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC8_1(st(i):length(KC8_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC8_2(st(i):length(KC8_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC8_3(st(i):length(KC8_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC8_4(st(i):length(KC8_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC8_5(st(i):length(KC8_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC9_1(st(i):length(KC9_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC9_2(st(i):length(KC9_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC9_3(st(i):length(KC9_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC9_4(st(i):length(KC9_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC9_5(st(i):length(KC9_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC10_1(st(i):length(KC10_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end
for i=1:n
    x=KC10_2(st(i):length(KC10_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end
for i=1:n
    x=KC10_3(st(i):length(KC10_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end
for i=1:n
    x=KC10_4(st(i):length(KC10_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end
for i=1:n
    x=KC10_5(st(i):length(KC10_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TP=[ TP; Ak'];
    T=[ T; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end

%% Kate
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
%}
st=floor(rand(1,10)*Nf/10)+1;
n = 10;
TT=[]; % test pattern features
TL=[]; % test target vectors (desired)
%% Kelsie
for i=1:n
    x=KC1_1(st(i):length(KC1_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC1_2(st(i):length(KC1_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC1_3(st(i):length(KC1_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC1_4(st(i):length(KC1_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC1_5(st(i):length(KC1_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_1(st(i):length(KC2_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_2(st(i):length(KC2_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_3(st(i):length(KC2_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_4(st(i):length(KC2_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC2_5(st(i):length(KC2_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_1(st(i):length(KC3_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_2(st(i):length(KC3_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_3(st(i):length(KC3_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_4(st(i):length(KC3_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC3_5(st(i):length(KC3_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_1(st(i):length(KC4_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_2(st(i):length(KC4_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_3(st(i):length(KC4_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_4(st(i):length(KC4_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC4_5(st(i):length(KC4_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_1(st(i):length(KC5_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_2(st(i):length(KC5_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_3(st(i):length(KC5_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_4(st(i):length(KC5_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC5_5(st(i):length(KC5_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_1(st(i):length(KC6_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_2(st(i):length(KC6_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_3(st(i):length(KC6_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_4(st(i):length(KC6_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC6_5(st(i):length(KC6_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_1(st(i):length(KC7_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_2(st(i):length(KC7_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_3(st(i):length(KC7_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_4(st(i):length(KC7_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC7_5(st(i):length(KC7_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1 0.1]];
end
for i=1:n
    x=KC8_1(st(i):length(KC8_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC8_2(st(i):length(KC8_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC8_3(st(i):length(KC8_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC8_4(st(i):length(KC8_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC8_5(st(i):length(KC8_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1 0.1]];
end
for i=1:n
    x=KC9_1(st(i):length(KC9_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC9_2(st(i):length(KC9_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC9_3(st(i):length(KC9_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC9_4(st(i):length(KC9_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC9_5(st(i):length(KC9_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9 0.1]];
end
for i=1:n
    x=KC10_1(st(i):length(KC10_1));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end
for i=1:n
    x=KC10_2(st(i):length(KC10_2));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end
for i=1:n
    x=KC10_3(st(i):length(KC10_3));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end
for i=1:n
    x=KC10_4(st(i):length(KC10_4));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end
for i=1:n
    x=KC10_5(st(i):length(KC10_5));
    Ak=abs(speechPMFCC(x,Nf,fs));
    TT=[ TT; Ak'];
    TL=[ TL; [0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.1 0.9]];
end

%% Kate
%{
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
%}

ns=5; % # of samples
np=1; % # of people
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