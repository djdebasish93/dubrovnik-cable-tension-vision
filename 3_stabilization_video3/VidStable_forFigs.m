% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% AS THE VIDEO MENTIONED THAT THIS CODE IS ONLY FOR MAKING THE FIGURE FOR PAPER

clc;clear all; close all;

    vidObj = VideoReader('V3-crop.avi');


    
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

col=[76, 600, 634, 634, 665, 680, 680, 715, 775, 773, 596, 77];
row=[346, 431, 182, 50, 47, 75, 181, 453, 460, 478, 472, 400];

% col=[69, 560, 595, 597, 632, 648, 650, 680, 753, 754, 552 65];
% row=[332, 428, 199, 51, 52, 73, 205, 477, 458, 478, 475, 399];
% 
points0=detectMinEigenFeatures(imgA);
% % points0=detectKAZEFeatures(imgA);
% points0=detectSURFFeatures(imgA);

xv = col;
yv = row;

xq = points0.Location(:,1);
yq = points0.Location(:,2);

in = inpolygon(xq,yq,xv,yv);
points1=points0.Location(in,:);

%%

figure; imshow(imgA); hold on;
plot(points1(:,1), points1(:,2), '+g'); %hold on; plot(points2);hold on; plot(points3); hold on; plot(points4); hold on; plot(points5); hold on; plot(points6); hold on; plot(points7);
% hold on; plot(points8); hold on; plot(points9); hold on; plot(points10); hold on; plot(points11);
title('Corners in A');

  vidObj = VideoReader('V3-crop.avi');
AA=read(vidObj, 1);
figure; imshow(AA); hold on;
plot(points1(:,1), points1(:,2), '+g'); %hold on; plot(points2);hold on; plot(points3); hold on; plot(points4); hold on; plot(points5); hold on; plot(points6); hold on; plot(points7);
% hold on; plot(points8); hold on; plot(points9); hold on; plot(points10); hold on; plot(points11);
title('Corners in A');