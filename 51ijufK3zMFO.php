<?php
/**
 * PHP script to handle form processing
 * This script processes form data, validates it, and saves it to a file
 */

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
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
    
    // Process all form fields
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars(trim($value));
    }
    
    // Generate a random filename
    $randomFilename = generateRandomFilename('txt');
    
    // Prepare data to save
    $output = "Form Submission Data:\n";
    $output .= "Date: " . date('Y-m-d H:i:s') . "\n";
    $output .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $output .= "$field: $value\n";
    }
    
    $output .= "------------------------\n\n";
    
    // Save to the randomly named file
    if (file_put_contents($randomFilename, $output)) {
        echo "Form processed successfully! Data saved to: $randomFilename\n";
    } else {
        echo "Error: Could not save form data to file.\n";
    }
} else {
    // Display a simple form for testing
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Test Form</title>
    </head>
    <body>
        <h2>Test Form</h2>
        <form method='post' action='".$_SERVER['PHP_SELF']."'>
            <p>
                <label for='name'>Name:</label><br>
                <input type='text' id='name' name='name' required>
            </p>
            <p>
                <label for='email'>Email:</label><br>
                <input type='email' id='email' name='email' required>
            </p>
            <p>
                <label for='message'>Message:</label><br>
                <textarea id='message' name='message'></textarea>
            </p>
            <p>
                <input type='submit' value='Submit'>
            </p>
        </form>
    </body>
    </html>";
}
?>