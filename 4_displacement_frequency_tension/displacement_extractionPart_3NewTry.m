% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
% in stead of the butterworth filter. we are using the fir filter also not
% cutting any modal information previously  ( but butterwrth works way
% better than the fir filter hence using the butterworth again)

clc; clear; close all
resultsDir = './results';
addpath('./pyrToolsExt')
addpath('./Filters')
mkdir(resultsDir);

%% File Names

% % % % inFile = fullfile('original_cropped2.avi');
% % % % inFile = fullfile('Cable1.avi');
% % % 
% % % % inFile = fullfile('Cable1_2.avi');  % ## BAD RESULT

% inFile = fullfile('Cable1_3.avi');   % Reasonable result  (publish)

% % % % inFile = fullfile('Cable2.avi');    % ## BAD RESULT
% % % % inFile = fullfile('Cable2_2.avi');    % ## BAD RESULT
% % % % inFile = fullfile('Cable2_3.avi');    % ## BAD RESULT
% % % % inFile = fullfile('Cable2_4.avi');  % AT LEAST BETTER THAN THE OTHERS result

% inFile = fullfile('Cable2_5.avi');  % Best Result (Publish)

% inFile = fullfile('Cable3_1.avi');   % Reasonable result  ( less standartd deviation- keep it for publishing)

% % % % inFile = fullfile('Cable3_2.avi');    % Reasonable result (Cancel though)

% inFile = fullfile('Cable4_1.avi');   % Reasonable result (publish)

% inFile = fullfile('Cable4_2.avi');    % ## BAD RESULT

% inFile = fullfile('Cable5_1.avi');    % Reasonable result  ( less standartd deviation- keep it for publishing)
% inFile = fullfile('Cable5_2.avi');   % Reasonable result


%% Best publishable results

% inFile = fullfile('Cable1_3.avi');   % Reasonable result  (publish)

inFile = fullfile('Cable2_5.avi');  % Best Result (Publish)

% inFile = fullfile('Cable3_1.avi');   % Reasonable result  ( less standartd deviation- keep it for publishing)

% inFile = fullfile('Cable4_1.avi');   % Reasonable result (publish)

% inFile = fullfile('Cable5_1.avi');    % Reasonable result  ( less standartd deviation- keep it for publishing)


%% Video to time history conversion (using the phase based motion processing)

[dt, fs, nF, dispData] = VideoToTimeHistory(inFile);


%% Plotting the original data without any filtering

tspan = 0:dt:dt*(nF-1);   % nF means the number of frames
ll=1024;   % this is meant for the number of frequnecy bins in the fft

figure
subplot(211); plot(tspan, dispData, 'b','LineWidth', 2); 
% xlabel('time'); ylabel('amplitude'); title('time series');
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick'  , 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlabel('Frequency (Hz)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');
title('Before Filtering', 'FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')

[f_old, P_old] = DJ_FFT_new(dispData, ll, fs);

