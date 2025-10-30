% MATLAB script to calculate the sum of a series
% The series calculated here is the sum of 1/n^2 from n=1 to N
% This approximates pi^2/6 as N approaches infinity

N = 1000; % Define the number of terms
total_sum = 0; % Initialize the sum

% Loop to calculate the sum of the series
for n = 1:N
    total_sum = total_sum + 1/(n^2);
end

% Display the result
fprintf('Sum of the series up to %d terms: %.10f\n', N, total_sum);

% Save the result to a file with a random name
random_filename = ['result_' num2str(randi(10000)) '.txt'];
fid = fopen(random_filename, 'w');
fprintf(fid, 'Sum of the series up to %d terms: %.10f\n', N, total_sum);
fclose(fid);
fprintf('Result saved to %s\n', random_filename);