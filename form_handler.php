<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Function to generate a random filename
function generateRandomFileName($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
    }
    
    // Example: Save form data to a file
    $timestamp = date('Y-m-d H:i:s');
    $logData = "Form submission at {$timestamp}:\n";
    foreach ($formData as $key => $value) {
        $logData .= "{$key}: {$value}\n";
    }
    $logData .= "\n";
    
    // Save to a log file
    file_put_contents('form_submissions.log', $logData, FILE_APPEND | LOCK_EX);
    
    // Generate a random filename for this script
    $randomFileName = generateRandomFileName('php');
    $scriptContent = file_get_contents(__FILE__); // Get current script content
    
    // Save this script with a random name
    file_put_contents($randomFileName, $scriptContent);
    
    // Output success message
    echo "<h2>Form submitted successfully!</h2>";
    echo "<p>Form data saved to log file.</p>";
    echo "<p>This script has been copied with a random name: <strong>{$randomFileName}</strong></p>";
    echo "<h3>Submitted Data:</h3>";
    echo "<pre>" . print_r($formData, true) . "</pre>";
} else {
    // Display a simple form for testing
    echo '
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    ';
}
?>