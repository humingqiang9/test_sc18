function result = mean_func(input_array)
    % This function calculates the mean of an input array
    % Input: input_array - a vector or matrix
    % Output: result - the mean value
    
    if isempty(input_array)
        result = NaN; % Return NaN for empty arrays
    else
        result = sum(input_array(:)) / numel(input_array);
    end
end