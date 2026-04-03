<%-- 
    Document   : adminbooked
    Created on : 05-Jan-2026, 11:59:28 am
    Author     : PARTHIBAN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin – Booked Tickets</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
        }
        h2 {
            text-align: center;
            margin: 20px;
        }
        table {
            border-collapse: collapse;
            width: 95%;
            margin: auto;
            background: white;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }
        th, td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
            font-size: 14px;
        }
        th {
            background: #1a73e8;
            color: white;
        }
        tr:hover {
            background: #f1f1f1;
        }
        .status {
            color: green;
            font-weight: bold;
        }
    </style>
</head>

<body>

<h2>✈️ Admin – Booked Tickets</h2>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/lap", "root", "java");

    String sql =
        "SELECT p.booking_id, m.flight_name, m.from_city, m.to_city, m.travel_date, " +
        "m.takeoff_time, m.landing_time, p.passenger_name, p.mobile_number, p.age, " +
        "p.gender, p.email, p.payment_mode, p.payment_status, p.booking_time " +
        "FROM passenger_booking p JOIN mobile m ON p.flight_id = m.id " +
        "ORDER BY p.booking_time DESC";

    PreparedStatement ps = conn.prepareStatement(sql);
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
%>

<table>
    <tr>
        <th>Booking ID</th>
        <th>Flight</th>
        <th>From</th>
        <th>To</th>
        <th>Date</th>
        <th>Takeoff</th>
        <th>Landing</th>
        <th>Passenger</th>
        <th>Mobile</th>
        <th>Age</th>
        <th>Gender</th>
        <th>Email</th>
        <th>Payment Mode</th>
        <th>Status</th>
        <th>Booked Time</th>
    </tr>

<%
        do {
%>
    <tr>
        <td><%= rs.getInt("booking_id") %></td>
        <td><%= rs.getString("flight_name") %></td>
        <td><%= rs.getString("from_city") %></td>
        <td><%= rs.getString("to_city") %></td>
        <td><%= rs.getDate("travel_date") %></td>
        <td><%= rs.getString("takeoff_time") %></td>
        <td><%= rs.getString("landing_time") %></td>
        <td><%= rs.getString("passenger_name") %></td>
        <td><%= rs.getString("mobile_number") %></td>
        <td><%= rs.getInt("age") %></td>
        <td><%= rs.getString("gender") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("payment_mode") %></td>
        <td class="status"><%= rs.getString("payment_status") %></td>
        <td><%= rs.getTimestamp("booking_time") %></td>
    </tr>
<%
        } while (rs.next());
%>

</table>

<%
    } else {
        out.println("<h3 style='text-align:center;color:red;'>No Bookings Found</h3>");
    }

    conn.close();
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

</body>
</html>
