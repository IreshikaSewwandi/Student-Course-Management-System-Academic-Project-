
<div >
  <h2>Teacher Details</h2>
  <table class="table ">
    <thead>
      <tr>
        <th class="text-center">Teacher ID</th>
        <th class="text-center">Teacher</th>
        <th class="text-center">Email</th>
        <th class="text-center">Phone Number</th>
        <th class="text-center">Course</th>
        <th class="text-center">gender</th>
        <th class="text-center" colspan="2">Action</th>
      </tr>
    </thead>
    <?php
      include_once "../config/dbconnect.php";
      $sql="SELECT * from teachers";
      $result=$conn-> query($sql);
      
      if ($result-> num_rows > 0){
        while ($row=$result-> fetch_assoc()) {
    ?>
       <tr>
          <td><?=$row["id"]?></td>
          <td><?=$row["first_name"]?></td>
          <td><?=$row["email"]?></td>
          <td><?=$row["phone_no"]?></td>
          <td><?=$row["course"]?></td>
          <td><?=$row["gender"]?></td>
          <td><button class="btn btn-primary" style="height:40px" onclick="itemEditForm('<?=$row['id']?>')">Edit</button></td>
          <td><button class="btn btn-danger" style="height:40px" onclick="itemDelete('<?=$row['id']?>')">Delete</button></td>

        </tr>
    <?php
            
        }
      }
    ?>
  </table>

  <!-- Trigger the modal with a button -->
  <button type="button" class="btn btn-secondary" style="height:40px" data-toggle="modal" data-target="#myModal">
    Add Teacher
  </button>


  
</div>
   