% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear all; close all;

vidReader = VideoReader('Cable-stayed bridge Dubrovnik.mp4');

%% Working with the 3rd part of the video (for finding the STFT)

Frame3 = read(vidReader,1225);   % this is the first frame of the 3rd part of the video

Box1=[241 273 257-241 293-273];  % for cable 1 part 3 (which is used for publishing)
Box2=[226, 313, 236-226, 329-313];  % for cable 2 part 5 (which is used for publishing)
% Box3=[193, 350, 207-193, 369-350];  % for cable 3 part 1
Box3=[231, 331, 243-231, 348-331];  % for cable 3 part 2
Box4=[286, 338, 294-286, 347-338];  % for cable 4 Part 1
Box5=[313, 332, 324-313, 341-332];  % for cable 5 Part 1

figure(1)
imshow(Frame3);
hold on; rectangle('Position', Box1, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box2, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box3, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box4, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box5, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')


%% Working with the 1st part of the video (do the direct FFT, not the window based FFT)


Frame1 = read(vidReader,347);   % this is the first frame of the 1st part of the video

Box11=[180 278 209-180 299-278];  % for cable 1 
Box12=[140, 336, 16, 17];  % for cable 2
Box13=[197, 329, 210-197, 340-329];  % for cable 3
Box14=[257, 321, 275-257, 337-321];  % for cable 4
Box15=[276, 331, 285-276, 342-331];  % for cable 5
Box16=[290, 355, 308-290, 383-355];  % for cable 6 (worst)
Box17=[344, 361, 363-344, 385-361]; 

figure(2)
imshow(Frame1);
hold on; rectangle('Position', Box11, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box12, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box13, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box14, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box15, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box16, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')
hold on; rectangle('Position', Box17, 'EdgeColor', 'r', 'LineWidth', 2, 'LineStyle','-')





