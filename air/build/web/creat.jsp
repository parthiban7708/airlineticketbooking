<%-- 
    Document   : creat
    Created on : 04-Jan-2026, 9:06:56 pm
    Author     : PARTHIBAN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Create Account</title>

<style>
body {
    font-family: Arial;
    background:#f4f6f8;
}
.box {
    width: 400px;
    margin: 100px auto;
    background: white;
    padding: 20px;
    border-radius: 10px;
}
input, button {
    width: 100%;
    padding: 10px;
    margin-top: 10px;
}
button {
    background:#1a73e8;
    color:white;
    border:none;
}
.link {
    text-align: center;
    margin-top: 10px;
}
a {
    text-decoration: none;
    color: #1a73e8;
}
</style>
</head>

<body>

<div class="box">
<h2>Create Account</h2>

<form action="createpass.jsp" method="post">
    <input type="text" name="username" placeholder="Username" required>
    <input type="password" name="password" placeholder="Password" required>
    <button>Create Account</button>
</form>

<div class="link">
    <a href="index.html">Back to Login</a>
</div>

</div>

</body>
</html>
