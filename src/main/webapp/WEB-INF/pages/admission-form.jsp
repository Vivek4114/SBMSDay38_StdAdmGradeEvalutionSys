<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Form</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #4facfe, #00f2fe);
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background: white;
        padding: 30px;
        border-radius: 10px;
        width: 350px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }

    label {
        font-weight: bold;
        display: block;
        margin-top: 10px;
        color: #555;
    }

    input {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border-radius: 5px;
        border: 1px solid #ccc;
        outline: none;
        transition: 0.3s;
    }

    input:focus {
        border-color: #4facfe;
        box-shadow: 0 0 5px #4facfe;
    }

    .btn {
        width: 100%;
        margin-top: 20px;
        padding: 10px;
        border: none;
        background: #4facfe;
        color: white;
        font-size: 16px;
        border-radius: 5px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        background: #007bff;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Student Details</h2>

    <form action="info" method="POST">

        <label>Name</label>
        <input type="text" name="name"  placeholder="Enter Student Name" required>

        <label>Roll No</label>
        <input type="number" name="rollNo"  placeholder="Enter Roll Number" required>

        <label>Marks 1</label>
        <input type="number" name="marks1" min="1" max="100" placeholder="Enter Marks 1" required>

        <label>Marks 2</label>
        <input type="number" name="marks2" min="1" max="100" placeholder="Enter Marks 2" required>

        <label>Marks 3</label>
        <input type="number" name="marks3" min="1" max="100" placeholder="Enter Marks 3" required>

        <input type="submit" value="Submit" class="btn">

    </form>
</div>

</body>
</html>