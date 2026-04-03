<%-- 
    Document   : deleteadmin
    Created on : 05-Jan-2026, 12:11:09 pm
    Author     : PARTHIBAN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>All Flights - Admin</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
        }

        table {
            border-collapse: collapse;
            width: 95%;
            margin: 40px auto;
            background: white;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: #1a73e8;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        h2 {
            text-align: center;
            margin-top: 30px;
            color: #333;
        }

        .delete-btn {
            background: #dc3545;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 4px;
            cursor: pointer;
        }

        .delete-btn:hover {
            background: #c82333;
        }
    </style>
</head>

<body>

<h2>✈️ All Flights (Admin View)</h2>

<%
/* ---------- DELETE LOGIC ---------- */
String deleteId = request.getParameter("deleteId");
if (deleteId != null) {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection dconn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/lap", "root", "java");

        PreparedStatement dps =
            dconn.prepareStatement("DELETE FROM mobile WHERE id=?");
        dps.setInt(1, Integer.parseInt(deleteId));
        dps.executeUpdate();

        dconn.close();
        out.println("<p style='text-align:center;color:green;'>Flight Deleted Successfully</p>");
    } catch (Exception e) {
        out.println("<p style='text-align:center;color:red;'>Delete Error: " + e.getMessage() + "</p>");
    }
}
%>

<%
/* ---------- SHOW ALL FLIGHTS ---------- */
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/lap", "root", "java");

    String query = "SELECT * FROM mobile ORDER BY travel_date";
    PreparedStatement ps = conn.prepareStatement(query);
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
%>

<table>
    <tr>
        <th>ID</th>
        <th>Flight Name</th>
        <th>From</th>
        <th>To</th>
        <th>Date</th>
        <th>Takeoff</th>
        <th>Landing</th>
        <th>Price</th>
        <th>Action</th>
    </tr>

<%
        do {
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("flight_name") %></td>
    <td><%= rs.getString("from_city") %></td>
    <td><%= rs.getString("to_city") %></td>
    <td><%= rs.getDate("travel_date") %></td>
    <td><%= rs.getString("takeoff_time") %></td>
    <td><%= rs.getString("landing_time") %></td>
    <td>₹ <%= rs.getInt("price") %></td>

    <!-- DELETE BUTTON -->
    <td>
        <form method="post"
              onsubmit="return confirm('Are you sure you want to delete this flight?');">
            <input type="hidden" name="deleteId" value="<%= rs.getInt("id") %>">
            <button class="delete-btn">Delete</button>
        </form>
    </td>
</tr>
<%
        } while (rs.next());
%>

</table>

<%
    } else {
        out.println("<h3 style='text-align:center;color:red;'>No Flights Found</h3>");
    }

    conn.close();
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

</body>
</html>


