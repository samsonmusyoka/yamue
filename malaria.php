<?php
$conn = new mysqli("localhost", "root", "", "MalariaResearch");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$message = "";

if(isset($_POST['submit'])){

    $first = trim($_POST['first_name']);
    $second = trim($_POST['second_name']);
    $phone = trim($_POST['phone']);
    $gender = $_POST['gender'];
    $age = $_POST['age'];
    $password = $_POST['password'];
    $confirm = $_POST['confirm_password'];

    // Phone validation (074xxxxxxx OR +2547xxxxxxxx)
    if(!preg_match("/^(07[0-9]{8}|\+2547[0-9]{8})$/", $phone)){
        $message = "Invalid phone number format!";
    }
    elseif($password !== $confirm){
        $message = "Passwords do not match!";
    }
    else{

        $hashed_password = password_hash($password, PASSWORD_DEFAULT);

        $stmt = $conn->prepare("INSERT INTO members 
            (first_name, second_name, phone, gender, age, password) 
            VALUES (?, ?, ?, ?, ?, ?)");

        $stmt->bind_param("ssssis", 
            $first, $second, $phone, $gender, $age, $hashed_password);

        if($stmt->execute()){
            $message = "Registration Successful!";
        } else {
            $message = "Error occurred!";
        }

        $stmt->close();
    }
}
?>

<!DOCTYPE html>
<html>
<head>
<title>Causes Of Malaria Registration Form</title>
<style>
body{
    font-family: Arial;
    background-color: #f2f2f2;
}
.container{
    width: 400px;
    margin: 50px auto;
    padding: 20px;
    background: white;
    border-radius: 8px;
}
input[type=text],
input[type=number],
input[type=password]{
    width:100%;
    padding:8px;
    margin:5px 0 10px 0;
}
button{
    padding:8px 15px;
}
.message{
    color:red;
    font-weight:bold;
}
</style>
</head>

<body>

<div class="container">

<h2>Causes Of Malaria Registration Form</h2>

<div class="message"><?php echo $message; ?></div>

<form method="POST">

First Name:
<input type="text" name="first_name" required>

Second Name:
<input type="text" name="second_name" required>

Phone Number:
<input type="text" name="phone" 
pattern="^(07[0-9]{8}|\+2547[0-9]{8})$"
placeholder="e.g 0741234567 or +254712345678"
required>

Gender:<br>
<input type="radio" name="gender" value="Male" required> Male
<input type="radio" name="gender" value="Female"> Female
<br><br>

Age:
<input type="number" name="age" min="1" required>

Password:
<input type="password" name="password" required>

Confirm Password:
<input type="password" name="confirm_password" required>

<br><br>
<button type="submit" name="submit">Submit</button>
<button type="reset">Reset</button>

</form>

</div>

</body>
</html>
