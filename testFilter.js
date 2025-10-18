const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// Test the function with a sample array
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('Original array:', numbers);

const fileName = filterEvenNumbersAndSave(numbers);
console.log(`Function returned filename: ${fileName}`);

// Test with another array to show different random filenames
const moreNumbers = [17, 18, 19, 20, 21, 22, 23, 24];
console.log('\nSecond test array:', moreNumbers);

const fileName2 = filterEvenNumbersAndSave(moreNumbers);
console.log(`Function returned filename: ${fileName2}`);