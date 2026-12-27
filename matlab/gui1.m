function bank_security_system_GUI
    % Create a GUI window
    fig = uifigure('Name', 'Bank Security System', 'Position', [100 100 300 200]);
    
    % Create UI components
    nameLabel = uilabel(fig, 'Text', 'Name:', 'Position', [50 150 50 22]);
    nameEdit = uieditfield(fig, 'Position', [100 150 100 22]);
    
    enterButton = uibutton(fig, 'Text', 'Enter', 'Position', [120 100 60 22], 'ButtonPushedFcn', @(btn,event)enterCallback(nameEdit.Value));
    
    % Callback function
    function enterCallback(name)
        disp(['Processing with name: ' name]);
        % Call the main functionality with appropriate parameters
        main_function(name);
    end

    % Main function
    function main_function(name)
        % Your main code goes here
        K = 0;
        while K ~= 3
            K = menu('Security system for bank based on voice recognition in Bengali language', 'Sign up', 'Log in', 'Exit');
            clc;

            switch K
                case 1
                    mkdir(['Train', '/', 'Name', '/', name]); % Create a new folder using the name
                    mkdir(['Train', '/', 'ID', '/', name]);
                    N = input('How many train datasets do you want to create? ==> ');
                    for i = 1:N
                        filename = ['Train/Name/', name, '/', int2str(i), '.wav'];
                        % Call your train_name function here with filename
                        % train_name(filename);
                    end
                    for i = 1:N
                        filename = ['Train/Id/', name, '/', int2str(i), '.wav'];
                        % Call your train_id function here with filename
                        % train_id(filename);
                    end

                case 2
                    q = test_name('Test/unknown_2.wav');
                    r = test_id('Test/unknown_3.wav');
                    if strcmp(q, r)
                        [y, Fs] = audioread('Welcome.wav');
                        sound(y, Fs);
                        fprintf('Welcome %s', q);
                    else
                        [y, Fs] = audioread('Sorry.wav');
                        sound(y, Fs);
                    end

                case 3
                    [y, Fs] = audioread('Thank You.wav');
                    sound(y, Fs);
                    close all;  
            end
        end
    end
end