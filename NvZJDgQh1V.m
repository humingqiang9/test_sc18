% MATLAB script to plot a sine wave
clear all;
close all;

% Define the x-axis values
x = linspace(0, 4*pi, 1000);

% Calculate the sine wave values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;

% Add some styling
xlim([0, 4*pi]);
ylim([-1.2, 1.2]);

% Display the plot
disp('Sine wave plot created successfully!');
