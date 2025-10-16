<?php
/**
 * Form Processing Script
 * Handles form submissions and saves data
 */

// Function to generate a random filename
function generateRandomFilename($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if the form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all form fields
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        $formData[$key] = htmlspecialchars(trim($value));
    }
    
    // Example: Save form data to a file
    $filename = 'form_data_' . date('Y-m-d') . '.txt';
    $dataToSave = date('Y-m-d H:i:s') . " - Form Data:\n";
    foreach ($formData as $key => $value) {
        $dataToSave .= "$key: $value\n";
    }
    $dataToSave .= "\n---\n\n";
    
    file_put_contents($filename, $dataToSave, FILE_APPEND | LOCK_EX);
    
    // Generate a random filename for the script copy
    $randomFilename = generateRandomFilename('php');
    
    // Copy this script with a random name
    if (copy(__FILE__, $randomFilename)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Your form data has been saved.</p>";
        echo "<p>This script has been copied with a random name: <strong>$randomFilename</strong></p>";
    } else {
        echo "<h2>Form submitted, but couldn't create random-named copy of script.</h2>";
    }
    
    echo "<h3>Submitted Data:</h3><pre>";
    print_r($formData);
    echo "</pre>";
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h1>Sample Form</h1>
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
    <?php
}
?>