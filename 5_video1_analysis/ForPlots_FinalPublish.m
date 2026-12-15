% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
% this is the correct figure to plot (Obtained from the video 1 only)

clc;clear all;%close all


%% Time Domain Plot
load TimeDom1.mat
load TimeDom2.mat
load TimeDom3.mat
load TimeDom4.mat
load TimeDom5.mat
load TimeDom6.mat
load TimeDom7.mat

TimeDom=[TimeDom1, TimeDom2(:,2), TimeDom3(:,2), TimeDom4(:,2), TimeDom5(:,2), TimeDom6(:,2), TimeDom7(:,2)];


%% Frequency Domain Plot

load FreqDom1.mat
load FreqDom2.mat
load FreqDom3.mat
load FreqDom4.mat
load FreqDom5.mat
load FreqDom6.mat
load FreqDom7.mat

FreqDom=[FreqDom1, FreqDom2(:,2), FreqDom3(:,2), FreqDom4(:,2), FreqDom5(:,2), FreqDom6(:,2), FreqDom7(:,2)];


TimeTitleArray={'(a) Cable 1', '(b) Cable 2', '(c) Cable 3', '(d) Cable 4', '(e) Cable 5', '(f) Cable 6', '(g) Cable 7'};


figure%(1)
for i=1:7
subplot(4,2,i)
plot(TimeDom(:,1),TimeDom(:,i+1),'b','LineWidth', 2)
  set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015], 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
  
  if i>5
xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
  end
  
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
 
 if i==3 || i==4
ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 end

 title(TimeTitleArray{i}, 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
end



%%

FreqTitleArray={'(a) Cable 1 (f_1=0.6226 Hz)', '(b) Cable 2 (f_1=0.6592 Hz)', '(c) Cable 3 (f_1=0.6592 Hz)', '(d) Cable 4 (f_1=0.6006 Hz)',...
    '(e) Cable 5 (f_1=0.6372 Hz)', '(f) Cable 6 (f_1=0.7251 Hz)', '(g) Cable 7 (f_1=0.7251 Hz)'};


figure(2)
for i=1:7
subplot(4,2,i)
plot(FreqDom(:,1),FreqDom(:,i+1),'b','LineWidth', 2)
  set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength', [.015 .015], 'XMinorTick'  , 'off', 'YMinorTick', 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
  
  if i>5
xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
  end
  
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
 
 if i==3 || i==4
ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 end

 title(FreqTitleArray{i}, 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
end

