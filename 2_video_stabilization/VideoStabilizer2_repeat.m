% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
% but one stabilization don't do that much good work, hence repeating the
% stabilizing process over and over again hoping that the produced
% stabiized video will be very stable and then it will be worth working
% with


clc;clear all; close all;

%     vidObj = VideoReader('V1-cropStabilized_bbox_NoSmooth.avi');
vidObj = VideoReader('V1-cropStabilized_bbox_NoSmoothRepeat.avi');
    
    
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
% BW=roipoly(imgA, col, row);
% NewImg=imgA;
% NewImg(~BW)=0;
% points1 = detectMinEigenFeatures(NewImg);

bbox1=[560, 45, 120, 430];
points1 = detectMinEigenFeatures(imgA, 'ROI', bbox1);

bbox2=[673, 453, 85, 26];
points2 = detectMinEigenFeatures(imgA, 'ROI', bbox2);

bbox3=[523, 425, 43, 47];
points3 = detectMinEigenFeatures(imgA, 'ROI', bbox3);

bbox4=[447, 409, 76, 50];
points4 = detectMinEigenFeatures(imgA, 'ROI', bbox4);

bbox5=[385, 400, 62, 49];
points5 = detectMinEigenFeatures(imgA, 'ROI', bbox5);

bbox6=[330, 390, 55, 45];
points6 = detectMinEigenFeatures(imgA, 'ROI', bbox6);

bbox7=[275, 380, 55, 55];
points7 = detectMinEigenFeatures(imgA, 'ROI', bbox7);

bbox8=[210, 370, 65, 55];
points8 = detectMinEigenFeatures(imgA, 'ROI', bbox8);

bbox9=[150, 355, 60, 60];
points9 = detectMinEigenFeatures(imgA, 'ROI', bbox9);

bbox10=[110, 350, 40, 40];
points10 = detectMinEigenFeatures(imgA, 'ROI', bbox10);

bbox11=[65, 340, 45, 60];
points11 = detectMinEigenFeatures(imgA, 'ROI', bbox11);


figure; imshow(imgA); hold on;
plot(points1); hold on; plot(points2);hold on; plot(points3); hold on; plot(points4); hold on; plot(points5); hold on; plot(points6); hold on; plot(points7);
hold on; plot(points8); hold on; plot(points9); hold on; plot(points10); hold on; plot(points11);
title('Corners in A');

pointTracker = vision.PointTracker('MaxBidirectionalError', 2); 
% Initialize the tracker with the initial point locations and the initial video frame.
% points = points1.Location;    % coordinates of the corner points

points = [points1.Location; points2.Location; points3.Location; points4.Location; points5.Location; points6.Location; points7.Location; points8.Location; points9.Location; points10.Location; points11.Location]; 

initialize(pointTracker, points, CropA{1});      
PointHistory(:,:,1)=points;

% figure(11)
    for i=1:numFrames
%         CurrentVideoFrame=CropA(:,:,i);
        [PointHistory(:,:,i), point_validity(:,i), scores(:,i)] = pointTracker(CropA{i});
%         [PointHistory(:,:,i), isFound] = step(pointTracker, CurrentVideoFrame);
%         imshow(CropA(:,:,i));   % playing the movie in image sequence

% imshow(CropA{i}); 
% hold on
% plot(PointHistory(:,1,i), PointHistory(:,2,i), '+');
    end
    


    for i=2:numFrames
        i
        pointsA=PointHistory(:,:,1);
[featuresA, pointsA] = extractFeatures(CropA{1}, pointsA);

        imgB = CropA{i}; % Read second frame into imgB
        pointsB=PointHistory(:,:,i);
        [featuresB, pointsB] = extractFeatures(CropA{i}, pointsB);
        
        indexPairs = matchFeatures(featuresA, featuresB);
        
pointsA = pointsA(indexPairs(:, 1), :);
pointsB = pointsB(indexPairs(:, 2), :);

% figure; showMatchedFeatures(imgA, imgB, pointsA, pointsB);
% legend('A', 'B');

[tform, pointsBm, pointsAm] = estimateGeometricTransform(...
    pointsB, pointsA, 'affine');
imgBp = imwarp(imgB, tform, 'OutputView', imref2d(size(imgB)));
pointsBmp = transformPointsForward(tform, pointsBm);

% figure;
% showMatchedFeatures(imgA, imgBp, pointsAm, pointsBmp);
% legend('A', 'B');

% % Extract scale and rotation part sub-matrix.
% H = tform.T;
% R = H(1:2,1:2);
% % Compute theta from mean of two possible arctangents
% theta = mean([atan2(R(2),R(1)) atan2(-R(3),R(4))]);
% % Compute scale from mean of two stable mean calculations
% scale = mean(R([1 4])/cos(theta));
% % Translation remains the same:
% translation = H(3, 1:2);
% % Reconstitute new s-R-t transform:
% HsRt = [[scale*[cos(theta) -sin(theta); sin(theta) cos(theta)]; ...
%   translation], [0 0 1]'];
% tformsRT = affine2d(HsRt);
% 
% imgBold = imwarp(imgB, tform, 'OutputView', imref2d(size(imgB)));
% imgBsRt = imwarp(imgB, tformsRT, 'OutputView', imref2d(size(imgB)));
        
         Output{i}=imgBp;
% Output{i}=imgBsRt;
        
    end

% writerObj = VideoWriter('V1-cropStabilized_bbox_NoSmoothRepeat');
writerObj = VideoWriter('V1-cropStabilized_bbox_NoSmoothRepeatAgain');

open(writerObj);

for i=1:numFrames
  imc=Output{i};
  writeVideo(writerObj,imc);    
end

close(writerObj)









