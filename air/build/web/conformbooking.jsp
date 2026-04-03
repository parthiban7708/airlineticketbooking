<%-- 
    Document   : conformbooking
    Created on : 05-Jan-2026, 11:46:09 am
    Author     : PARTHIBAN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Booking Confirmation</title>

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
    overflow: hidden;
}

/* BACKGROUND IMAGE (IMG TAG) */
.bg-image {
    position: fixed;
    top: 0;
    left: 0;
    width: 100vw;
    height: 100vh;
    object-fit: cover;
    z-index: -5;
}

/* DARK OVERLAY */
.overlay {
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.5);
    z-index: -1;
}

/* CENTER */
.container {
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* GLASS CARD */
.card {
    width: 420px;
    padding: 30px;

    background: rgba(255,255,255,0.25);
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);

    border-radius: 18px;
    box-shadow: 0 20px 45px rgba(0,0,0,0.6);
    color: white;
    text-align: center;
}

/* TITLE */
.card h2 {
    margin-bottom: 20px;
    color: #00ff99;
}

/* DETAILS */
.card p {
    margin: 10px 0;
    font-size: 15px;
}

/* BUTTONS */
.btn {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 26px;
    border-radius: 30px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}

.back-btn {
    background: #1a73e8;
    color: white;
}

.back-btn:hover {
    background: #0f5fd6;
    transform: scale(1.05);
}
</style>
</head>

<body>

<!-- BACKGROUND IMAGE -->
<img src="images/8.jpg" class="bg-image" alt="Flight Background">

<div class="overlay"></div>

<div class="container">

<%
try {
    int flightId = Integer.parseInt(request.getParameter("flight_id"));
    String name = request.getParameter("name");
    String mobile = request.getParameter("mobile");
    int age = Integer.parseInt(request.getParameter("age"));
    String aadhaar = request.getParameter("aadhaar");
    String gender = request.getParameter("gender");
    String email = request.getParameter("email");
    String payment = request.getParameter("payment");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/lap", "root", "java");

    String sql =
      "INSERT INTO passenger_booking " +
      "(flight_id, passenger_name, mobile_number, age, aadhaar_number, gender, email, payment_mode, payment_status) " +
      "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    PreparedStatement ps = conn.prepareStatement(sql);

    ps.setInt(1, flightId);
    ps.setString(2, name);
    ps.setString(3, mobile);
    ps.setInt(4, age);
    ps.setString(5, aadhaar);
    ps.setString(6, gender);
    ps.setString(7, email);
    ps.setString(8, payment);
    ps.setString(9, "SUCCESS");

    ps.executeUpdate();
%>

<div class="card">
    <h2>✅ Booking Successful</h2>

    <p><b>Name:</b> <%= name %></p>
    <p><b>Mobile:</b> <%= mobile %></p>
    <p><b>Gender:</b> <%= gender %></p>
    <p><b>Payment Mode:</b> <%= payment %></p>

    <!-- BACK BUTTON -->
    <a href="index.html;" class="btn back-btn">⬅ Back to Search</a>
</div>

<%
    conn.close();
} catch (Exception e) {
%>

<div class="card">
    <h2 style="color:red;">❌ Booking Failed</h2>
    <p><%= e.getMessage() %></p>
    <a href="index.html" class="btn back-btn">⬅ Back</a>
</div>

<%
}
%>

</div>

</body>
</html>

