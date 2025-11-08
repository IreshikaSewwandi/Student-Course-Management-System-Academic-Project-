<?php
session_start();
include("connect.php");

?>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <link href='https://fontawesome.com/icons' rel='stylesheet'>
    <title>SLCT Campus</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link rel="stylesheet" href="viewcourse.css">
    <link rel="icon" type="image/x-icon" href="image/bgnone.png">
    <script src="https://kit.fontawesome.com/cf6a7efb30.js" crossorigin="anonymous"></script>
</head>
<body>



<!----------------------------------------------------------------------------------------------------------------->
<div class="container"> 
    <div class="header">
        <a href="index.html" ><img src="image/bgnone.png" alt="logo" class="logo"></a>


         <input type="checkbox" id="check">
         <label for="check" class="icons">
             <i class='bx bx-menu' id="menu-icon"></i>
             <i class='bx bx-x' id="close-icon"></i>
         </label>
         <nav class="navbar">

             <a href="index.html" ><i class='bx bx-home' id="navicon"> Home</i></a>
             <a href="aboutus.html"><i class='bx bxs-user' id="navicon"> About Us</i></a>
             <a href="feedback.html" ><i class='bx bx-message-rounded-dots' id="navicon"> Feedback</i></a>
             <a href="studentcourse.php" ><i class='bx bxs-book-alt' id="navicon"> Course</i></a>
         </nav>

         <div class="icon">
            <form action="">
                <input type="search" placeholder="Search here ...">
                <i class="fa fa-search"></i>
            </form>
        </div>

     </div>
<!----------------------------------------------------------------------------------------------------------------->

    <!--User name show-->
    <div class="usernames">
      <p>
       Hi ! <?php 
       if(isset($_SESSION['email'])){
        $email=$_SESSION['email'];
        $query=mysqli_query($conn, "SELECT userstea.* FROM userstea WHERE userstea.email='$email'");
        while($row=mysqli_fetch_array($query)){
            echo $row['firstName'].' '.$row['lastName'];
        }
       }
       ?>
       <i class='bx bxs-user-circle'></i>
      </p>
      <a href="logout.php"><i class='bx bx-log-out-circle'></i>Logout</a>
    </div>
<!----------------------------------------------------------------------------------------------------------------->

<section class="partner-section">    
    <div class="our-partners text-center">

        <div class="partner-logos">
            <figure>
                <div class="pic">
                    <a href="search.html"><img src="image/1.png" alt="Admin"></a>
                </div>
                
            </figure>
            <figure>
                <div class="pic1">
                    <a href="teacher_regi_formlog.php"><img src="image/2.png" alt="Student"></a>
                </div>
                <div class="info">
                    <h3 class="name"><a href="teacher_regi_formlog.php">Register LMS</a></h3>
                </div>
            </figure>
            
        </div>   
    </div>
</section>
          
<!----------------------------------------------------------------------------------------------------------------->
<div class="footerContainer">
    <div class="social-icon">
      <a target="_blank" href="https://www.facebook.com/login.php"><i class='bx bxl-facebook-circle'></i></a>
      <a target="_blank" href="https://www.instagram.com/?hl=en"><i class='bx bxl-instagram-alt'></i></a>
      <a target="_blank" href="https://www.bing.com/search?q=twitter&qs=ds&form=QBRE"><i class='bx bxl-twitter'></i></a>
      <a target="_blank" href="https://www.reddit.com/?rdt=33477"><i class='bx bxl-reddit'></i></a>
      <a target="_blank" href="https://www.tiktok.com/explore"><i class='bx bxl-tiktok'></i></a>
    </div>
    <div class="footerNav">
    <div class="footerTitle">
          <a href="index.html">Home</a>
          <a href="aboutus.html">About Us</a>
          <a href="aboutus.html">Contact Us</a>
          <a href="feedback.html">Feedback</a>
          <a href="studentcourse.php">Course</a>
        </div>
    </div>
    <div class="footerBottom">
        <p>Copyright &copy;2024 Designed by <span class="designer">Madhusha Wimalasooriya</span></p>
    </div>
</div>

<!----------------------------------------------------------------------------------------------------------------->


    
</body>
</html>