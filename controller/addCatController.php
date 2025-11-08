<?php
    include_once "../config/dbconnect.php";
    
    if(isset($_POST['upload']))
    {
       
        $catname = $_POST['c_name'];
       
         $insert = mysqli_query($conn,"INSERT INTO faculty
         (category_name) 
         VALUES ('$catname')");
 
         if(!$insert)
         {
             echo mysqli_error($conn);
             header("Location: ../dashboard.php?faculty=error");
         }
         else
         {
             echo "Records added successfully.";
             header("Location: ../dashboard.php?faculty=success");
         }
     
    }
        
?>