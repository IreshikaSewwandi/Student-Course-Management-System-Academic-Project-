
<?php 

include_once "./config/dbconnect.php";

if(isset($_POST['signUp'])){
    $first_name = $_POST['first_name'];
    $last_name = $_POST['last_name'];
    $email = $_POST['email'];
    $password=$_POST['password'];
    $phone_no = $_POST['phone_no'];
    $course = $_POST['course'];
    $gender = $_POST['gender'];
    
    //$password=md5($password);

     $checkEmail="SELECT * From teachers where email='$email'";
     $result=$conn->query($checkEmail);
     if($result->num_rows>0){
        echo "Email Address Already Exists !";
     }
     else{
        $insertQuery="INSERT INTO teachers ( first_name,last_name,email,password, phone_no, course, gender)
                       VALUES ('$first_name','$last_name','$email','$password','$phone_no','$course','$gender')";
            if($conn->query($insertQuery)==TRUE){
                header("location: teacher_regi_formlog.php");
            }
            else{
                echo "Error:".$conn->error;
            }
     }
   

}

if(isset($_POST['signIn'])){
   $email=$_POST['email'];
   $password=$_POST['password'];
   //$password=md5($password) ;
   
   $sql="SELECT * FROM teachers WHERE email='$email' and password='$password'";
   $result=$conn->query($sql);
   if($result->num_rows>0){
    session_start();
    $row=$result->fetch_assoc();
    $_SESSION['email']=$row['email'];
    header("Location: teacher/index.php");
    exit();
   }
   else{
    echo "Not Found, Incorrect Email or Password";
   }

}
?>

