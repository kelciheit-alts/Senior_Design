close all; clear all; clc;

%{
[y1,Fs] = audioread('KK_0.wav');
KK_0 = (y1(:,1));
save('KK_0.mat','KK_0');
[y1,Fs] = audioread('KK_1.wav');
KK_1 = (y1(:,1));
save('KK_1.mat','KK_1');
[y1,Fs] = audioread('KK_2.wav');
KK_2 = (y1(:,1));
save('KK_2.mat','KK_2');
[y1,Fs] = audioread('KK_3.wav');
KK_3 = (y1(:,1));
save('KK_3.mat','KK_3');
[y1,Fs] = audioread('KK_4.wav');
KK_4 = (y1(:,1));
save('KK_4.mat','KK_4');
[y1,Fs] = audioread('KKnames.wav');
KKnames = (y1(:,1));
save('KKnames.mat','KKnames');

[y3,Fs] = audioread('KC_0.wav');
KC_0 = (y3(:,1));
save('KC_0.mat','KC_0');
[y3,Fs] = audioread('KC_1.wav');
KC_1 = (y3(:,1));
save('KC_1.mat','KC_1');
[y3,Fs] = audioread('KC_2.wav');
KC_2 = (y3(:,1));
save('KC_2.mat','KC_2');
[y3,Fs] = audioread('KC_3.wav');
KC_3 = (y3(:,1));
save('KC_3.mat','KC_3');
[y3,Fs] = audioread('KC_4.wav');
KC_4 = (y3(:,1));
save('KC_4.mat','KC_4');
[y3,Fs] = audioread('KCnames.wav');
KCnames = (y3(:,1));
save('KCnames.mat','KCnames');

[y4,Fs] = audioread('OMEETING_48k/ch01.wav');
OMch01 = (y4(:,1));
save('OMEETING_48k/OMch01.mat','OMch01');
[y4,Fs] = audioread('OMEETING_48k/ch02.wav');
OMch02 = (y4(:,1));
save('OMEETING_48k/OMch02.mat','OMch02');
[y4,Fs] = audioread('OMEETING_48k/ch03.wav');
OMch03 = (y4(:,1));
save('OMEETING_48k/OMch03.mat','OMch03');
[y4,Fs] = audioread('OMEETING_48k/ch04.wav');
OMch04 = (y4(:,1));
save('OMEETING_48k/OMch04.mat','OMch04');
[y4,Fs] = audioread('OMEETING_48k/ch05.wav');
OMch05 = (y4(:,1));
save('OMEETING_48k/OMch05.mat','OMch05');
[y4,Fs] = audioread('OMEETING_48k/ch06.wav');
OMch06 = (y4(:,1));
save('OMEETING_48k/OMch06.mat','OMch06');
[y4,Fs] = audioread('OMEETING_48k/ch07.wav');
OMch07 = (y4(:,1));
save('OMEETING_48k/OMch07.mat','OMch07');
[y4,Fs] = audioread('OMEETING_48k/ch08.wav');
OMch08 = (y4(:,1));
save('OMEETING_48k/OMch08.mat','OMch08');
[y4,Fs] = audioread('OMEETING_48k/ch09.wav');
OMch09 = (y4(:,1));
save('OMEETING_48k/OMch09.mat','OMch09');
[y4,Fs] = audioread('OMEETING_48k/ch10.wav');
OMch10 = (y4(:,1));
save('OMEETING_48k/OMch10.mat','OMch10');
[y4,Fs] = audioread('OMEETING_48k/ch11.wav');
OMch11 = (y4(:,1));
save('OMEETING_48k/OMch11.mat','OMch11');
[y4,Fs] = audioread('OMEETING_48k/ch12.wav');
OMch12 = (y4(:,1));
save('OMEETING_48k/OMch12.mat','OMch12');
[y4,Fs] = audioread('OMEETING_48k/ch13.wav');
OMch13 = (y4(:,1));
save('OMEETING_48k/OMch13.mat','OMch13');
[y4,Fs] = audioread('OMEETING_48k/ch14.wav');
OMch14 = (y4(:,1));
save('OMEETING_48k/OMch14.mat','OMch14');
[y4,Fs] = audioread('OMEETING_48k/ch15.wav');
OMch15 = (y4(:,1));
save('OMEETING_48k/OMch15.mat','OMch15');
[y4,Fs] = audioread('OMEETING_48k/ch16.wav');
OMch16 = (y4(:,1));
save('OMEETING_48k/OMch16.mat','OMch16');


[y5,Fs] = audioread('SCAFE_48k/ch01.wav');
SCch01 = (y5(:,1));
save('SCAFE_48k/SCch01.mat','SCch01');
[y5,Fs] = audioread('SCAFE_48k/ch02.wav');
SCch02 = (y5(:,1));
save('SCAFE_48k/SCch02.mat','SCch02');
[y5,Fs] = audioread('SCAFE_48k/ch03.wav');
SCch03 = (y5(:,1));
save('SCAFE_48k/SCch03.mat','SCch03');
[y5,Fs] = audioread('SCAFE_48k/ch04.wav');
SCch04 = (y5(:,1));
save('SCAFE_48k/SCch04.mat','SCch04');
[y5,Fs] = audioread('SCAFE_48k/ch05.wav');
SCch05 = (y5(:,1));
save('SCAFE_48k/SCch05.mat','SCch05');
[y5,Fs] = audioread('SCAFE_48k/ch06.wav');
SCch06 = (y5(:,1));
save('SCAFE_48k/SCch06.mat','SCch06');
[y5,Fs] = audioread('SCAFE_48k/ch07.wav');
SCch07 = (y5(:,1));
save('SCAFE_48k/SCch07.mat','SCch07');
[y5,Fs] = audioread('SCAFE_48k/ch08.wav');
SCch08 = (y5(:,1));
save('SCAFE_48k/SCch08.mat','SCch08');
[y5,Fs] = audioread('SCAFE_48k/ch09.wav');
SCch09 = (y5(:,1));
save('SCAFE_48k/SCch09.mat','SCch09');
[y5,Fs] = audioread('SCAFE_48k/ch10.wav');
SCch10 = (y5(:,1));
save('SCAFE_48k/SCch10.mat','SCch10');
[y5,Fs] = audioread('SCAFE_48k/ch11.wav');
SCch11 = (y5(:,1));
save('SCAFE_48k/SCch11.mat','SCch11');
[y5,Fs] = audioread('SCAFE_48k/ch12.wav');
SCch12 = (y5(:,1));
save('SCAFE_48k/SCch12.mat','SCch12');
[y5,Fs] = audioread('SCAFE_48k/ch13.wav');
SCch13 = (y5(:,1));
save('SCAFE_48k/SCch13.mat','SCch13');
[y5,Fs] = audioread('SCAFE_48k/ch14.wav');
SCch14 = (y5(:,1));
save('SCAFE_48k/SCch14.mat','SCch14');
[y5,Fs] = audioread('SCAFE_48k/ch15.wav');
SCch15 = (y5(:,1));
save('SCAFE_48k/SCch15.mat','SCch15');
[y5,Fs] = audioread('SCAFE_48k/ch16.wav');
SCch16 = (y5(:,1));
save('SCAFE_48k/SCch16.mat','SCch16');

%}

