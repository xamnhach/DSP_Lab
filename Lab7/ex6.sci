clc; clear;

// Hàm 1: Tính tích chập vòng dùng FFT và IFFT
function y = circonv_fft(x1, x2)
    if length(x1) <> length(x2) then
        error("Hai chuoi phai co cung chieu dai!");
    end
    X1 = fft(x1);
    X2 = fft(x2);
    // Dùng real() để loại bỏ sai số phần ảo cực nhỏ (~10^-16) do làm tròn số thực
    y = real(ifft(X1 .* X2));
endfunction

// Hàm 2: Tính tích chập vòng trực tiếp theo định nghĩa (không dùng DFT)
function y = circonv_direct(x1, x2)
    N = length(x1);
    if N <> length(x2) then
        error("Hai chuoi phai co cung chieu dai!");
    end
    y = zeros(1, N);
    for m = 1:N
        for n = 1:N
            // Quy đổi chỉ số 1-based sang 0-based: ((m-1) - (n-1)) mod N + 1
            idx = pmodulo(m - n, N) + 1;
            y(m) = y(m) + x1(n) * x2(idx);
        end
    end
endfunction

// --- Kiểm chứng bằng dữ liệu (lấy từ Exercise 4) ---
g = [1, 2, 1, -1];
h = [0, 1/3, -1/3, 1/3];

y_fft = circonv_fft(g, h);
y_dir = circonv_direct(g, h);

disp("Ket qua bang FFT:");
disp(clean(y_fft));
disp("Ket qua tinh truc tiep:");
disp(clean(y_dir));
disp("Sai so lon nhat giua 2 phuong phap:");
disp(max(abs(y_fft - y_dir)));
