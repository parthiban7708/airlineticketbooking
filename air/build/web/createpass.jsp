<%-- 
    Document   : createpass
    Created on : 05-Jan-2026, 6:35:59 pm
    Author     : PARTHIBAN
--%>
<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

<style>
/* RESET */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* PAGE */
body {
    font-family: Arial, sans-serif;
    height: 100vh;
    background: linear-gradient(135deg, #1a73e8, #0f5fd6);
    display: flex;
    justify-content: center;
    align-items: center;
}

/* CARD */
.card {
    width: 380px;
    background: white;
    padding: 30px;
    border-radius: 14px;
    box-shadow: 0 15px 35px rgba(0,0,0,0.3);
    text-align: center;
}

/* SUCCESS */
.card h3 {
    color: green;
    margin-bottom: 15px;
}

/* ERROR */
.error {
    color: red;
}

/* BUTTON */
.btn {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 26px;
    background: #1a73e8;
    color: white;
    text-decoration: none;
    border-radius: 30px;
    font-weight: bold;
    transition: 0.3s;
}

.btn:hover {
    background: #0f5fd6;
    transform: scale(1.05);
}
</style>
</head>

<body>

<div class="card">

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/userpass", "root", "java");

    String username = request.getParameter("username");
    String userpass = request.getParameter("password");

    PreparedStatement ps =
        conn.prepareStatement("INSERT INTO users VALUES (?, ?)");

    ps.setString(1, username);
    ps.setString(2, userpass);

    ps.executeUpdate();
%>

    <h3>✅ User Registered Successfully</h3>
    <p>Your account has been created.</p>

    <a href="index.html" class="btn">⬅ Back to Login</a>

<%
    conn.close();
} catch (Exception e) {
%>

    <h3 class="error">❌ Error</h3>
    <p><%= e.getMessage() %></p>

    <a href="index.html" class="btn">⬅ Back</a>

<%
}
%>

</div>

</body>
</html>
