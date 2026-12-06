clc; clear;
w = linspace(-%pi, %pi, 1000);

// --- BAI 4.9(a): x[n] = u[n] - u[n-6] ---
X9a = 1 + exp(-%i*w) + exp(-%i*2*w) + exp(-%i*3*w) + exp(-%i*4*w) + exp(-%i*5*w);
pha9a = atan(imag(X9a), real(X9a));
pha9a(find(abs(X9a) < 1d-10)) = %nan;

// --- BAI 4.9(f): x[n] = 2 - 0.5*n voi |n| <= 4 ---
n9f = -4:4;
x9f = 2 - 0.5 * n9f;
X9f = zeros(w);
for idx = 1:length(n9f)
    X9f = X9f + x9f(idx) * exp(-%i * w * n9f(idx));
end
pha9f = atan(imag(X9f), real(X9f));

// --- BAI 4.9(g): x[n] = {-2, -1, 0, 1, 2} ---
X9g = -%i * (2*sin(w) + 4*sin(2*w));
pha9g = atan(imag(X9g), real(X9g));
pha9g(find(abs(X9g) < 1d-10)) = %nan;

// Ve 4.9(a) va 4.9(f) chung 1 cua so (2x2)
scf(15); clf();
subplot(2,2,1); plot(w, abs(X9a), 'b', 'LineWidth', 2);
xtitle("Ex 4.9(a): Magnitude |X(w)|", "w (rad/sample)", "|X(w)|"); xgrid();

subplot(2,2,3); plot(w, pha9a, 'r', 'LineWidth', 2);
xtitle("Ex 4.9(a): Phase <X(w)", "w (rad/sample)", "Phase (rad)"); xgrid();

subplot(2,2,2); plot(w, abs(X9f), 'b', 'LineWidth', 2);
xtitle("Ex 4.9(f): Magnitude |X(w)|", "w (rad/sample)", "|X(w)|"); xgrid();

subplot(2,2,4); plot(w, pha9f, 'r', 'LineWidth', 2);
xtitle("Ex 4.9(f): Phase <X(w)", "w (rad/sample)", "Phase (rad)"); xgrid();

// Ve 4.9(g) rieng 1 cua so
scf(16); clf();
subplot(2,1,1); plot(w, abs(X9g), 'b', 'LineWidth', 2);
xtitle("Ex 4.9(g): Magnitude |X(w)|", "w (rad/sample)", "|X(w)|"); xgrid();

subplot(2,1,2); plot(w, pha9g, 'r', 'LineWidth', 2);
xtitle("Ex 4.9(g): Phase <X(w)", "w (rad/sample)", "Phase (rad)"); xgrid();
