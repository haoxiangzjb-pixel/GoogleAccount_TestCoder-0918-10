function avg = calculateMean(inputArray)
    if isempty(inputArray)
        avg = NaN;
    else
        avg = sum(inputArray(:)) / numel(inputArray);
    end
end
