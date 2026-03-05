<?php
$conn = new mysqli("localhost", "root", "", "PatientData");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

if(isset($_POST['submit'])){
    $first = $_POST['first_name'];
    $last = $_POST['last_name'];
    $idno = $_POST['id_number'];
    $gender = $_POST['gender'];
    $diagnosis = $_POST['diagnosis'];
    $drug = $_POST['drug'];

    $stmt = $conn->prepare("INSERT INTO patients 
    (first_name,last_name,id_number,gender,diagnosis,drug) 
    VALUES (?,?,?,?,?,?)");

    $stmt->bind_param("ssssss",
        $first,$last,$idno,$gender,$diagnosis,$drug);

    $stmt->execute();
    $stmt->close();
}
?>

<!DOCTYPE html>
<html>
<head>
<title>Afya Bora Hospital</title>

<style>

body{
    margin:0;
    font-family:Arial;
    background-color:#f0f2f5;
}

/* HEADER */
header{
    background-color:#002244;
    color:white;
    padding:20px;
}

.header-container{
    display:flex;
    align-items:center;
    justify-content:center;
}

header img{
    width:80px;
    margin-right:15px;
}

/* NAVIGATION */
nav{
    background:#004080;
}

nav ul{
    list-style:none;
    margin:0;
    padding:0;
    display:flex;
    justify-content:center;
}

nav ul li{
    position:relative;
    padding:15px 25px;
    color:white;
    cursor:pointer;
}

nav ul li:hover{
    background:#0066cc;
}

nav ul li ol{
    display:none;
    position:absolute;
    background:white;
    color:black;
    padding:10px;
    top:50px;
}

nav ul li:hover ol{
    display:block;
}

nav ul li ol li{
    padding:5px 0;
}

nav a{
    text-decoration:none;
    color:black;
}

/* MAIN */
main{
    padding:30px;
    background:white;
}

/* TABLE */
table{
    width:100%;
    border-collapse:collapse;
}

table, th, td{
    border:1px solid black;
    padding:8px;
}

/* FOOTER */
footer{
    background:#002244;
    color:white;
    text-align:center;
    padding:15px;
}

</style>
</head>

<body>

<header>
<div class="header-container">
    <img src="logo.png" alt="Hospital Logo">
    <h1>Afya Bora Hospital</h1>
</div>
</header>

<nav>
<ul>
<li>Home
    <ol>
        <li><a href="#">Welcome</a></li>
        <li><a href="#">About Us</a></li>
    </ol>
</li>

<li>Departments
    <ol>
        <li><a href="#">Cardiology</a></li>
        <li><a href="#">Radiology</a></li>
    </ol>
</li>

<li>Services
    <ol>
        <li><a href="#">Laboratory</a></li>
        <li><a href="#">Pharmacy</a></li>
    </ol>
</li>

<li>Careers
    <ol>
        <li><a href="#">Doctors</a></li>
        <li><a href="#">Nurses</a></li>
    </ol>
</li>
</ul>
</nav>

<main>

<h2>Introduction</h2>
<p>
Afya Bora Hospital was founded in 2022 to address the growing need for accessible,
high-quality healthcare services in the rapidly expanding region.
Our history is rooted in commitment to community well-being
and a vision for a healthier future.
</p>

<h2>Patient Registration</h2>

<form method="POST">
<table>
<tr>
<td>First Name</td>
<td><input type="text" name="first_name" required></td>
</tr>

<tr>
<td>Last Name</td>
<td><input type="text" name="last_name" required></td>
</tr>

<tr>
<td>ID Number</td>
<td><input type="text" name="id_number" required></td>
</tr>

<tr>
<td>Gender</td>
<td>
<input type="radio" name="gender" value="Male" required> Male
<input type="radio" name="gender" value="Female"> Female
</td>
</tr>

<tr>
<td>Diagnosis</td>
<td><input type="text" name="diagnosis" required></td>
</tr>

<tr>
<td>Drug</td>
<td><input type="text" name="drug" required></td>
</tr>

<tr>
<td colspan="2">
<input type="submit" name="submit" value="Submit">
<input type="reset" value="Reset">
</td>
</tr>
</table>
</form>

</main>

<footer>
<p>
Phone: 0712345678 |
Email: info@afyabora.com |
Postal Address: P.O Box 123-00100
</p>

<marquee>samson wishes you a Quick recovery</marquee>
</footer>

</body>
</html>
