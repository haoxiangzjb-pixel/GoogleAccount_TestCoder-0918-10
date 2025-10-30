% MATLAB script to plot a sine wave

% Define x values from 0 to 4π
x = 0:0.01:4*pi;

% Calculate sine values
y = sin(x);

% Create the plot
figure;
plot(x, y);

title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;

% Display the plot
% To run this script in MATLAB, simply type the filename without the .m extension
