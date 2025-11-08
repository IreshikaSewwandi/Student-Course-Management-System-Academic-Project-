<div id="ordersBtn" >
  <h2>Student Details</h2>
  <table class="table table-striped">
    <thead>
      <tr>
        <th>Student ID</th>
        <th>Student</th>
        <th>Email</th>
        <th>Phone Number</th>
        <th>Course</th>
        <th>gender</th>
        <th class="text-center" colspan="2">Action</th>
        
     </tr>
    </thead>
     <?php
      include_once "../config/dbconnect.php";
      $sql="SELECT * from student";
      $result=$conn-> query($sql);
      
      if ($result-> num_rows > 0){
        while ($row=$result-> fetch_assoc()) {
    ?>
       <tr>
          <td><?=$row["student_id"]?></td>
          <td><?=$row["name"]?></td>
          <td><?=$row["email"]?></td>
          <td><?=$row["phone_no"]?></td>
          <td><?=$row["course"]?></td>
          <td><?=$row["gender"]?></td>
          <td><button class="btn btn-primary" style="height:40px" onclick="itemEditForm('<?=$row['student_id']?>')">Edit</button></td>
          <td><button class="btn btn-danger" style="height:40px" onclick="itemDelete('<?=$row['student_id']?>')">Delete</button></td>

        </tr>
    <?php
            
        }
      }
    ?>
     
  </table>
   
</div>
<!-- Modal -->
<div class="modal fade" id="viewModal" role="dialog">
    <div class="modal-dialog modal-lg">
      <!-- Modal content-->
      <div class="modal-content">
        <div class="modal-header">
          
          <h4 class="modal-title">Order Details</h4>
          <button type="button" class="close" data-dismiss="modal">&times;</button>
        </div>
        <div class="order-view-modal modal-body">
        
        </div>
      </div><!--/ Modal content-->
    </div><!-- /Modal dialog-->
  </div>
<script>
     //for view order modal  
    $(document).ready(function(){
      $('.openPopup').on('click',function(){
        var dataURL = $(this).attr('data-href');
    
        $('.order-view-modal').load(dataURL,function(){
          $('#viewModal').modal({show:true});
        });
      });
    });
 </script>