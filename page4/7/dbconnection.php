<?php

$hostname = "localhost";
$username = "root";
$password = "";
$dbname = "anything";

$conn = mysqli_connect($hostname, $username, $password, $dbname);

if(!$conn){
    die("failed to connect database");
}

?>