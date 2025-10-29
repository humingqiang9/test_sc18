/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} arr - The input array of numbers
 * @param {string} [directory="/workspace"] - The directory to save the file in
 * @returns {string} - The name of the file where even numbers were saved
 */
function filterAndSaveEvenNumbers(arr, directory = "/workspace") {
    // Filter even numbers from the array
    const evenNumbers = arr.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomName = Math.random().toString(36).substring(2, 15) + 
                      Math.random().toString(36).substring(2, 15);
    const fileName = `${directory}/${randomName}.json`;
    
    // Convert the array to JSON string
    const jsonString = JSON.stringify(evenNumbers);
    
    // Write to file using Node.js fs module
    const fs = require('fs');
    fs.writeFileSync(fileName, jsonString);
    
    console.log(`Even numbers [${evenNumbers}] saved to file: ${fileName}`);
    return fileName;
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
// const savedFileName = filterAndSaveEvenNumbers(numbers);
// console.log("File saved as:", savedFileName);

module.exports = { filterAndSaveEvenNumbers };