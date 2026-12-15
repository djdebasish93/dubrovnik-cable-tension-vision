% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
%% USE THIS CODE FOR PAPER

clc;clear all; close all;

vidObj = VideoReader('V3-crop.avi');
% vidObj = VideoReader('Stable1.avi');
% vidObj = VideoReader('Stable2.avi');
% vidObj = VideoReader('Stable3.avi');
% vidObj = VideoReader('Stable4.avi');
% vidObj = VideoReader('Stable5.avi');

%         AA=read(vidObj, 1);
        
    
    
    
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


%%
pointTracker = vision.PointTracker('MaxBidirectionalError', 2); 
% Initialize the tracker with the initial point locations and the initial video frame.
% points = points1.Location;    % coordinates of the corner points

% points = [points1.Location; points2.Location; points3.Location; points4.Location; points5.Location; points6.Location; points7.Location; points8.Location; points9.Location; points10.Location; points11.Location]; 

points=points1;
initialize(pointTracker, points, CropA{1});      
PointHistory(:,:,1)=points;

% figure(11)
    for i=1:numFrames

        [PointHistory(:,:,i), point_validity(:,i), scores(:,i)] = pointTracker(CropA{i});

    end
    


    for i=400%2:numFrames
        i
        pointsA=PointHistory(:,:,1);
[featuresA, pointsA] = extractFeatures(CropA{1}, pointsA);

        imgB = CropA{i}; % Read second frame into imgB
        pointsB=PointHistory(:,:,i);
        [featuresB, pointsB] = extractFeatures(CropA{i}, pointsB);
        
        indexPairs = matchFeatures(featuresA, featuresB);
        
pointsA = pointsA(indexPairs(:, 1), :);
pointsB = pointsB(indexPairs(:, 2), :);


[tform, pointsBm, pointsAm] = estimateGeometricTransform(...
    pointsB, pointsA, 'affine');
imgBp = imwarp(imgB, tform, 'OutputView', imref2d(size(imgB)));
pointsBmp = transformPointsForward(tform, pointsBm);

figure;
showMatchedFeatures(imgA, imgB, pointsA, pointsB);
legend({'Frame 1', 'Frame 400'}, 'Location', 'northwest' , 'Fontsize' , 24 , 'fontweight' , 'bold' , 'FontName',   'Times New Roman' );
title('Before Geometric Transform',  'Fontsize' , 24 , 'fontweight' , 'bold' , 'FontName',   'Times New Roman' );

figure;
showMatchedFeatures(imgA, imgBp, pointsAm, pointsBmp);
legend({'Frame 1', 'Frame 400'}, 'Location', 'northwest' , 'Fontsize' , 24 , 'fontweight' , 'bold' , 'FontName',   'Times New Roman' );
title('After Geometric Transform',  'Fontsize' , 24 , 'fontweight' , 'bold' , 'FontName',   'Times New Roman' );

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

% % writerObj = VideoWriter('Stable1');
% % writerObj = VideoWriter('Stable2');
% % writerObj = VideoWriter('Stable3');
% % writerObj = VideoWriter('Stable4');
% % writerObj = VideoWriter('Stable5');
% writerObj = VideoWriter('Stable6');
% 
% 
% 
% open(writerObj);
% 
% for i=1:numFrames
%   imc=Output{i};
%   writeVideo(writerObj,imc);    
% end
% 
% close(writerObj)









