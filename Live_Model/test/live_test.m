clc;clear;

% Sample
% Write
% Read from buffer

frameLength = 2048;

fileReader = dsp.AudioFileReader("../../Training_Data/Clean_Inputs/KK_0.wav",SamplesPerFrame=frameLength);

as = audiostreamer("recorder");
fileWriter = dsp.AudioFileWriter(SampleRate=as.SampleRate);

scope = timescope( ...
    SampleRate=fileReader.SampleRate, ...
    TimeSpanSource="property", ...
    TimeSpan=2, ...
    BufferLength=fileReader.SampleRate*2*2, ...
    YLimits=[-1,1], ...
    TimeSpanOverrunAction="Scroll");

reverb = reverberator( ...
    SampleRate=fileReader.SampleRate, ...
    PreDelay=0.5, ...
    WetDryMix=0.4);

while ~isDone(fileReader)
    signal = fileReader();
    reverbSignal = reverb(signal);
    play(as,reverbSignal);
    scope([signal,mean(reverbSignal1,2)])
end

process = @(x) x.*5;

disp("Begin Signal Input...")

record(as)
tic

while toc<5
    mySignal = read(as,frameLength);
    myProcessedSignal = process(mySignal);
    fileWriter(myProcessedSignal);
end

disp("End Signal Input")

stop(as)

release(as)
release(fileWriter)