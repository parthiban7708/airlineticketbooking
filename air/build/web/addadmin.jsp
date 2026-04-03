<%-- 
    Document   : addadmin
    Created on : 05-Jan-2026, 12:03:58 pm
    Author     : PARTHIBAN
--%>
<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Flight</title>

<style>
* {
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f4f6f8;
    margin: 0;
}

/* CARD */
.box {
    width: 420px;
    margin: 40px auto;
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

/* INPUTS */
input, button {
    width: 100%;
    padding: 10px;
    margin-top: 10px;
}

/* BUTTON */
button {
    background: #1a73e8;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-size: 15px;
}

button:hover {
    background: #0f5fd6;
}

/* MESSAGE */
.msg {
    text-align: center;
    margin-top: 15px;
    font-weight: bold;
}
.success { color: green; }
.error { color: red; }
</style>
</head>

<body>

<div class="box">
<h2>Add Flight</h2>

<form method="post">
    <input type="text" name="fname" placeholder="Flight Name" required>
    <input type="text" name="fromCity" placeholder="From City" required>
    <input type="text" name="toCity" placeholder="To City" required>
    <input type="date" name="date" required>
    <input type="time" name="takeoff" required>
    <input type="time" name="landing" required>
    <input type="number" name="price" placeholder="Price" required>

    <button type="submit">Add Flight</button>
</form>

<%
/* HANDLE FORM SUBMISSION SAFELY */
if ("POST".equalsIgnoreCase(request.getMethod())) {
    try {
        String fname = request.getParameter("fname");
        String fromCity = request.getParameter("fromCity");
        String toCity = request.getParameter("toCity");
        String date = request.getParameter("date");
        String takeoff = request.getParameter("takeoff");
        String landing = request.getParameter("landing");
        int price = Integer.parseInt(request.getParameter("price"));

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/lap", "root", "java");

        String sql =
            "INSERT INTO mobile " +
            "(flight_name, from_city, to_city, travel_date, takeoff_time, landing_time, price) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?)";

        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, fname);
        ps.setString(2, fromCity);
        ps.setString(3, toCity);
        ps.setDate(4, java.sql.Date.valueOf(date));
        ps.setString(5, takeoff);
        ps.setString(6, landing);
        ps.setInt(7, price);

        ps.executeUpdate();
        conn.close();
%>

    <div class="msg success">✅ Flight Added Successfully</div>

<%
    } catch (Exception e) {
%>

    <div class="msg error">❌ Error: <%= e.getMessage() %></div>

<%
    }
}
%>

</div>

</body>
</html>
