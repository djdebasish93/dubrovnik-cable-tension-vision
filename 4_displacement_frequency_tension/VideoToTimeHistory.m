% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
function [dt, fs, nF, dispData] = VideoToTimeHistory(inFile)

%% Specification of the video
vr = VideoReader(inFile);
[~, writeTag, ~] = fileparts(inFile);
FrameRate = vr.FrameRate;
fs = FrameRate;
dt = 1/fs;

scaleVideo = 1;
% scaleVideo = 0.8;





%% Starting with phase based motion magnification
% magPhase = 15;
% sigma = 3;         % Pixels
pyrType = 'quarterOctave';

%% Read Video & Configuration
vid = vr.read();
[~, ~, ~, nF] = size(vid);
frames = [1, nF];
refFrame = 1;
attenuateOtherFreq = false;

%% Compute spatial filters
vid = vid(:,:,:,frames(1):frames(2));
[~, ~, nC, nF] = size(vid);
[h,w] = size(imresize(vid(:,:,1,1), scaleVideo));
fprintf('Computing spatial filters\n');
ht = maxSCFpyrHt(zeros(h,w));
switch pyrType
    case 'octave'
        filters = getFilters([h w], 2.^[0:-1:-ht], 4);
        repString = 'octave';
        fprintf('Using octave bandwidth pyramid\n');
    case 'halfOctave'
        filters = getFilters([h w], 2.^[0:-0.5:-ht], 8,'twidth', 0.75);
        repString = 'halfOctave';
        fprintf('Using half octave bandwidth pyramid\n');
    case 'smoothHalfOctave'
        filters = getFiltersSmoothWindow([h w], 8, 'filtersPerOctave', 2);
        repString = 'smoothHalfOctave';
        fprintf('Using half octave pyramid with smooth window.\n');
    case 'quarterOctave'
        filters = getFiltersSmoothWindow([h w], 8, 'filtersPerOctave', 4);
        repString = 'quarterOctave';
        fprintf('Using quarter octave pyramid.\n');
    otherwise
        error('Invalid Filter Types');
end
[croppedFilters, filtIDX] = getFilterIDX(filters);

%% Initialization of motion magnified luma component
magnifiedLumaFFT = zeros(h,w,nF,'single');

buildLevel = @(im_dft, k) ifft2(ifftshift(croppedFilters{k}.* ...
    im_dft(filtIDX{k,1}, filtIDX{k,2})));

reconLevel = @(im_dft, k) 2*(croppedFilters{k}.*fftshift(fft2(im_dft)));

%% First compute phase differences from reference frame
numLevels = numel(filters);
fprintf('Moving video to Fourier domain\n');
vidFFT = zeros(h,w,nF,'single');
for k = 1:nF
    originalFrame = rgb2ntsc(im2single(vid(:,:,:,k)));
    tVid = imresize(originalFrame(:,:,1), [h w]);
    vidFFT(:,:,k) = single(fftshift(fft2(tVid)));
end
level = 20;

%% Compute phases of level
% We assume that the video is mostly static
pyrRef = buildLevel(vidFFT(:,:,refFrame), level);
pyrRefPhaseOrig = pyrRef./abs(pyrRef);
pyrRef = angle(pyrRef);

delta = zeros(size(pyrRef,1), size(pyrRef,2) ,nF,'single');
fprintf('Processing level %d of %d\n', level, numLevels);


for frameIDX = 1:nF
    filterResponse = buildLevel(vidFFT(:,:,frameIDX), level);
    pyrCurrent = angle(filterResponse);
    amp = abs(filterResponse);
    sum_amp = sum(amp(:));
    
    delta(:,:,frameIDX) = single(mod(pi+pyrCurrent-pyrRef,2*pi)-pi);
    disp0 = delta(:,:,frameIDX).* amp / sum_amp;
    dispData(frameIDX) = sum(disp0(:)) ;
end


end

