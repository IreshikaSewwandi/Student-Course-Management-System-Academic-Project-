document.addEventListener("DOMContentLoaded", () => {
    fetchSubjects();
    fetchStudents();

    async function fetchSubjects() {
        const response = await fetch("subjects.php");
        const data = await response.text();
        document.getElementById("subjects").innerHTML = data;
    }

    async function fetchStudents() {
        const response = await fetch("students.php");
        const data = await response.text();
        document.getElementById("studentDetails").innerHTML = data;
    }
});

async function filterStudents() {
    const course = document.getElementById("course").value;
    const response = await fetch(`students.php?course=${course}`);
    const data = await response.text();
    document.getElementById("studentDetails").innerHTML = data;
}
