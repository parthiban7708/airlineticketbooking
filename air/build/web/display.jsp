<%-- 
    Document   : display.jsp
    Created on : 05-Jan-2026, 12:56:28 pm
    Author     : PARTHIBAN
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Flight Search</title>

<style>
/* RESET */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* Video background */
.video-bg {
    position: fixed;
    top: 0;
    left: 0;
    width: 100vw;
    height: 100vh;
    object-fit: cover;
    z-index: -5;
}


/* Dark overlay */
.overlay {
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.45);
    z-index: -1;
}


/* Page layout */
body {
    font-family: Arial, sans-serif;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    overflow: hidden;
}

/* ================= SEARCH BOX ================= */
.search-box {
    width: 90%;
    max-width: 900px;

    /* 🔥 Glass effect */
    background: rgba(255,255,255,0.25);
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);

    padding: 25px;
    border-radius: 16px;
    box-shadow: 0 15px 35px rgba(0,0,0,0.4);
}

/* Title */
.search-box h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #ffffff;
}

/* Horizontal row */
.search-row {
    display: flex;
    gap: 12px;
    align-items: center;
}

/* Inputs */
.search-row input {
    flex: 1;
    padding: 12px;
    border-radius: 8px;
    border: none;
    background: rgba(255,255,255,0.85);
    font-size: 15px;
}

.search-row input:focus {
    outline: none;
    border: 2px solid #ff3333;
}

/* Button */
.search-row button {
    padding: 12px 30px;
    background: #1a73e8;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    white-space: nowrap;
}

.search-row button:hover {
    background: #0f5fd6;
}

/* Mobile responsive */
@media (max-width: 700px) {
    .search-row {
        flex-direction: column;
    }

    .search-row button {
        width: 100%;
    }
}
</style>
</head>

<body>

<!-- 🎥 Video Background -->
<video class="video-bg" autoplay muted loop>
    <source src="images/plan1.mp4" type="video/mp4">
</video>

<div class="overlay"></div>

<!-- 🔍 Search Box -->
<div class="search-box">
    <form action="showjsp.jsp">
        <h2>Search Flights</h2>

        <div class="search-row">
            <input type="text" name="from" placeholder="From" required>
            <input type="text" name="to" placeholder="To" required>
            <input type="date" name="date" required>
            <button type="submit">Search</button>
        </div>
    </form>
</div>

</body>
</html>

