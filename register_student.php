

<?php

include_once "./config/dbconnect.php";  // This file contains your connection code

session_start(); // Start the session to retrieve user_id if logged in


if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect and sanitize inputs
    
    $name = $_POST['name'];
    $email = $_POST['email'];
    $phone_no = $_POST['phone_no'];
    $course = $_POST['course'];
    $gender = $_POST['gender'];

    $insertQuery="INSERT INTO student ( name, email, phone_no, course, gender)
                       VALUES ('$name','$email','$phone_no','$course','$gender')";
            if($conn->query($insertQuery)==TRUE){
                header("location: studentcourse.php");
            }
            else{
                echo "Error:".$conn->error;
            }

    
}
?>
