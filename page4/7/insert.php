<?php

require_once "dbconnection.php";
require_once "functions.php";

requestMethod("POST");

$data = json_decode(file_get_contents("php://input") , true);

if(!$data){
    $data = $_POST;
}

$name = $data['name'] ?? '';
$email = $data['email'] ?? '';
$salary =  $data['salary'] ?? '';
$hire_date = $data['hire_date'] ?? null;




if(empty($name)){
    apiResponse(400, "name is required");
}
if(empty($email)){
    apiResponse(400, "email is required");
}
if(empty($salary)){
    apiResponse(400, "salary is required");
}
if(empty($hire_date)){
    apiResponse(400, "hire_date is required");
}

$stmt = mysqli_prepare($conn, "SELECT email FROM employees WHERE email = ?");
mysqli_stmt_bind_param($stmt, "s", $email);
mysqli_stmt_execute($stmt);
mysqli_stmt_store_result($stmt);

if(mysqli_stmt_num_rows($stmt) > 0){
    apiResponse(400, "employee email is repeated, please enter another email");
}
else{
    $stmt = mysqli_prepare($conn, "INSERT INTO employees (name, email, salary, hire_date) VALUES (?, ?, ?, ?)");
    mysqli_stmt_bind_param($stmt, "ssds", $name, $email, $salary, $hire_date);
    $result = mysqli_stmt_execute($stmt);

    if($result){
        $id = mysqli_insert_id($conn);

        $query = "SELECT * FROM employees WHERE employee_id = $id";
        $result = mysqli_query($conn, $query);

        $employee = mysqli_fetch_assoc($result);

        apiResponse(201, "employee created successfully", $employee);
    }
    else{
        apiResponse(500, "failed to create employee");
    }
}
?>