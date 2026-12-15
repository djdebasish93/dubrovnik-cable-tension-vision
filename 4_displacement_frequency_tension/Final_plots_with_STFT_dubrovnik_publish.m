% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc;clear all;close all


%% Real Time Tension History Plot
% load Cable1001FreqHist.mat
% load Cable1002FreqHist.mat
% load Cable1003FreqHist.mat
% load Cable1004FreqHist.mat
% load Cable1005FreqHist.mat


load Cable1_Freq_Tension_Final.mat
load Cable2_Freq_Tension_Final.mat
load Cable3_Freq_Tension_Final.mat
load Cable4_Freq_Tension_Final.mat
load Cable5_Freq_Tension_Final.mat


TimeSeries=Cable1_Freq_Tension_Final(:,1);

MeanT1=mean(Cable1_Freq_Tension_Final(:,3));
StdevT1=std(Cable1_Freq_Tension_Final(:,3));
CovT1=StdevT1/MeanT1;
ActualT1=7195;  % FOR CABLE 1

MeanT2=mean(Cable2_Freq_Tension_Final(:,3));
StdevT2=std(Cable2_Freq_Tension_Final(:,3));
CovT2=StdevT2/MeanT2;
ActualT2=5501;  % FOR CABLE 2

MeanT3=mean(Cable3_Freq_Tension_Final(:,3));
StdevT3=std(Cable3_Freq_Tension_Final(:,3));
CovT3=StdevT3/MeanT3;
ActualT3=5501;  % FOR CABLE 3

MeanT4=mean(Cable4_Freq_Tension_Final(:,3));
StdevT4=std(Cable4_Freq_Tension_Final(:,3));
CovT4=StdevT4/MeanT4;
ActualT4=4400;  % FOR CABLE 4

MeanT5=mean(Cable5_Freq_Tension_Final(:,3));
StdevT5=std(Cable5_Freq_Tension_Final(:,3));
CovT5=StdevT5/MeanT5;
ActualT5=4400;  % FOR CABLE 5

AllTable=[MeanT1, StdevT1, CovT1; MeanT2, StdevT2, CovT2; MeanT3, StdevT3, CovT3; MeanT4, StdevT4, CovT4; MeanT5, StdevT5, CovT5 ]


TransitionFreq1=0.975;
TransitionFreq2=1.625;



figure(1)
subplot(321)
plot(TimeSeries, Cable1_Freq_Tension_Final(:,3), 'k', 'LineWidth', 2); hold on
plot(TimeSeries, MeanT1*ones(numel(TimeSeries),1), 'r', 'LineWidth', 2); hold on;
plot(TimeSeries, ActualT1*ones(numel(TimeSeries),1), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0 10000])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Tension Force (KN)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(a) Cable 1', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')

 
 subplot(322)
plot(TimeSeries, Cable2_Freq_Tension_Final(:,3), 'k', 'LineWidth', 2); hold on
plot(TimeSeries, MeanT2*ones(numel(TimeSeries),1), 'r', 'LineWidth', 2); hold on;
plot(TimeSeries, ActualT2*ones(numel(TimeSeries),1), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0 10000])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Tension Force (KN)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(b) Cable 2', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
  subplot(323)
plot(TimeSeries, Cable3_Freq_Tension_Final(:,3), 'k', 'LineWidth', 2); hold on
plot(TimeSeries, MeanT3*ones(numel(TimeSeries),1), 'r', 'LineWidth', 2); hold on;
plot(TimeSeries, ActualT3*ones(numel(TimeSeries),1), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0 10000])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Tension Force (KN)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(c) Cable 3', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
   subplot(324)
plot(TimeSeries, Cable4_Freq_Tension_Final(:,3), 'k', 'LineWidth', 2); hold on
plot(TimeSeries, MeanT4*ones(numel(TimeSeries),1), 'r', 'LineWidth', 2); hold on;
plot(TimeSeries, ActualT4*ones(numel(TimeSeries),1), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0 10000])
xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Tension Force (KN)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(d) Cable 4', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
    subplot(325)
