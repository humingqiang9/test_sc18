// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// Function to save filtered even numbers to a randomly named file
function filterAndSaveEvenNumbers(inputArray, fileExtension = '.json') {
    const evenNumbers = filterEvenNumbers(inputArray);
    const randomFilename = generateRandomFilename(fileExtension);
    
    // Using Node.js filesystem module to write the file
    const fs = require('fs');
    
    // Convert the array to a string format for saving
    let content;
    if (fileExtension === '.json') {
        content = JSON.stringify(evenNumbers, null, 2);
    } else {
        content = evenNumbers.join(', ');
    }
    
    fs.writeFileSync(randomFilename, content);
    
    console.log(`Filtered even numbers [${evenNumbers}] saved to ${randomFilename}`);
    
    return {
        filename: randomFilename,
        evenNumbers: evenNumbers
    };
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
// filterAndSaveEvenNumbers(numbers);

module.exports = {
    filterEvenNumbers,
    filterAndSaveEvenNumbers,
    generateRandomFilename
};