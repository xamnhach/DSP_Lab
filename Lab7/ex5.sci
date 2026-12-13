clc; clear;

N = 20;
n = 0:N-1;
x = sin(2 * %pi * 2 * n / N);

// Tính DFT để kiểm chứng câu 5(b)
X = fft(x);
k = 0:N-1;

scf(0); clf();

// --- Đồ thị câu 5(a): Tín hiệu x(n) ---
subplot(2, 1, 1);
plot2d3(n, x, style=2);       // Vẽ các đường gióng đứng (stem) màu xanh
plot(n, x, 'bo');             // Đánh dấu tròn tại từng mẫu
xgrid();
xlabel("n");
ylabel("x(n)");
title("Exercise 5(a): Tin hieu x(n) = sin(2*pi*2*n / 20), 0 <= n <= 19");

// --- Đồ thị kiểm chứng câu 5(b): Phần ảo Im{X(k)} ---
subplot(2, 1, 2);
plot2d3(k, clean(imag(X)), style=5);
plot(k, clean(imag(X)), 'ro');
xgrid();
xlabel("k");
ylabel("Im{X(k)}");
title("Exercise 5(b): Phan ao cua DFT X(k)");