plot(TimeSeries, Cable5_Freq_Tension_Final(:,3), 'k', 'LineWidth', 2); hold on
plot(TimeSeries, MeanT5*ones(numel(TimeSeries),1), 'r', 'LineWidth', 2); hold on;
plot(TimeSeries, ActualT5*ones(numel(TimeSeries),1), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0 10000])
xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Tension Force (KN)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(e) Cable 5', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
%  legend({'real time', 'estimated mean', 'actual tension'},'Location','northeast','FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')  
   legend({'Real-Time Tension','Mean Estimated Tension' ,'Actual Tension'},...
     'Location','northeast', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
 
 Cable1_actual=[0.647, 1.23, 1.862];
  Cable2_actual=[0.646, 1.214, 1.859];
    Cable3_actual=[0.646, 1.214, 1.859];
    Cable4_actual=[0.659, 1.308, 2.016];
    Cable5_actual=[0.659, 1.308, 2.016];
 
 figure(2)
 subplot(321)
plot(TimeSeries, Cable1_Freq_Tension_Final(:,2), 'b', 'LineWidth', 2); hold on
% plot([0 10], TransitionFreq1*ones(1, 2), 'k','LineWidth', 2); hold on
plot([0 10], TransitionFreq2*ones(1, 2), 'k','LineWidth', 2); hold on
plot([0 10], Cable1_actual(2)*ones(1, 2), '--r','LineWidth', 2); hold on
plot([0 10], Cable1_actual(3)*ones(1, 2), '--r','LineWidth', 2);
% plot(TimeSeries, MeanT1*ones(numel(TimeSeries)), 'r', 'LineWidth', 2); hold on;
% plot(TimeSeries, ActualT1*ones(numel(TimeSeries)), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0.5 2.5])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(a) Cable 1', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
 
 
 
  subplot(322)
plot(TimeSeries, Cable2_Freq_Tension_Final(:,2), 'b', 'LineWidth', 2); hold on
plot([0 10], TransitionFreq1*ones(1, 2), 'k','LineWidth', 2); hold on
plot([0 10], Cable2_actual(1)*ones(1, 2), '--r','LineWidth', 2); hold on
plot([0 10], Cable2_actual(2)*ones(1, 2), '--r','LineWidth', 2);

% plot([0 10], TransitionFreq2*ones(1, 2), 'k','LineWidth', 2)
% plot(TimeSeries, MeanT1*ones(numel(TimeSeries)), 'r', 'LineWidth', 2); hold on;
% plot(TimeSeries, ActualT1*ones(numel(TimeSeries)), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0 2])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(b) Cable 2', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
  subplot(323)
plot(TimeSeries, Cable3_Freq_Tension_Final(:,2), 'b', 'LineWidth', 2); hold on
plot([0 10], Cable3_actual(1)*ones(1, 2), '--r','LineWidth', 2); 
% plot([0 10], TransitionFreq1*ones(1, 2), 'r','LineWidth', 2); 
% plot(TimeSeries, MeanT1*ones(numel(TimeSeries)), 'r', 'LineWidth', 2); hold on;
% plot(TimeSeries, ActualT1*ones(numel(TimeSeries)), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0 1])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(c) Cable 3', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
 
  subplot(324)
plot(TimeSeries, Cable4_Freq_Tension_Final(:,2), 'b', 'LineWidth', 2); hold on
plot([0 10], Cable4_actual(1)*ones(1, 2), '--r','LineWidth', 2); 
% plot([0 10], TransitionFreq1*ones(1, 2), 'r','LineWidth', 2); 
% plot(TimeSeries, MeanT1*ones(numel(TimeSeries)), 'r', 'LineWidth', 2); hold on;
% plot(TimeSeries, ActualT1*ones(numel(TimeSeries)), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0 1])
xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(d) Cable 4', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
  subplot(325)
