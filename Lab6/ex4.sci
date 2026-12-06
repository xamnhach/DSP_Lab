clc; clear; close;
w = linspace(-%pi, %pi, 1000);
H = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-%i*2*w));

scf(3);
subplot(2,1,1);
plot(w, abs(H), 'b', 'LineWidth', 2);
title('Exercise 4: Amplitude Spectrum |H(w)|');
xlabel('w (rad/sample)'); ylabel('|H(w)|'); xgrid();

subplot(2,1,2);
plot(w, atan(imag(H), real(H)), 'r', 'LineWidth', 2);
title('Exercise 4: Phase Spectrum <H(w)');
xlabel('w (rad/sample)'); ylabel('Phase (rad)'); xgrid();
