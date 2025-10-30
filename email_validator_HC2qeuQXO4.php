<?php
/**
 * Function to validate an email address
 * 
 * @param string $email The email address to validate
 * @return bool True if the email is valid, false otherwise
 */
function validateEmail($email) {
    // Using PHP's built-in filter_var function with FILTER_VALIDATE_EMAIL
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Alternative implementation with regex
function validateEmailRegex($email) {
    $pattern = '/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/';
    return preg_match($pattern, $email) === 1;
}

// Example usage:
// echo validateEmail('test@example.com') ? 'Valid' : 'Invalid';
// echo validateEmailRegex('test@example.com') ? 'Valid' : 'Invalid';
?>