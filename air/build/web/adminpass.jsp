<%-- 
    Document   : adminpass
    Created on : 05-Jan-2026, 6:30:58 pm
    Author     : PARTHIBAN
--%>
<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login Status</title>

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
    background: linear-gradient(135deg, #141e30, #243b55);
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
    box-shadow: 0 20px 40px rgba(0,0,0,0.4);
    text-align: center;
}

/* SUCCESS */
.success {
    color: green;
    font-size: 20px;
    margin-bottom: 15px;
}

/* ERROR */
.error {
    color: red;
    font-size: 18px;
    margin-bottom: 15px;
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
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost/adminpass", "root", "java");

    String query =
        "SELECT * FROM admine WHERE admine_name=? AND admine_pass=?";

    PreparedStatement ps = conn.prepareStatement(query);
    ps.setString(1, username);
    ps.setString(2, password);

    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        conn.close();
        response.sendRedirect("adminhome.jsp");
    } else {
        conn.close();
%>

    <div class="error">❌ Invalid Admin Credentials</div>
    <p>Please check your username and password.</p>

    <a href="adminfront.jsp" class="btn">⬅ Back to Login</a>

<%
    }
} catch (Exception e) {
%>

    <div class="error">❌ Error</div>
    <p><%= e.getMessage() %></p>
    <a href="adminfront.jsp" class="btn">⬅ Back</a>

<%
}
%>

</div>

</body>
</html>
