% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
% In this part, the parts of video is cropped in time so that we can work with that. 
% The whole video consists of different parts and it is impossible to work with all that
% There are four different parts in the video. Hence there are 4 new videos are cextracted from the main file
% We will be mainly focussing on the first video

clc; clear all; close all;

vidReader = VideoReader('Cable-stayed bridge Dubrovnik.mp4');
implay('Cable-stayed bridge Dubrovnik.mp4');


%% Cable Vibration part 1
% writerObj1 = VideoWriter('V1-crop.mp4');
% open(writerObj1);
% 
% for i=346:490
%   imc=read(vidReader,i);
%   writeVideo(writerObj1,imc);    
% end
% 
% close(writerObj1)

%% Cable Vibration part 2
% writerObj2 = VideoWriter('V2-crop');
% open(writerObj2);
% 
% for i=537:1165
%   imc=read(vidReader,i);
%   writeVideo(writerObj2,imc);    
% end
% 
% close(writerObj2)

%% Cable Vibration part 3
% writerObj3 = VideoWriter('V3-crop');
% open(writerObj3);
% 
% for i=1225:1635
%   imc=read(vidReader,i);
%   writeVideo(writerObj3,imc);    
% end
% 
% close(writerObj3)

%% Cable Vibration part 4

% writerObj4 = VideoWriter('V4-crop');
% open(writerObj4);
% 
% for i=1928:2180
%   imc=read(vidReader,i);
%   writeVideo(writerObj4,imc);    
% end
% 
% close(writerObj4)