%% OPEN #1
for k = 1:5
    name = sprintf('KK_1_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Open #1', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_1_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Open #1', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_1_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Open #1', [name '.mat']), name);
    clear(name);
end
%% Close #2
for k = 1:5
    name = sprintf('KK_2_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Close #2', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_2_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Close #2', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_2_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Close #2', [name '.mat']), name);
    clear(name);
end
%% Pinch #3
for k = 1:5
    name = sprintf('KK_3_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Pinch #3', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_3_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Pinch #3', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_3_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Pinch #3', [name '.mat']), name);
    clear(name);
end
%% Point #4
for k = 1:5
    name = sprintf('KK_4_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Point #4', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_4_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Point #4', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_4_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Point #4', [name '.mat']), name);
    clear(name);
end
%% Grab #5
for k = 1:5
    name = sprintf('KK_5_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Grab #5', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_5_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Grab #5', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_5_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Grab #5', [name '.mat']), name);
    clear(name);
end
%% Soft #6
for k = 1:5
    name = sprintf('KK_6_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Soft #6', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_6_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Soft #6', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_6_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Soft #6', [name '.mat']), name);
    clear(name);
end
%% Gentle #7
for k = 1:5
    name = sprintf('KK_7_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Gentle #7', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_7_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Gentle #7', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_7_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Gentle #7', [name '.mat']), name);
    clear(name);
end
%% Medium #8
for k = 1:5
    name = sprintf('KK_8_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Medium #8', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_8_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Medium #8', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_8_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Medium #8', [name '.mat']), name);
    clear(name);
end
%% Hard #9
for k = 1:5
    name = sprintf('KK_9_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Hard #9', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_9_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Hard #9', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_9_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Hard #9', [name '.mat']), name);
    clear(name);
end
%% Balloon #10
for k = 1:5
    name = sprintf('KK_10_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kate_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Balloon #10', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('KC_10_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Kelsie_New', [name '.wav']));

    eval([name ' = y(:,1);']);
    save(fullfile('Balloon #10', [name '.mat']), name);
    clear(name);
end
for k = 1:5
    name = sprintf('AA_10_%d', k);
    [y, Fs] = audioread(fullfile('.wav_48K', 'Tony_New', [name '.m4a']));

    eval([name ' = y(:,1);']);
    save(fullfile('Balloon #10', [name '.mat']), name);
    clear(name);
end