plot(TimeSeries, Cable5_Freq_Tension_Final(:,2), 'b', 'LineWidth', 2); hold on
plot([0 10], Cable5_actual(1)*ones(1, 2), '--r','LineWidth', 2); 
% plot([0 10], TransitionFreq1*ones(1, 2), 'r','LineWidth', 2); 
% plot(TimeSeries, MeanT1*ones(numel(TimeSeries)), 'r', 'LineWidth', 2); hold on;
% plot(TimeSeries, ActualT1*ones(numel(TimeSeries)), '--b', 'LineWidth', 2);
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlim([0 10]); ylim([0 1])
xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(e) Cable 5', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
 
  axes( 'Position', [0, 0.95, 1, 0.05] ) ;  set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
text( 0.5, 0, 'Mode 3 (1.862 Hz)', 'FontSize', 20', 'FontWeight', 'Bold', 'FontName','Times New Roman', 'HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;

   axes( 'Position', [0, 0.85, 1, 0.05] ) ; set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
 text( 0.5, 0, 'Mode 2 (1.23 Hz)', 'FontSize', 20', 'FontWeight', 'Bold', 'FontName','Times New Roman','HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;
 
%     axes( 'Position', [0, 0.75, 1, 0.05] ) ; set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
%  text( 0.5, 0, 'Mode 1', 'FontSize', 20', 'FontWeight', 'Bold', 'FontName','Times New Roman','HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;
 
%   axes( 'Position', [0, 0.65, 1, 0.05] ) ;  set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
% text( 0.5, 0, 'Mode 3', 'FontSize', 20', 'FontWeight', 'Bold', 'FontName','Times New Roman', 'HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;

   axes( 'Position', [0, 0.55, 1, 0.05] ) ; set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
 text( 0.5, 0, 'Mode 2 (1.214 Hz)', 'FontSize', 20', 'FontWeight', 'Bold', 'FontName','Times New Roman','HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;
 
    axes( 'Position', [0, 0.45, 1, 0.05] ) ; set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
 text( 0.5, 0, 'Mode 1 (0.646 Hz)', 'FontSize', 20', 'FontWeight', 'Bold', 'FontName','Times New Roman','HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;
 
     axes( 'Position', [0, 0.35, 1, 0.05] ) ; set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
 text( 0.5, 0, 'Mode 1 (0.646 Hz)', 'FontSize', 20', 'FontWeight', 'Bold', 'FontName','Times New Roman','HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;
 
     axes( 'Position', [0, 0.25, 1, 0.05] ) ; set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
 text( 0.5, 0, 'Mode 1 (0.659 Hz)', 'FontSize', 20', 'FontWeight', 'Bold', 'FontName','Times New Roman','HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;
 
     axes( 'Position', [0, 0.15, 1, 0.05] ) ; set( gca, 'Color', 'None', 'XColor', 'None', 'YColor', 'None' ) ;
 text( 0.5, 0, 'Mode 1 (0.659 Hz)', 'FontSize', 20', 'FontWeight', 'Bold', 'FontName','Times New Roman','HorizontalAlignment', 'Center', 'VerticalAlignment', 'Bottom' ) ;
 
 
 %% Time series and Freq Spectra plot
 
load Cable1_TimeSeries_FreqResp.mat
load Cable2_TimeSeries_FreqResp.mat
load Cable3_TimeSeries_FreqResp.mat
load Cable4_TimeSeries_FreqResp.mat
load Cable5_TimeSeries_FreqResp.mat

OnlyTimeHistories=[Cable1_TimeSeries_FreqResp{1,1}, Cable2_TimeSeries_FreqResp{1,1}, Cable3_TimeSeries_FreqResp{1,1}, Cable4_TimeSeries_FreqResp{1,1}, Cable5_TimeSeries_FreqResp{1,1}];
OnlyFreqHistories=[Cable1_TimeSeries_FreqResp{1,2}, Cable2_TimeSeries_FreqResp{1,2}, Cable3_TimeSeries_FreqResp{1,2}, Cable4_TimeSeries_FreqResp{1,2}, Cable5_TimeSeries_FreqResp{1,2}];

TitleArray={'(a) Cable 1', '(b) Cable 2', '(c) Cable 3', '(d) Cable 4', '(e) Cable 5'};

% this is the raw time history plot
figure(3)
for i=1:5
subplot(3,2,i)
plot(OnlyTimeHistories(:,1), OnlyTimeHistories(:, 3*(i-1)+2));
title(TitleArray{i}, 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
end

% this is the filtered time history plot
figure(4)
for i=1:5
subplot(3,2,i)
plot(OnlyTimeHistories(:,1), OnlyTimeHistories(:, 3*i), 'b', 'LineWidth', 2);


set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);

if i<3
    ylim([-1.3 1.3])
else 
    ylim([-1 1])
end

% xlim([0 10]); ylim([0 10000])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
 
 if i>3
 xlabel('Time (Sec)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 end
 
 if (i==3) || (i==4)
ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 end
 
 title(TitleArray{i}, 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
end

% this is the raw time history plot
figure(5)
for i=1:5
subplot(3,2,i)
plot(OnlyFreqHistories(:,1), OnlyFreqHistories(:, 3*(i-1)+2));
title(TitleArray{i}, 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
end

% this is the filtered time history plot
figure(6)
for i=1:5
subplot(3,2,i)
plot(OnlyFreqHistories(:,1), OnlyFreqHistories(:, 3*i), 'b', 'LineWidth', 2);


set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015] , 'XMinorTick', 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);

 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)

 if i>3
 xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 end
 
 if (i==3) || (i==4)
ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 end

title(TitleArray{i}, 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
end
     
     
 
 
 
 
 
 
 
%  subplot(322)
% plot(Cable1002FreqHist(:,1),Cable1002FreqHist(:,3)/10^4,'r','LineWidth', 2)
%   set(gca, ...
%   'Box'         , 'on'     , ...
%   'TickDir'     , 'in'     , ...
%   'TickLength'  , [.015 .015] , ...
%   'XMinorTick'  , 'off'      , ...
%   'YMinorTick'  , 'off'      , ...
%   'XGrid'       , 'on'      , ...
%   'YGrid'       , 'on'      , ...
%   'LineWidth'   , 2         );
% xlim([0 13]); ylim([0 3])
% % xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('T (\times 10^4 KN)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
%  title('Cable 2', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
%  
%  subplot(323)
% plot(Cable1003FreqHist(:,1),Cable1003FreqHist(:,3)/10^4,'r','LineWidth', 2)
%   set(gca, ...
%   'Box'         , 'on'     , ...
%   'TickDir'     , 'in'     , ...
%   'TickLength'  , [.015 .015] , ...
%   'XMinorTick'  , 'off'      , ...
%   'YMinorTick'  , 'off'      , ...
%   'XGrid'       , 'on'      , ...
%   'YGrid'       , 'on'      , ...
%   'LineWidth'   , 2         );
% xlim([0 13]); ylim([0 2])
% % xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('T (\times 10^4 KN)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
%  title('Cable 3', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
%  
%  subplot(324)
% plot(Cable1004FreqHist(:,1),Cable1004FreqHist(:,3)/10^4,'r','LineWidth', 2)
%   set(gca, ...
%   'Box'         , 'on'     , ...
%   'TickDir'     , 'in'     , ...
%   'TickLength'  , [.015 .015] , ...
%   'XMinorTick'  , 'off'      , ...
%   'YMinorTick'  , 'off'      , ...
%   'XGrid'       , 'on'      , ...
%   'YGrid'       , 'on'      , ...
%   'LineWidth'   , 2         );
% xlim([0 13]); ylim([0 1])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('T (\times 10^4 KN)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
%  title('Cable 4', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
%  
%  subplot(325)
% plot(Cable1005FreqHist(:,1),Cable1005FreqHist(:,3)/10^4,'r','LineWidth', 2)
%   set(gca, ...
%   'Box'         , 'on'     , ...
%   'TickDir'     , 'in'     , ...
%   'TickLength'  , [.015 .015] , ...
%   'XMinorTick'  , 'off'      , ...
%   'YMinorTick'  , 'off'      , ...
%   'XGrid'       , 'on'      , ...
%   'YGrid'       , 'on'      , ...
%   'LineWidth'   , 2         );
% xlim([0 13]); ylim([0 1])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('T (\times 10^4 KN)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
%  title('Cable 5', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% 
% 
% %% Real time Frequency History Plot
% % load Cable1FreqHist.mat
% % load Cable2FreqHist.mat
% % load Cable3FreqHist.mat
% % load Cable4FreqHist.mat
% % load Cable5FreqHist.mat
% 
% 
% 
% figure(2)
% subplot(321)
% plot(Cable1001FreqHist(:,1), Cable1001FreqHist(:,2), 'b','LineWidth', 2)
%   set(gca, ...
%   'Box'         , 'on'     , ...
%   'TickDir'     , 'in'     , ...
%   'TickLength'  , [.015 .015] , ...
%   'XMinorTick'  , 'off'      , ...
%   'YMinorTick'  , 'off'      , ...
%   'XGrid'       , 'on'      , ...
%   'YGrid'       , 'on'      , ...
%   'LineWidth'   , 2         );
% xlim([0 13])
% ylim([0 2])
% % xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('f_1 (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% title('Cable 1 ', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% subplot(322)
% plot(Cable1002FreqHist(:,1), Cable1002FreqHist(:,2), 'b','LineWidth', 2)
%   set(gca, ...
%   'Box'         , 'on'     , ...
%   'TickDir'     , 'in'     , ...
%   'TickLength'  , [.015 .015] , ...
%   'XMinorTick'  , 'off'      , ...
%   'YMinorTick'  , 'off'      , ...
%   'XGrid'       , 'on'      , ...
%   'YGrid'       , 'on'      , ...
%   'LineWidth'   , 2         );
% xlim([0 13])
% ylim([0 2])
% % xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('f_1 (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% title('Cable 2 ', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% subplot(323)
% plot(Cable1003FreqHist(:,1), Cable1003FreqHist(:,2), 'b','LineWidth', 2)
%   set(gca, ...
%   'Box'         , 'on'     , ...
%   'TickDir'     , 'in'     , ...
%   'TickLength'  , [.015 .015] , ...
%   'XMinorTick'  , 'off'      , ...
%   'YMinorTick'  , 'off'      , ...
%   'XGrid'       , 'on'      , ...
%   'YGrid'       , 'on'      , ...
%   'LineWidth'   , 2         );
% xlim([0 13])
% ylim([0 2])
% % xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('f_1 (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% title('Cable 3', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% subplot(324)
% plot(Cable1004FreqHist(:,1), Cable1004FreqHist(:,2), 'b','LineWidth', 2)
%   set(gca, ...
%   'Box'         , 'on'     , ...
%   'TickDir'     , 'in'     , ...
%   'TickLength'  , [.015 .015] , ...
%   'XMinorTick'  , 'off'      , ...
%   'YMinorTick'  , 'off'      , ...
%   'XGrid'       , 'on'      , ...
%   'YGrid'       , 'on'      , ...
%   'LineWidth'   , 2         );
% xlim([0 13])
% ylim([0 2])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('f_1 (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% title('Cable 4 ', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% subplot(325)
% plot(Cable1005FreqHist(:,1), Cable1005FreqHist(:,2), 'b','LineWidth', 2)
%   set(gca, ...
%   'Box'         , 'on'     , ...
%   'TickDir'     , 'in'     , ...
%   'TickLength'  , [.015 .015] , ...
%   'XMinorTick'  , 'off'      , ...
%   'YMinorTick'  , 'off'      , ...
%   'XGrid'       , 'on'      , ...
%   'YGrid'       , 'on'      , ...
%   'LineWidth'   , 2         );
% xlim([0 13])
% ylim([0 2])
% xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
%  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% ylabel('f_1 (Hz)','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% title('Cable 5 ', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% 
% %% Real time Dominant Frequency History Plot
% % load Cable1DomFreqHist.mat
% % load Cable2DomFreqHist.mat
% % load Cable3DomFreqHist.mat
% % load Cable4DomFreqHist.mat
% % load Cable5DomFreqHist.mat
% % 
% % 
% % 
% % figure(2)
% % subplot(321)
% % plot(Cable1DomFreqHist(:,1), Cable1DomFreqHist(:,2), 'b','LineWidth', 2)
% %   set(gca, ...
% %   'Box'         , 'on'     , ...
% %   'TickDir'     , 'in'     , ...
% %   'TickLength'  , [.015 .015] , ...
% %   'XMinorTick'  , 'off'      , ...
% %   'YMinorTick'  , 'off'      , ...
% %   'XGrid'       , 'on'      , ...
% %   'YGrid'       , 'on'      , ...
% %   'LineWidth'   , 2         );
% % xlim([0 13])
% % ylim([0 3])
% % % xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% %  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % ylabel(['Dominant', newline, 'Frequency (Hz)'],'fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% % title('Cable 1 ', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% % 
% % subplot(322)
% % plot(Cable2DomFreqHist(:,1), Cable2DomFreqHist(:,2), 'b','LineWidth', 2)
% %   set(gca, ...
% %   'Box'         , 'on'     , ...
% %   'TickDir'     , 'in'     , ...
% %   'TickLength'  , [.015 .015] , ...
% %   'XMinorTick'  , 'off'      , ...
% %   'YMinorTick'  , 'off'      , ...
% %   'XGrid'       , 'on'      , ...
% %   'YGrid'       , 'on'      , ...
% %   'LineWidth'   , 2         );
% % xlim([0 13])
% % ylim([0 2])
% % % xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% %  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % ylabel(['Dominant', newline, 'Frequency (Hz)'],'fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% % title('Cable 2 ', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% % 
% % subplot(323)
% % plot(Cable3DomFreqHist(:,1), Cable3DomFreqHist(:,2), 'b','LineWidth', 2)
% %   set(gca, ...
% %   'Box'         , 'on'     , ...
% %   'TickDir'     , 'in'     , ...
% %   'TickLength'  , [.015 .015] , ...
% %   'XMinorTick'  , 'off'      , ...
% %   'YMinorTick'  , 'off'      , ...
% %   'XGrid'       , 'on'      , ...
% %   'YGrid'       , 'on'      , ...
% %   'LineWidth'   , 2         );
% % xlim([0 13])
% % ylim([0 2])
% % % xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% %  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % ylabel(['Dominant', newline, 'Frequency (Hz)'],'fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% % title('Cable 3', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% % 
% % subplot(324)
% % plot(Cable4DomFreqHist(:,1), Cable4DomFreqHist(:,2), 'b','LineWidth', 2)
% %   set(gca, ...
% %   'Box'         , 'on'     , ...
% %   'TickDir'     , 'in'     , ...
% %   'TickLength'  , [.015 .015] , ...
% %   'XMinorTick'  , 'off'      , ...
% %   'YMinorTick'  , 'off'      , ...
% %   'XGrid'       , 'on'      , ...
% %   'YGrid'       , 'on'      , ...
% %   'LineWidth'   , 2         );
% % xlim([0 13])
% % ylim([0 2])
% % xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% %  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % ylabel(['Dominant', newline, 'Frequency (Hz)'],'fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% % title('Cable 4 ', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
% % 
% % subplot(325)
% % plot(Cable5DomFreqHist(:,1), Cable5DomFreqHist(:,2), 'b','LineWidth', 2)
% %   set(gca, ...
% %   'Box'         , 'on'     , ...
% %   'TickDir'     , 'in'     , ...
% %   'TickLength'  , [.015 .015] , ...
% %   'XMinorTick'  , 'off'      , ...
% %   'YMinorTick'  , 'off'      , ...
% %   'XGrid'       , 'on'      , ...
% %   'YGrid'       , 'on'      , ...
% %   'LineWidth'   , 2         );
% % xlim([0 13])
% % ylim([0 2])
% % xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
% %  set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
% % ylabel(['Dominant', newline, 'Frequency (Hz)'],'fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
% % title('Cable 5 ', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')