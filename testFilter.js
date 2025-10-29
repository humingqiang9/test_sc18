// Test file to demonstrate the even number filtering and saving functionality

const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20];

console.log('Original array:', numbers);

const result = filterAndSaveEvenNumbers(numbers);

console.log('Random filename generated:', result.filename);
console.log('Even numbers filtered:', result.evenNumbers);