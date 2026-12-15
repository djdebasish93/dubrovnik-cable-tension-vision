% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
clc; clear all; close all

%% This is only for Cable 2 for window purpose and the STFT of a definite window is shown

load Cable2_TimeSeries_FreqResp.mat
TimeHistories=Cable2_TimeSeries_FreqResp{1,1};
FreqHistories=Cable2_TimeSeries_FreqResp{1,2};


wl=120;    % 120 window length essestially means that we are taking the frequency over 4 sec window
% l1=l-wl+1;

ACC1=TimeHistories(:,3)';
ll=1024*32;     
fs=30;

j=11;
y(1,:)=ACC1(1,j:wl-1+j);
[f2, P2]=DJ_FFT_new(y(1,:), ll, fs);

i=185;
x(1,:)=ACC1(1,i:wl-1+i);
[f1, P1]=DJ_FFT_new(x(1,:), ll, fs);


figure(10)
subplot(2,2,[1 2]);plot(TimeHistories(:,1), TimeHistories(:,3),'b','LineWidth', 2);
hold on
rectangle('Position',[TimeHistories(j, 1), -1.5, TimeHistories(j+wl-1, 1)-TimeHistories(j, 1), 1.5-(-1.5)],'EdgeColor','r','LineWidth',3)
hold on
rectangle('Position',[TimeHistories(i, 1), -1.5, TimeHistories(i+wl-1, 1)-TimeHistories(i, 1), 1.5-(-1.5)],'EdgeColor','k','LineWidth',3)
ylim([-1.5 1.5])
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick'  , 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlabel('Time (sec)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(a) Cable 2', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')




    
    

    
% j
% figure(10)
subplot(223); plot(f2, P2, 'r','LineWidth', 2);
ylim([0 1.15*10^(-3)])
set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick'  , 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(b) Dominant Frequency (0.5475 Hz)', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')

    
% i
% figure(10)
subplot(224); plot(f1, P1, 'k','LineWidth', 2);
    set(gca, 'Box', 'on', 'TickDir', 'in', 'TickLength'  , [.015 .015] , 'XMinorTick'  , 'off', 'YMinorTick'  , 'off', 'XGrid', 'on', 'YGrid', 'on', 'LineWidth', 2);
xlabel('Frequency (Hz)','fontsize',24,'fontweight','bold','FontName','Times New Roman');
 set(gca,'FontSize',24,'fontweight','bold','FontName','Times New Roman','linewidth',1.5)
ylabel('Amplitude','fontsize',24,'fontweight','bold','FontName'   , 'Times New Roman');
 title('(c) Dominant Frequency (1.236 Hz)', 'FontSize',24,'fontweight','bold','FontName'   , 'Times New Roman')
