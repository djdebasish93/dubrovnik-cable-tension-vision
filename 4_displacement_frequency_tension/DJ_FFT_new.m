% -------------------------------------------------------------------------
% Part of the code for: D. Jana, S. Nagarajaiah (2021).
% "Computer vision-based real-time cable tension estimation in Dubrovnik cable-stayed bridge using moving handheld video camera"
% Structural Control and Health Monitoring. https://doi.org/10.1002/stc.2713
% If you use this code, please cite the paper above. (MIT License)
% -------------------------------------------------------------------------
function [f,P1] = DJ_FFT_new(disp_BP, ll, fs)

% dt=1/fs;
% nF=numel(disp_BP);
nF=ll;

% tspan = 0:dt:dt*(nF-1);
% delta_reshape = reshape(delta_BP,w*h,nF);
Y = fft(disp_BP, ll);

P2 = abs(Y/nF);
P1 = P2(1:nF/2+1);
P1(2:end-1) = 2*P1(2:end-1);

f = fs*(0:(nF/2))/nF;

% figure()
% subplot(211)
% plot(tspan,disp_BP);hold on
% 
% subplot(212)
% plot(f,P1);
end

