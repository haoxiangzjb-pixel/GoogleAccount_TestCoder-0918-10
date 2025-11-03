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
        const next = sequence[i - 1] + sequence[i - 2];
        sequence.push(next);
    }
    
    return sequence;
}

function printFibonacci(n) {
    const fib = fibonacciSequence(n);
    console.log(`Fibonacci sequence up to ${n} terms:`, fib.join(', '));
    return fib;
}

// Example usage:
// printFibonacci(10); // Outputs: Fibonacci sequence up to 10 terms: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34