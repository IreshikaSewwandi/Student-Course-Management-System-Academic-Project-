<?php
$conn = new mysqli('localhost', 'root', '', 'campus');
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_FILES['file'])) {
    $fileName = $_FILES['file']['name'];
    $fileTmp = $_FILES['file']['tmp_name'];
    $fileType = $_FILES['file']['type'];
    $uploadDir = 'uploads/';
    $filePath = $uploadDir . basename($fileName);

    if (!file_exists($uploadDir)) {
        mkdir($uploadDir, 0777, true);
    }

    if (move_uploaded_file($fileTmp, $filePath)) {
        $sql = "INSERT INTO uploads (teacher_id, file_name, file_type, file_path, uploaded_at) 
                VALUES (1, '$fileName', '$fileType', '$filePath', NOW())";
        if ($conn->query($sql)) {
            echo "File uploaded successfully.";
        } else {
            echo "Error: " . $conn->error;
        }
    } else {
        echo "Failed to upload file.";
    }
}
?>
