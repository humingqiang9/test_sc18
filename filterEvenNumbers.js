// Function to filter even numbers from an array and save to a randomly named file
const fs = require('fs');
const path = require('path');

function filterEvenNumbersAndSave(inputArray) {
  // Filter even numbers from the input array
  const evenNumbers = inputArray.filter(num => num % 2 === 0);
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = path.join(__dirname, randomFileName);
  
  // Save the even numbers to the file
  try {
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
    console.log(`Even numbers saved to file: ${filePath}`);
    return {
      filePath: filePath,
      evenNumbers: evenNumbers
    };
  } catch (error) {
    console.error('Error saving even numbers to file:', error);
    throw error;
  }
}

// Example usage
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterEvenNumbersAndSave(sampleArray);

module.exports = { filterEvenNumbersAndSave };