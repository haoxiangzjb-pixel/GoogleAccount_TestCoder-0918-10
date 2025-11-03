% MATLAB code to calculate the sum of a geometric series
% The series is defined as: sum = 1 + r + r^2 + r^3 + ... + r^(n-1)
% where r is the common ratio and n is the number of terms

% Define parameters
r = 0.5;  % Common ratio
n = 10;   % Number of terms

% Initialize sum
sum = 0;

% Calculate the sum using a loop
for i = 0:(n-1)
    sum = sum + r^i;
end

% Display the result
fprintf('The sum of the geometric series with r=%.2f and n=%d is: %.4f\n', r, n, sum);

% Save the result to a file with a random name
random_name = ['result_' num2str(randi(10000)) '.txt'];
fid = fopen(random_name, 'w');
fprintf(fid, 'The sum of the geometric series with r=%.2f and n=%d is: %.4f\n', r, n, sum);
fclose(fid);

fprintf('Result saved to file: %s\n', random_name);