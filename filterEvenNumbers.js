// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const charactersLength = characters.length;
    for (let i = 0; i < 10; i++) {
        result += characters.charAt(Math.floor(Math.random() * charactersLength));
    }
    return result + extension;
}

// Function to save filtered even numbers to a randomly named file
function saveEvenNumbersToFile(inputArray, outputDir = '/workspace') {
    const evenNumbers = filterEvenNumbers(inputArray);
    
    // Generate a random filename
    const randomFilename = generateRandomFilename('.json');
    const filePath = `${outputDir}/${randomFilename}`;
    
    // Convert to JSON string and save to file
    const fs = require('fs');
    const dataToSave = {
        originalArray: inputArray,
        evenNumbers: evenNumbers,
        timestamp: new Date().toISOString()
    };
    
    fs.writeFileSync(filePath, JSON.stringify(dataToSave, null, 2));
    
    console.log(`Filtered even numbers saved to: ${filePath}`);
    console.log(`Even numbers: [${evenNumbers.join(', ')}]`);
    
    return filePath;
}

// Example usage:
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
const savedFilePath = saveEvenNumbersToFile(testArray);

module.exports = { filterEvenNumbers, saveEvenNumbersToFile, generateRandomFilename };