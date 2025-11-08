
<div >
  <h2>Teacher Details</h2>
  <table class="table ">
    <thead>
      <tr>
        <th class="text-center" colspan="2">Teacher</th>
        <th class="text-center">Email</th>
        <th class="text-center">Course</th>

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
          <td><?=$row["first_name"]?></td>
          <td><?=$row["last_name"]?></td>
          <td><?=$row["email"]?></td>
          <td><?=$row["course"]?></td>

        </tr>
    <?php
            
        }
      }
    ?>
  </table>

  <section>
    <form id="uploadForm" method="POST" enctype="multipart/form-data" action="upload.php">
      <label for="file">Upload File/Image:</label>
      <input type="file" id="file" name="file" required>
      <button type="submit">Upload</button>
   </form>
  </section>

  
</div>
   