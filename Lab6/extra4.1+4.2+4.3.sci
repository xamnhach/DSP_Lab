clc; clear; close;

// --- BAI 4.1(c): Mat do pho cong suat S_xx(F) (chon A=1, tau=1 => F0=1) ---
k = -5:5;
A = 1; tau = 1;
F_k = k / tau;
S_xx = (4 * A^2) ./ (%pi^2 * (1 - 4*k.^2).^2);

scf(10); clf();
plot2d3(F_k, S_xx, style=2);
plot(F_k, S_xx, 'bo');
xtitle("Ex 4.1(c): Power Spectral Density S_xx(F) (A=1, tau=1)", "Frequency F (Hz)", "S_xx(F)");
xgrid();

// --- BAI 4.2: Pho bien do & pha tin hieu mu (chon A=1, a=1) ---
F = linspace(-3, 3, 1000);
// 4.2(a): x(t) = A*exp(-a*t)*u(t)
Xa_a = A ./ (1 + %i * 2 * %pi * F);
// 4.2(b): x(t) = A*exp(-a*|t|)
Xa_b = (2 * A) ./ (1 + (2 * %pi * F).^2);

scf(11); clf();
subplot(2,2,1); plot(F, abs(Xa_a), 'b', 'LineWidth', 2);
xtitle("Ex 4.2(a): Magnitude |Xa(F)|", "F (Hz)", "|Xa(F)|"); xgrid();

subplot(2,2,3); plot(F, atan(imag(Xa_a), real(Xa_a)), 'r', 'LineWidth', 2);
xtitle("Ex 4.2(a): Phase <Xa(F)", "F (Hz)", "Phase (rad)"); xgrid();

subplot(2,2,2); plot(F, abs(Xa_b), 'b', 'LineWidth', 2);
xtitle("Ex 4.2(b): Magnitude |Xa(F)|", "F (Hz)", "|Xa(F)|"); xgrid();

subplot(2,2,4); plot(F, zeros(F), 'r', 'LineWidth', 2);
xtitle("Ex 4.2(b): Phase <Xa(F)", "F (Hz)", "Phase (rad)"); xgrid();

// --- BAI 4.3(a): Xung tam giac (chon tau=1) ---
F3 = linspace(-4, 4, 1000);
// Tranh chia 0 tai F3 = 0
Xa_3 = ones(F3);
idx = find(abs(F3) > 1d-10);
Xa_3(idx) = tau * (sin(%pi * F3(idx) * tau) ./ (%pi * F3(idx) * tau)).^2;
pha_3 = zeros(F3);
pha_3(find(abs(Xa_3) < 1d-8)) = %nan; // Pha khong xac dinh tai diem 0

scf(12); clf();
subplot(2,1,1); plot(F3, abs(Xa_3), 'b', 'LineWidth', 2);
xtitle("Ex 4.3(a): Magnitude |Xa(F)| (tau=1)", "Frequency F (Hz)", "|Xa(F)|"); xgrid();

subplot(2,1,2); plot(F3, pha_3, 'r', 'LineWidth', 2);
xtitle("Ex 4.3(a): Phase <Xa(F)", "Frequency F (Hz)", "Phase (rad)"); xgrid();
