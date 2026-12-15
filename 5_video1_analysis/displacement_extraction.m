% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
% This plot works (but we are taking the frequency variation through the
% time so this is not the real time frequency measurment)

clc; clear; close all
resultsDir = './results';
addpath('./pyrToolsExt')
addpath('./Filters')
mkdir(resultsDir);
%% 
% inFile = fullfile('original_cropped2.avi');

% inFile = fullfile('Cable1.avi');   % Cable 1 Exact=0.647, This case = 0.5273 (cancel)
% inFile = fullfile('Cable1_2.avi');     %This case = 0.498 (cancel)
inFile = fullfile('Cable1_3.avi');   %% best in Cable 1   ; %This case = 0.6226  (******)

% inFile = fullfile('Cable2.avi');   % Cable 2 Exact=0.646, This case=0.6592 (*****)

% inFile = fullfile('Cable3.avi');
% inFile = fullfile('Cable3_2.avi');   % Cable 3 Exact=0.646, This case=0.6592 (*****)

% inFile = fullfile('Cable4.avi');
% inFile = fullfile('Cable4_2.avi');   % Cable 4 Exact=0.659, This case=0.6006 (*****)
% inFile = fullfile('Cable4_3.avi');

% inFile = fullfile('Cable5.avi');
% inFile = fullfile('Cable5_2.avi');     % Cable 5 Exact=0.659, This case=0.6372 (*****)

% inFile = fullfile('Cable6.avi');
% inFile = fullfile('Cable6_3.avi');   % Cable 6 Exact=0.719, This case=0.7251 (*****)

% inFile = fullfile('Cable8.avi');    % Cable 8 Exact=0.749, This case=0.7251 (*****)

% inFile = fullfile('Cable10.avi');
% inFile = fullfile('Cable10_2.avi');

vr = VideoReader(inFile);
[~, writeTag, ~] = fileparts(inFile);
FrameRate = vr.FrameRate;
fs = FrameRate;
dt = 1/fs;
scaleVideo = 0.8;
% fl = 0.1;    % Hz
fl = 0.4;    % Hz
% fh = 10;    % Hz
fh = 3;    % Hz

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
    disp(frameIDX) = sum(disp0(:)) ;
end
%% Temporal Filtering
fprintf('Bandpassing phases\n');
[b,a] = butter(3,[2*fl/fs 2*fh/fs]);

disp_BP = filter(b,a,disp);
% disp_BP = FIRWindowBP(double(disp), fl/fs,fh/fs);
delta_BP = FIRWindowBP(delta, fl/fs,fh/fs);

%% FFT normal
% tspan = 0:dt:dt*(nF-1);
% % delta_reshape = reshape(delta_BP,w*h,nF);
% Y = fft(disp_BP);
% 
% P2 = abs(Y/nF);
% P1 = P2(1:nF/2+1);
% P1(2:end-1) = 2*P1(2:end-1);
% 
% f = fs*(0:(nF/2))/nF;

%% FFT more dense

tspan = 0:dt:dt*(nF-1);
% delta_reshape = reshape(delta_BP,w*h,nF);

ll=1024*4;
Y = fft(disp_BP,ll);
nF=ll;

P2 = abs(Y/nF);
P1 = P2(1:nF/2+1);
P1(2:end-1) = 2*P1(2:end-1);

f = fs*(0:(nF/2))/nF;








%% Plots only
figure()
subplot(211)
plot(tspan,disp_BP,'b','LineWidth', 2)
  set(gca, ...
  'Box'         , 'on'     , ...
  'TickDir'     , 'in'     , ...
  'TickLength'  , [.015 .015] , ...
  'XMinorTick'  , 'off'      , ...
  'YMinorTick'  , 'off'      , ...
  'XGrid'       , 'on'      , ...
  'YGrid'       , 'on'      , ...
  'LineWidth'   , 2         );
xlabel('Time (sec)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');

 title('Cable 5', 'FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')

subplot(212)
plot(f,P1,'r','LineWidth', 2)
  set(gca, ...
  'Box'         , 'on'     , ...
  'TickDir'     , 'in'     , ...
  'TickLength'  , [.015 .015] , ...
  'XMinorTick'  , 'off'      , ...
  'YMinorTick'  , 'off'      , ...
  'XGrid'       , 'on'      , ...
  'YGrid'       , 'on'      , ...
  'LineWidth'   , 2         );
xlabel('Frequency (Hz)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');


% TimeDom1=[tspan',disp_BP'];
% FreqDom1=[f', P1'];
% save TimeDom1.mat TimeDom1
% save FreqDom1.mat FreqDom1

% TimeDom2=[tspan',disp_BP'];
% FreqDom2=[f', P1'];
% save TimeDom2.mat TimeDom2
% save FreqDom2.mat FreqDom2

% TimeDom3=[tspan',disp_BP'];
% FreqDom3=[f', P1'];
% save TimeDom3.mat TimeDom3
% save FreqDom3.mat FreqDom3

% TimeDom4=[tspan',disp_BP'];
% FreqDom4=[f', P1'];
% save TimeDom4.mat TimeDom4
% save FreqDom4.mat FreqDom4

% TimeDom5=[tspan',disp_BP'];
% FreqDom5=[f', P1'];
% save TimeDom5.mat TimeDom5
% save FreqDom5.mat FreqDom5

% TimeDom6=[tspan',disp_BP'];
% FreqDom6=[f', P1'];
% save TimeDom6.mat TimeDom6
% save FreqDom6.mat FreqDom6

% TimeDom7=[tspan',disp_BP'];
% FreqDom7=[f', P1'];
% save TimeDom7.mat TimeDom7
% save FreqDom7.mat FreqDom7

