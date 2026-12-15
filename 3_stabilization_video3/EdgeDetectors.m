% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------

clc;clear all; close all;

vidObj = VideoReader('V3-cropStabilized_bbox_NoSmooth_different_RepeatAgain.avi');

Img=read(vidObj,1);