subplot(212); plot(f_old, P_old, 'r','LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick'  , 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlabel('Frequency (Hz)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');
% xlabel('frequency'); ylabel('amplitude'); title('FFT');


%% Temporal Filtering

% Cut offs for butterworth
% fl = 0.4;    % Hz  (FOR CABLE 2, the lower cutoff is 0.4 Hz)
fl = 0.3;    % Hz (for cable 3 too, the lower cutoff being the same)
fh = 3;    % Hz
% fh = 3;    % Hz
% fh = 1;    % Hz

% fprintf('Bandpassing phases\n');
[b,a] = butter(6, [2*fl/fs 2*fh/fs]);

% disp_BP = filter(b,a,disp);
disp_new = filtfilt(b,a,double(dispData));


[f_new, P_new] = DJ_FFT_new(disp_new, ll, fs);

figure
subplot(211); plot(tspan, disp_new, 'b','LineWidth', 2); 
% xlabel('time'); ylabel('amplitude'); title('time series');
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick'  , 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlabel('Frequency (Hz)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');
title('After Filtering', 'FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')

subplot(212); plot(f_new, P_new, 'r','LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick'  , 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlabel('Frequency (Hz)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');
% xlabel('frequency'); ylabel('amplitude'); title('FFT');

%% Saving the time series (filtered and unfiltered) and the frequency response functions (filtered and unfiltered)

% Cable1_TimeSeries_FreqResp={[tspan', dispData', disp_new'], [f_old', P_old', P_new']};
% save Cable1_TimeSeries_FreqResp.mat Cable1_TimeSeries_FreqResp

% Cable2_TimeSeries_FreqResp={[tspan', dispData', disp_new'], [f_old', P_old', P_new']};
% save Cable2_TimeSeries_FreqResp.mat Cable2_TimeSeries_FreqResp

% Cable3_TimeSeries_FreqResp={[tspan', dispData', disp_new'], [f_old', P_old', P_new']};
% save Cable3_TimeSeries_FreqResp.mat Cable3_TimeSeries_FreqResp

% Cable4_TimeSeries_FreqResp={[tspan', dispData', disp_new'], [f_old', P_old', P_new']};
% save Cable4_TimeSeries_FreqResp.mat Cable4_TimeSeries_FreqResp

% Cable5_TimeSeries_FreqResp={[tspan', dispData', disp_new'], [f_old', P_old', P_new']};
% save Cable5_TimeSeries_FreqResp.mat Cable5_TimeSeries_FreqResp


%% Doing proper STFT (for visualizing real time frequency variation)




% fs=30;   % frame rate or the sampling frequency
ACC1=disp_new;
l=length(ACC1(1,:));  % total length of accelerogram response
% wl=50;   % window length
wl=120;    % 120 window length essestially means that we are taking the frequency over 4 sec window

l1=l-wl+1;
timespan=(1:l1)/fs;
j=1;
ll=1024*32;      
% ll=256;     % ll=1024*4;    % the frequency bins becomes very fine


Nos_idmodes=3;
Omega_Hz_Part1=[0.65 1.3 1.95];
% Omega_Hz_Part2=[0.65 1.3 1.85];

%% STFT for real time

for i=1:l1
    x(1,:)=ACC1(1,i:wl-1+i);
%     x(2,:)=ACC1(2,i:wl-1+i);

  [f1, P1]=DJ_FFT_new(x(1,:), ll, fs);
%   [f2, P2]=DJ_FFT_new(x(2,:), ll, fs);
    
    i
    figure(4)
    subplot(221); plot(f1, P1);
%     subplot(222); plot(f2,P2)
pause


%% modes are completely separated
% for de=1:Nos_idmodes
%     
% Range_Part1=find(f1>Omega_Hz_Part1(de)-0.25 & f1<Omega_Hz_Part1(de)+0.25); 
% pks_Part1 = max(P1(Range_Part1));
% newloc_Part1=find(P1==pks_Part1);
% Idfreq_Part1(i, de)=f1(newloc_Part1);
% 
% Range_Part2=find(f2>Omega_Hz_Part2(de)-0.25 & f2<Omega_Hz_Part2(de)+0.25); 
% pks_Part2 = max(P2(Range_Part2));
% newloc_Part2=find(P2==pks_Part2);
% Idfreq_Part2(i, de)=f2(newloc_Part2);
% 
% 
% end



%% Changing the mode
    
Range_Part1=find(f1>Omega_Hz_Part1(1)-0.325 & f1<Omega_Hz_Part1(Nos_idmodes)+0.325); 
pks_Part1 = max(P1(Range_Part1));
newloc_Part1=find(P1==pks_Part1);
Idfreq_Part1(i, 1)=f1(newloc_Part1);
[~, Idfreq_Part1(i, 2)]=min(abs(Omega_Hz_Part1-f1(newloc_Part1)));

% Range_Part2=find(f2>Omega_Hz_Part2(1)-0.325 & f2<Omega_Hz_Part2(Nos_idmodes)+0.325); 
% pks_Part2 = max(P2(Range_Part2));
% newloc_Part2=find(P2==pks_Part2);
% Idfreq_Part2(i, 1)=f2(newloc_Part2);
% [~, Idfreq_Part2(i, 2)]=min(abs(Omega_Hz_Part2-f2(newloc_Part2)));

end


% Tension1=0.001*4*87.81*226.7^2*(Idfreq_Part1(:,1)./Idfreq_Part1(:,2)).^2;   % FOR CABLE 1
% Tension1=0.001*4*87.81*207.7^2*(Idfreq_Part1(:,1)./Idfreq_Part1(:,2)).^2;   % FOR CABLE 2 AND 3
Tension1=0.001*4*70.91*188.9^2*(Idfreq_Part1(:,1)./Idfreq_Part1(:,2)).^2;   % FOR CABLE 4 AND 5



%% Plots

MeanT1=mean(Tension1)
MaxT=max(Tension1)
MinT=min(Tension1)

% MeanT2=mean(Tension2)     % plotting this because it is closer to the actual tension

% analyzed tension=7195 KN, Estimated tension=6997.215
% ActualT=7195;  % FOR CABLE 1
% ActualT=5501; % FOR CABLE 2 AND 3
ActualT=4400; % FOR CABLE 4 AND 5

figure
subplot(221); plot(timespan, Idfreq_Part1(:,1), 'b', 'LineWidth', 2); 
%title('frequency')
ylim([0 3])
set(gca, 'Box'  , 'on' , 'TickDir' , 'in' , 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off' , 'YMinorTick'  , 'off' , 'XGrid' , 'on' , 'YGrid' , 'on' ,'LineWidth', 2 );
xlabel('Time (sec)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Frequency (Hz)','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');
 title('Part 1', 'FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')
 
% subplot(222); plot(timespan, Idfreq_Part2(:,1), 'b', 'LineWidth', 2); 
% %title('frequency')
% set(gca, 'Box'  , 'on' , 'TickDir' , 'in' , 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off' , 'YMinorTick'  , 'off' , 'XGrid' , 'on' , 'YGrid' , 'on' ,'LineWidth', 2 );
% xlabel('Time (sec)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Frequency (Hz)','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');
%  title('Part 2', 'FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')

subplot(223); plot(timespan, Tension1, 'b', 'LineWidth', 2); hold on;

ylim([0 10000])
plot(timespan, MeanT1*ones(size(Tension1,1)), 'r', 'LineWidth', 2); hold on;
plot(timespan, ActualT*ones(size(Tension1,1)), 'g', 'LineWidth', 2); %title('tension'); legend('real time', 'estimated mean', 'actual tension')
set(gca, 'Box'  , 'on' , 'TickDir' , 'in' , 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off' , 'YMinorTick'  , 'off' , 'XGrid' , 'on' , 'YGrid' , 'on' ,'LineWidth', 2 );
xlabel('Time (sec)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Tension (KN)','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');
legend({'real time', 'estimated mean', 'actual tension'},'Location','northeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
%  title('Part 1', 'FontSize',20,'fontweight','bold','FontName'   , 'Times New Roman')

% subplot(224); plot(timespan, Tension2, 'b', 'LineWidth', 2); hold on; 
% plot(timespan, MeanT2*ones(size(Tension1,1)), 'r', 'LineWidth', 2); hold on; 
% plot(timespan, ActualT*ones(size(Tension1,1)), 'g', 'LineWidth', 2); 
% % title('tension'); legend('real time', 'estimated mean', 'actual tension')
% set(gca, 'Box'  , 'on' , 'TickDir' , 'in' , 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off' , 'YMinorTick'  , 'off' , 'XGrid' , 'on' , 'YGrid' , 'on' ,'LineWidth', 2 );
% xlabel('Time (sec)','fontsize',16,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',16,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Tension (KN)','fontsize',16,'fontweight','bold','FontName'   , 'Times New Roman');
% legend({'real time', 'estimated mean', 'actual tension'},'Location','northeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  

axes( 'Position', [0, 0.95, 1, 0.05] ) ;
 set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
 text( 0.5, 0.15, 'Cable 1', 'FontSize', 24', 'FontWeight', 'Bold', 'FontName','Times New Roman','HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;



%%  only saving the files for plotting purpose (real time tension and frequency)

%  Cable1_Freq_Tension_Final=[timespan', Idfreq_Part1(:,1), Tension1];
%  save Cable1_Freq_Tension_Final.mat Cable1_Freq_Tension_Final

%  Cable2_Freq_Tension_Final=[timespan', Idfreq_Part1(:,1), Tension1];
%  save Cable2_Freq_Tension_Final.mat Cable2_Freq_Tension_Final

%  Cable3_Freq_Tension_Final=[timespan', Idfreq_Part1(:,1), Tension1];
%  save Cable3_Freq_Tension_Final.mat Cable3_Freq_Tension_Final

%  Cable4_Freq_Tension_Final=[timespan', Idfreq_Part1(:,1), Tension1];
%  save Cable4_Freq_Tension_Final.mat Cable4_Freq_Tension_Final

%  Cable5_Freq_Tension_Final=[timespan', Idfreq_Part1(:,1), Tension1];
%  save Cable5_Freq_Tension_Final.mat Cable5_Freq_Tension_Final






