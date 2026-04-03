<%-- 
    Document   : booking
    Created on : 05-Jan-2026, 11:45:25 am
    Author     : PARTHIBAN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Passenger Booking</title>

<style>
/* RESET */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* PAGE LAYOUT */
body {
    font-family: Arial, sans-serif;
    height: 100vh;
    overflow: hidden;
}

/* BACKGROUND IMAGE USING IMG TAG */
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
    background: rgba(0,0,0,0.45);
    z-index: -1;
}

/* CENTER CONTAINER */
.container {
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* GLASS CARD */
.box {
    width: 450px;

    background: rgba(255,255,255,0.25);
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);

    padding: 28px;
    border-radius: 18px;
    box-shadow: 0 20px 45px rgba(0,0,0,0.6);

    color: white;
}

/* TITLE */
h2 {
    text-align: center;
    margin-bottom: 22px;
}

/* INPUTS */
input, select {
    width: 100%;
    padding: 11px;
    margin-top: 12px;
    border-radius: 8px;
    border: none;
    font-size: 15px;
    background: rgba(255,255,255,0.9);
    color: #000;
}

/* BUTTON */
button {
    width: 100%;
    padding: 12px;
    margin-top: 20px;
    background: #1a73e8;
    color: white;
    border: none;
    border-radius: 30px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #0f5fd6;
}
</style>
</head>

<body>

<!-- ✅ IMAGE TAG BACKGROUND -->
<img src="images/7.jpg" class="bg-image" alt="Flight Background">

<!-- OVERLAY -->
<div class="overlay"></div>

<!-- CONTENT -->
<div class="container">
    <div class="box">
        <h2>Passenger Details</h2>

        <form action="conformbooking.jsp" method="post">

            <input type="hidden" name="flight_id"
                   value="<%= request.getParameter("flight_id") %>">

            <input type="text" name="name" placeholder="Passenger Name" required>

            <input type="text" name="mobile" placeholder="Mobile Number" required>

            <input type="number" name="age" placeholder="Age" required>

            <input type="text" name="aadhaar" placeholder="Aadhaar Number" required>

            <select name="gender" required>
                <option value="">Select Gender</option>
                <option>Male</option>
                <option>Female</option>
            </select>

            <input type="email" name="email" placeholder="Email ID" required>

            <select name="payment" required>
                <option value="">Payment Method</option>
                <option>UPI</option>
                <option>Debit Card</option>
                <option>Credit Card</option>
                <option>Net Banking</option>
            </select>

            <button type="submit">Pay & Book</button>
        </form>
    </div>
</div>

</body>
</html>
