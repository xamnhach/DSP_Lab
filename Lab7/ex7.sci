clc; clear;

// Hàm tính tích chập tuyến tính dùng FFT + Zero-padding
function y = linconv_fft(x, h)
    L = length(x);
    M = length(h);
    N = L + M - 1; // Chiều dài tối thiểu để tránh aliasing miền thời gian
    
    // Chèn số 0 (Zero-padding) cho đủ chiều dài N
    x_pad = [x, zeros(1, N - L)];
    h_pad = [h, zeros(1, N - M)];
    
    // Nhân trong miền tần số và biến đổi ngược
    y = real(ifft(fft(x_pad) .* fft(h_pad)));
endfunction

// --- Kiểm chứng so với hàm conv() của Scilab ---
x = [1, 2, 2, 1];   // L = 4
h = [1, 2, 3];      // M = 3

y_my_fft = linconv_fft(x, h);
y_scilab = conv(x, h);

disp("Ket qua linconv_fft:");
disp(clean(y_my_fft));
disp("Ket qua conv() chuan cua Scilab:");
disp(y_scilab);
disp("Sai so lon nhat:");
disp(max(abs(y_my_fft - y_scilab)));
