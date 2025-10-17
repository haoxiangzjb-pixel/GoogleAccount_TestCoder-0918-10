<?php
/**
 * Form Processing Script
 * Handles form submission and processes the data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted via POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Process form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Basic validation
    $errors = array();
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Here you would typically save to database, send email, etc.
        // For this example, we'll just save to a file
        
        $formData = "Name: " . $name . "\n";
        $formData .= "Email: " . $email . "\n";
        $formData .= "Message: " . $message . "\n";
        $formData .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
        $formData .= "------------------------\n";
        
        // Save form data to a file
        $logFile = 'form_submissions.txt';
        file_put_contents($logFile, $formData, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <h1>Form Submitted Successfully!</h1>
            <p class='success'>Thank you, <strong>" . $name . "</strong>, for your message. We'll get back to you soon.</p>
            <p><a href='".$_SERVER['PHP_SELF']."'>Submit another form</a></p>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html>
        <head>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .error { color: red; }
            </style>
        </head>
        <body>
            <h1>Form Errors</h1>
            <ul>";
        foreach ($errors as $error) {
            echo "<li class='error'>" . $error . "</li>";
        }
        echo "</ul>";
        echo "<p><a href='".$_SERVER['PHP_SELF']."'>Go back to form</a></p>
        </body>
        </html>";
    }
} else {
    // Display the form
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 50px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 300px; padding: 8px; }
            textarea { height: 100px; }
            .submit-btn { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; cursor: pointer; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method='post' action='" . htmlspecialchars($_SERVER["PHP_SELF"]) . "'>
            <div class='form-group'>
                <label for='name'>Name:</label>
                <input type='text' id='name' name='name' required>
            </div>
            <div class='form-group'>
                <label for='email'>Email:</label>
                <input type='email' id='email' name='email' required>
            </div>
            <div class='form-group'>
                <label for='message'>Message:</label>
                <textarea id='message' name='message' required></textarea>
            </div>
            <div class='form-group'>
                <input type='submit' value='Submit' class='submit-btn'>
            </div>
        </form>
    </body>
    </html>";
}
?>