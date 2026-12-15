% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear all; close all;

vid1 = VideoReader('V1-cropStabilized_bbox_NoSmoothRepeat.avi');
    
Frame1 = read(vid1,1);
imshow(Frame1);
% % 
% % % implay('V1-cropStabilized_bbox_NoSmoothRepeat.avi')
% % 


%% Cable 1
% writerObj1 = VideoWriter('Cable1.avi');
% Box=[110 305 30 35];  % for cable 1    [0.4 Hz Not Prominant frequency]

% writerObj1 = VideoWriter('Cable1_2.avi');
% Box=[106 322 16 20];  % for cable 1   [ 0.4 hz prominant frequency   ]

% writerObj1 = VideoWriter('Cable1_3.avi');
% Box=[180 278 209-180 299-278];  % for cable 1    [0.6 Hz Prominant frequency (Take this for further analysis)]

%% Cable 2
% writerObj1 = VideoWriter('Cable2.avi');
% Box=[140, 336, 16, 17];  % for cable 2

%% Cable 3
% writerObj1 = VideoWriter('Cable3.avi');
% Box=[157, 349, 171-157, 361-349];  % for cable 3

% writerObj1 = VideoWriter('Cable3_2.avi');
% Box=[197, 329, 210-197, 340-329];  % for cable 3

%% Cable 4
% writerObj1 = VideoWriter('Cable4.avi');
% % % Box=[220, 351, 9, 8];  % for cable 3  %% bad bad
% Box=[225, 344, 10, 17];  % for cable 3

% writerObj1 = VideoWriter('Cable4_2.avi');
% Box=[257, 321, 275-257, 337-321];  % for cable 4

% writerObj1 = VideoWriter('Cable4_3.avi');
% Box=[252, 329, 264-252, 342-329];  % for cable 4

%% Cable 5
% writerObj1 = VideoWriter('Cable5.avi');
% Box=[242, 351, 10, 13];  % for cable 5

writerObj1 = VideoWriter('Cable5_2.avi');
Box=[276, 331, 285-276, 342-331];  % for cable 5

%% Cable 6-7
% writerObj1 = VideoWriter('Cable6.avi');
% Box=[319, 337, 337-319, 356-337];  % for cable 6 (0.62 (should be 0.7, 2nd and 3rd mode prominant)

% writerObj1 = VideoWriter('Cable6_2.avi');
% Box=[361, 304, 377-361, 324-304];  % for cable 6 (worst)

% writerObj1 = VideoWriter('Cable6_3.avi');
% Box=[290, 355, 308-290, 383-355];  % for cable 6 (worst)

%% Cable 8-9
% writerObj1 = VideoWriter('Cable8.avi');
% Box=[344, 361, 363-344, 385-361]; % worthless (from cable 6 onwards are not working properly because there are two cables in the video

%% Cable 10-11
% writerObj1 = VideoWriter('Cable10.avi');
% Box=[401, 368, 414-401, 386-368]; % worthless (from cable 6 onwards are not working properly because there are two cables in the video

% writerObj1 = VideoWriter('Cable10_2.avi');
% Box=[442, 314, 460-442, 334-314]; % worthless (from cable 6 onwards are not working properly because there are two cables in the video

%% Video Cropping Part
n=vid1.NumberOfFrames;
open(writerObj1);

for i=1:n
  im=read(vid1,i);
  imc=imcrop(im, Box);% The dimention of the new video
  writeVideo(writerObj1,imc);     
end

close(writerObj1)

