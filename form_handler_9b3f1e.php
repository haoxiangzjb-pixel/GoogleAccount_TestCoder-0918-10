<?php
/**
 * Form Processing Script
 * Handles form submission, validates data, sanitizes input, and processes the form
 */

// Function to generate a random string
function generateRandomString($length = 10) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString;
}

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Define variables and initialize with empty values
    $name = $email = $message = "";
    $name_err = $email_err = $message_err = "";
    
    // Process name field
    if (empty(trim($_POST["name"]))) {
        $name_err = "Please enter your name.";
    } else {
        $name = sanitizeInput($_POST["name"]);
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $name_err = "Only letters and white space allowed";
        }
    }
    
    // Process email field
    if (empty(trim($_POST["email"]))) {
        $email_err = "Please enter your email.";
    } else {
        $email = sanitizeInput($_POST["email"]);
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $email_err = "Invalid email format";
        }
    }
    
    // Process message field
    if (empty(trim($_POST["message"]))) {
        $message_err = "Please enter a message.";
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // Check if there are no errors
    if (empty($name_err) && empty($email_err) && empty($message_err)) {
        // Prepare data to save
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $data .= "------------------------\n";
        
        // Generate a random filename
        $random_filename = "form_data_" . generateRandomString(8) . ".txt";
        $file_path = $random_filename;
        
        // Save the form data to a file
        if (file_put_contents($file_path, $data, FILE_APPEND | LOCK_EX)) {
            $success_message = "Form submitted successfully! Data saved to " . $random_filename;
        } else {
            $error_message = "There was an error saving your data.";
        }
    }
}

// Display the form
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Form Processing Example</title>
    <style>
        .error { color: red; }
        .success { color: green; }
        body { font-family: Arial, sans-serif; margin: 40px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input[type="text"], input[type="email"], textarea { width: 300px; padding: 8px; }
        textarea { height: 100px; }
        .submit-btn { padding: 10px 20px; background: #007cba; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <h2>Contact Form</h2>
    
    <?php if (isset($success_message)): ?>
        <p class="success"><?php echo $success_message; ?></p>
    <?php endif; ?>
    
    <?php if (isset($error_message)): ?>
        <p class="error"><?php echo $error_message; ?></p>
    <?php endif; ?>
    
    <form action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>" method="post">
        <div class="form-group">
            <label for="name">Name <span class="error">*</span></label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? $name : ''; ?>">
            <span class="error"><?php echo $name_err; ?></span>
        </div>
        
        <div class="form-group">
            <label for="email">Email <span class="error">*</span></label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? $email : ''; ?>">
            <span class="error"><?php echo $email_err; ?></span>
        </div>
        
        <div class="form-group">
            <label for="message">Message <span class="error">*</span></label>
            <textarea id="message" name="message"><?php echo isset($_POST['message']) ? $message : ''; ?></textarea>
            <span class="error"><?php echo $message_err; ?></span>
        </div>
        
        <input type="submit" class="submit-btn" value="Submit">
    </form>
    
    <p><span class="error">*</span> = Required field</p>
</body>
</html>