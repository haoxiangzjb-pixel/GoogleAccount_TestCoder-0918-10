/**
 * Function to generate Fibonacci sequence up to n terms
 * @param {number} n - Number of terms in the Fibonacci sequence
 * @returns {Array} - Array containing the Fibonacci sequence
 */
function fibonacciSequence(n) {
    if (n <= 0) {
        return [];
    } else if (n === 1) {
        return [0];
    } else if (n === 2) {
        return [0, 1];
    }
    
    const sequence = [0, 1];
    
    for (let i = 2; i < n; i++) {
        sequence[i] = sequence[i - 1] + sequence[i - 2];
    }
    
    return sequence;
}

/**
 * Function to print Fibonacci sequence up to n terms
 * @param {number} n - Number of terms in the Fibonacci sequence
 */
function printFibonacci(n) {
    const sequence = fibonacciSequence(n);
    console.log(`Fibonacci sequence up to ${n} terms:`, sequence.join(', '));
    return sequence;
}

// Example usage:
// printFibonacci(10);

// Export functions for use in other modules
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        fibonacciSequence,
        printFibonacci
    };
}