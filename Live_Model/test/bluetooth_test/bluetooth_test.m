clear;clc;

s=serialport('COM3',9600); % create serial communication object
pause(2);

a = 1
while (a) 
    write(s, '1', "char");

    pause(5);

    %writeDigitalPin(s, 'D2', 0);
    %writeline(s, "0"); 
    write(s, '0', "char");

    pause(5);
end