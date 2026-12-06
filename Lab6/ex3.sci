clc; clear; close;

w = linspace(-%pi, %pi, 1000);

// 3.1: x1(n) = (0.1)^n * u(n) => X1(w) = 1 / (1 - 0.1 * exp(-%i * w))
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag1 = abs(X1);
pha1 = atan(imag(X1), real(X1)); // hoặc phasemag(X1) * %pi / 180

scf(1);
subplot(2,1,1);
plot(w, mag1, 'b', 'LineWidth', 2);
title('Exercise 3.1: Amplitude Spectrum |X1(w)|');
xlabel('Frequency w (rad/sample)'); ylabel('|X1(w)|'); xgrid();

subplot(2,1,2);
plot(w, pha1, 'r', 'LineWidth', 2);
title('Exercise 3.1: Phase Spectrum <X1(w)');
xlabel('Frequency w (rad/sample)'); ylabel('Phase (rad)'); xgrid();

// 3.2: x2(n) = d(n) + d(n-1) + d(n-2) + d(n-3)
// X2(w) = 1 + exp(-jw) + exp(-j2w) + exp(-j3w)
X2 = 1 + exp(-%i*w) + exp(-%i*2*w) + exp(-%i*3*w);
mag2 = abs(X2);
pha2 = atan(imag(X2), real(X2));

scf(2);
subplot(2,1,1);
plot(w, mag2, 'b', 'LineWidth', 2);
title('Exercise 3.2: Amplitude Spectrum |X2(w)|');
xlabel('Frequency w (rad/sample)'); ylabel('|X2(w)|'); xgrid();

subplot(2,1,2);
plot(w, pha2, 'r', 'LineWidth', 2);
title('Exercise 3.2: Phase Spectrum <X2(w)');
xlabel('Frequency w (rad/sample)'); ylabel('Phase (rad)'); xgrid();
