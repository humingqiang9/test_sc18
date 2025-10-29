const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// Test the function with a sample array
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log("Original array:", numbers);

const savedFileName = filterAndSaveEvenNumbers(numbers);
console.log("Function executed. Check the file:", savedFileName);

// Test with another array
const moreNumbers = [17, 22, 33, 44, 55, 66, 77, 88];
console.log("\nSecond test array:", moreNumbers);
const secondFileName = filterAndSaveEvenNumbers(moreNumbers);
console.log("Second function execution. Check the file:", secondFileName);