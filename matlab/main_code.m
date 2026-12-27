clc;
clear;
close all;

K=1;
while K~=3
    K = menu('Security system for bank based on voice recognition in Bengali language', 'Sign up', 'Log in', 'Exit');

    clc;

    switch K
        case 1
            Name = input('Enter your name :','s');

            % Check if the directory for the user already exists
            trainDir = ['Train/', 'Name/', Name];
            if exist(trainDir, 'dir')
                disp('Directory already exists. Adding new data to existing directory.');
            else
                mkdir(trainDir);
                disp('New directory created.');
            end

            if exist(['Train/', 'Id/', Name], 'dir')
                disp('Directory already exists. Adding new data to existing directory.');
            else
                mkdir(['Train/', 'Id/', Name]);
                disp('New directory created.');
            end
            
            % Count number of existing data files
            oldDataFiles = dir([trainDir, '/*.wav']);
            numOldData = length(oldDataFiles);

            N=input('How many train datasets do you want to add? ==> ');

            for i=1:N
                filename=['Train/Name/',Name,'/',int2str(numOldData+i),'.wav'];
                train_name(filename);
            end
            
            for i=1:N
                filename=['Train/Id/',Name,'/',int2str(numOldData+i),'.wav'];
                train_id(filename);
            end
            
        case 2
            q = test_name('Test/unknown_2.wav');
            r = test_id('Test/unknown_3.wav');
            
            if strcmp(q, r)
                [y, Fs] = audioread('Welcome1.wav');
                sound(y,Fs);
                disp('Welcome');
            else
                [y, Fs] = audioread('Sorry.wav');
                sound(y,Fs);
            end

        case 3
            [y, Fs] = audioread('Thank You.wav');
            sound(y,Fs);
            close all;  
    end
end