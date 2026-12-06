clc; clear;

// --- BAI 4.4(a): Tin hieu x[n] va pho bien do, pha (N=6) ---
n4 = -3:8; // Ve 2 chu ky de thay tinh tuan hoan
x4_period = [0 1 2 3 2 1];
x4 = [3 2 1, x4_period, 0 1 2];

k4 = 0:5;
ck4 = [3/2, -2/3, 0, -1/6, 0, -2/3];
mag4 = abs(ck4);
pha4 = [0, %pi, %nan, %pi, %nan, %pi]; // Tai k=2,4 bien do = 0 nen pha khong xac dinh

scf(13); clf();
subplot(3,1,1); plot2d3(n4, x4, style=2); plot(n4, x4, 'bo');
xtitle("Ex 4.4(a): Periodic Signal x[n] (N=6)", "n", "x[n]"); xgrid();

subplot(3,1,2); plot2d3(k4, mag4, style=2); plot(k4, mag4, 'bo');
xtitle("Ex 4.4(a): Magnitude Spectrum |c_k|", "k", "|c_k|"); xgrid();

subplot(3,1,3); plot2d3(k4, pha4, style=5); plot(k4, pha4, 'ro');
xtitle("Ex 4.4(a): Phase Spectrum <c_k (Undefined at k=2,4)", "k", "Phase (rad)"); xgrid();

// --- BAI 4.5(a): Mat do pho cong suat |c_k|^2 (N=8, ve k = -4..4) ---
k5 = -4:4;
PSD5 = [0, 1/16, 1/4, 1, 4, 1, 1/4, 1/16, 0];

scf(14); clf();
plot2d3(k5, PSD5, style=2);
plot(k5, PSD5, 'bo');
xtitle("Ex 4.5(a): Power Density Spectrum |c_k|^2", "Harmonic index k (w = k*pi/4)", "|c_k|^2");
xgrid();
