% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
% This code is only for paper figure
% to show that these are the corner points inside the polygon with which we
% are gonna stabilize the video


clc;clear all; close all;

    vidObj = VideoReader('V1-crop.avi');

  
    numFrames = 0;
    while hasFrame(vidObj)
        numFrames = numFrames + 1;
        A=readFrame(vidObj);
        GrayScaleA=rgb2gray(A);
%         CropA(:,:,numFrames)=A(140:end,1:250);
        CropA{numFrames}=GrayScaleA;
        clearvars A GrayScaleA
    end
    
imgA = CropA{1}; % Read first frame into imgA
Output{1}=CropA{1};

figure(1)
imshow(imgA)

% col=[69, 560, 595, 597, 632, 648, 650, 680, 632, 65];
% row=[332, 428, 199, 51, 52, 73, 205, 477, 477, 399];

col=[69, 560, 595, 597, 632, 648, 650, 680, 753, 754, 552 65];
row=[332, 428, 199, 51, 52, 73, 205, 477, 458, 478, 475, 399];

points0=detectMinEigenFeatures(imgA);

xv = col;
yv = row;

xq = points0.Location(:,1);
yq = points0.Location(:,2);

in = inpolygon(xq,yq,xv,yv);
points1=points0.Location(in,:);

figure; imshow(imgA); hold on;
plot(points1(:,1), points1(:,2), '+g'); %hold on; plot(points2);hold on; plot(points3); hold on; plot(points4); hold on; plot(points5); hold on; plot(points6); hold on; plot(points7);
% hold on; plot(points8); hold on; plot(points9); hold on; plot(points10); hold on; plot(points11);
title('Corners in A');