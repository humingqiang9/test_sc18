<?php
// PHP Script to Handle Form Processing
// This script processes form data and saves it

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST["name"]) ? sanitizeInput($_POST["name"]) : "";
    $email = isset($_POST["email"]) ? sanitizeInput($_POST["email"]) : "";
    $message = isset($_POST["message"]) ? sanitizeInput($_POST["message"]) : "";
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Create a string with form data
        $form_data = "Name: " . $name . "\n";
        $form_data .= "Email: " . $email . "\n";
        $form_data .= "Message: " . $message . "\n";
        $form_data .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $form_data .= "------------------------\n";
        
        // Save to a file
        $filename = "form_submissions.txt";
        file_put_contents($filename, $form_data, FILE_APPEND | LOCK_EX);
        
        // Success message
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you, <strong>" . $name . "</strong>, for your submission.</p>";
        echo "<p>We'll contact you at <strong>" . $email . "</strong> soon.</p>";
        echo '<a href="' . $_SERVER['PHP_SELF'] . '">Submit another form</a>';
    } else {
        // Display errors
        echo "<h2>Errors occurred:</h2><ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo '<a href="' . $_SERVER['PHP_SELF'] . '">Go back to form</a>';
    }
} else {
    // Display the form
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo $_SERVER['PHP_SELF']; ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5"></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>