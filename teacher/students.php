<?php
$conn = new mysqli('localhost', 'root', '', 'campus');
$course = isset($_GET['course']) ? $_GET['course'] : '';
$sql = "SELECT * FROM student";
if ($course) {
    $sql .= " WHERE course LIKE '%$course%'";
}
$result = $conn->query($sql);
if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        echo "<p>" . $row['name'] . "   ---    " . $row['course'] . "   ---    " . $row['email'] . "</p>";
    }
} else {
    echo "No students found.";
}
?>
