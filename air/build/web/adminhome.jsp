<%-- 
    Document   : adminhome
    Created on : 04-Jan-2026, 9:13:54 pm
    Author     : PARTHIBAN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>
<style>
body{margin:0;font-family:Arial;background:#f4f6f8}
header{background:#1a73e8;color:white;padding:18px;text-align:center;font-size:22px}
.container{display:flex}
.sidebar{width:230px;background:white;height:100vh;padding:20px;box-shadow:2px 0 10px rgba(0,0,0,.1)}
.sidebar button{width:100%;padding:12px;margin-bottom:12px;border:none;border-radius:6px;background:#1a73e8;color:white;cursor:pointer}
.sidebar button:hover{background:#1558b0}
.content{flex:1;padding:30px}
.card{background:white;padding:25px;border-radius:10px;box-shadow:0 4px 12px rgba(0,0,0,.15)}
</style>
</head>
<body>

<header>Admin Dashboard – Airline System</header>

<div class="container">
<div class="sidebar">
<button onclick="location.href='addadmin.jsp'">➕ Add Flight</button>
<button onclick="location.href='showadmin.jsp'">➕ show Flight</button>
<button onclick="location.href='searchadmin.jsp'">➕ search Flight</button>

<button onclick="location.href='updateadmin.jsp'">✏ update Flights</button>
<button onclick="location.href='deleteadmin.jsp'">🔍 delete Flight</button>
<button onclick="location.href='adminbooked.jsp'">🎫 Booked Tickets</button>
<button onclick="location.href='index.html'">🚪 Logout</button>
</div>

<div class="content">
<div class="card">
<h3>Welcome Admin 👋</h3>
<p>Use menu to manage flights and bookings.</p>
</div>
</div>
</div>
</body>
</html>
