<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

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
    
    // Output success message
    echo "<h2>Form submitted successfully!</h2>";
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
