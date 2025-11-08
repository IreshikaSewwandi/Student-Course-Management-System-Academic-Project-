<?php
$conn = new mysqli('localhost', 'root', '', 'campus');
$result = $conn->query("SELECT * FROM subjects WHERE teacher_id = 1");
if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        echo "<p>" . $row['subject_name'] . "</p>";
    }
} else {
    echo "No subjects found.";
}
?>
