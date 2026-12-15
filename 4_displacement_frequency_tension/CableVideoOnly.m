% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear all; close all;

% vid1 = VideoReader('V3-cropStabilized_bbox_NoSmooth_different_RepeatAgain.avi');
vid1 = VideoReader('Stable6.avi');
    
Frame1 = read(vid1,1);
imshow(Frame1);

% implay('Stable6.avi')



n=vid1.NumberOfFrames;


%% Cropping the bounding box
% 
% % %% Writer Obj starts
% % % % writerObj1 = VideoWriter('Cable1_2.avi');
% % % % Box=[157 310 176-157 338-310];  % for cable 1
% % % 
% % % % writerObj1 = VideoWriter('Cable1_3.avi');
% % % % Box=[241 273 257-241 293-273];  % for cable 1
% % % 
% % % % writerObj1 = VideoWriter('Cable2.avi');
% % % % Box=[189, 332, 201-189, 351-332];  % for cable 2 part 1
% % % 
% % % writerObj1 = VideoWriter('Cable2_2.avi');
% % % Box=[212, 318, 224-212, 336-318];  % for cable 2 part 2
% 
% writerObj1 = VideoWriter('Cable2_3.avi');
% Box=[200, 325, 212-200, 342-325];  % for cable 2 part 3

% writerObj1 = VideoWriter('Cable2_4.avi');
% Box=[178, 338, 189-178, 358-338];  % for cable 2 part 4

writerObj1 = VideoWriter('Cable2_5.avi');
Box=[226, 313, 236-226, 329-313];  % for cable 2 part 5

% 
% % 
% % % writerObj1 = VideoWriter('Cable3_1.avi');
% % % Box=[193, 350, 207-193, 369-350];  % for cable 3 part 1
% % 
% % % writerObj1 = VideoWriter('Cable3_2.avi');
% % % Box=[231, 331, 243-231, 348-331];  % for cable 3 part 2
% % 
% % % writerObj1 = VideoWriter('Cable4_1.avi');
% % % Box=[286, 338, 294-286, 347-338];  % for cable 4 Part 1
% % 
% % % writerObj1 = VideoWriter('Cable4_2.avi');
% % % Box=[306, 320, 316-306, 334-320];  % for cable 4 Part 1
% % 
% % % writerObj1 = VideoWriter('Cable5_1.avi');
% % % Box=[313, 332, 324-313, 341-332];  % for cable 5 Part 1
% % 
% % % writerObj1 = VideoWriter('Cable5_2.avi');
% % % Box=[278, 354, 288-278, 365-354];  % for cable 5 Part 1
% % 
% % % writerObj1 = VideoWriter('Cable6_1.avi');
% % % Box=[313, 332, 324-313, 341-332];  % for cable 5 Part 1
% % 
% % writerObj1 = VideoWriter('Cable6_2.avi');
% % Box=[278, 354, 288-278, 365-354];  % for cable 5 Part 1
% % 
% % 
% % 
% 



%% Video Writer object

open(writerObj1);

for i=1:n
  im=read(vid1,i);
  imc=imcrop(im, Box);% The dimention of the new video
  writeVideo(writerObj1,imc);     
end

close(writerObj1)

