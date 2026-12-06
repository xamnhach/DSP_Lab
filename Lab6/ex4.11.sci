clc; clear;
n = -6:4;
realY = [1.5 1 -0.5 0 1 0 -0.5 1 1.5 0 0];
imagY = [0 0 1.5 1 -0.5 0 0 0 0.5 -1 -1.5];
scf(5); clf();
subplot(2,1,1); plot2d3(n, realY);
xtitle("Exercise 4.11: Real part of y[n]", "n", "Re{y[n]}"); xgrid();
subplot(2,1,2); plot2d3(n, imagY);
xtitle("Exercise 4.11: Imaginary part of y[n]", "n", "Im{y[n]}"); xgrid();
