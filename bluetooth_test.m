clear s;clc;
%arduinosetup
%delete(serialportfind);

%s = arduino('COM5', 'Due');

s=serialport('COM3',9600); % create serial communication object
%s=serialport('COM5',115200);

pause(2);

%writeDigitalPin(s, 'D2', 1);
%writeline(s, "1"); 
%a=0;
%while (a~=1) 
%    input("enter input:",a);
    write(s, '1', "char");
    pause(5);
    write(s, '0', "char");
    pause(5);
%end
%writeDigitalPin(s, 'D2', 0);
%writeline(s, "0"); 

%clear s;
%fopen(s); % initiate bluetooth communication

%fprintf(s,1);
%pause(5);
%fclose(s); % Close bluetooth communication