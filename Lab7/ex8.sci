clc; clear;
x = rand(1, 126);
g = rand(1, 126);

// METHOD 1
y1 = conv(x, g);

// METHOD 2 (N = 246 < 251 -> Sai do aliasing)
y2 = real(ifft(fft([x zeros(1, 120)]) .* fft([g zeros(1, 120)])));

// METHOD 3 (N = 251 -> Dung)
y3 = real(ifft(fft([x zeros(1, 125)]) .* fft([g zeros(1, 125)])));

// METHOD 4 (N = 256 -> Dung, 5 mau cuoi bang 0)
y4 = real(ifft(fft([x zeros(1, 130)]) .* fft([g zeros(1, 130)])));

disp("Chieu dai y1, y2, y3, y4:");
disp([length(y1), length(y2), length(y3), length(y4)]);

disp("Sai so Method 2 (5 mau dau bi aliasing):");
disp(max(abs(y1(1:5) - y2(1:5))));

disp("Sai so Method 3 so voi conv():");
disp(max(abs(y1 - y3)));

disp("Sai so Method 4 (251 mau dau) so voi conv():");
disp(max(abs(y1 - y4(1:251))));
