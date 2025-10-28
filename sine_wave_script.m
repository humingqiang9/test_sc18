% MATLAB script to plot a sine wave
clear all;
close all;

% Define x values
x = linspace(0, 4*pi, 1000);

% Calculate sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;