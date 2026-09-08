clear;clc;
%arduinosetup
%delete(serialportfind);

%s = arduino('COM5', 'Due');

s=serialport('COM7',9600); % create serial communication object
%s=serialport('COM5',115200);

pause(2);

%writeDigitalPin(s, 'D2', 1);
%writeline(s, "1"); 
write(s, '1', "char");

pause(5);

%writeDigitalPin(s, 'D2', 0);
%writeline(s, "0"); 
write(s, '0', "char");

pause(5);

%clear s;
%fopen(s); % initiate bluetooth communication

%fprintf(s,1);
%pause(5);
%fclose(s); % Close bluetooth communication