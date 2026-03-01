<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
HttpSession sess = request.getSession(false);
if(sess == null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}
String username = (String) sess.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | User Dashboard</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
    color:#fff;
}

/* Navbar */
.navbar{
    background:rgba(0,0,0,.35);
    backdrop-filter:blur(10px);
    padding:16px 30px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 4px 15px rgba(0,0,0,.5);
}

.navbar a{
    color:#ffd166;
    text-decoration:none;
    font-weight:bold;
}

/* Layout */
.main{
    display:flex;
    min-height:calc(100vh - 70px);
}

/* Sidebar */
.sidebar{
    width:240px;
    background:rgba(0,0,0,.35);
    backdrop-filter:blur(12px);
    padding:25px 20px;
}

.sidebar h3{
    margin-bottom:20px;
    color:#ffd166;
}

.sidebar a{
    display:block;
    padding:12px 14px;
    margin-bottom:10px;
    border-radius:8px;
    color:#fff;
    text-decoration:none;
    transition:.3s;
}

.sidebar a:hover{
    background:rgba(255,209,102,0.15);
    color:#ffd166;
}

/* Content */
.content{
    flex:1;
    padding:30px;
}

.content h2{
    margin-bottom:25px;
    color:#ffd166;
}

/* Cards */
.cards{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(230px,1fr));
    gap:22px;
}

.card{
    background:rgba(255,255,255,.1);
    backdrop-filter:blur(14px);
    padding:25px;
    border-radius:18px;
    box-shadow:0 20px 40px rgba(0,0,0,.5);
    cursor:pointer;
    transition:.4s;
    position:relative;
    overflow:hidden;
}

.card::before{
    content:'';
    position:absolute;
    top:0;
    left:-100%;
    width:100%;
    height:100%;
    background:linear-gradient(120deg,transparent,rgba(255,255,255,.25),transparent);
    transition:.6s;
}

.card:hover::before{
    left:100%;
}

.card:hover{
    transform:translateY(-10px) scale(1.03);
}

.card h3{
    margin-bottom:10px;
    color:#ffd166;
}

.card p{
    color:#e0e0e0;
    font-size:14px;
}

/* Responsive */
@media(max-width:768px){
    .sidebar{display:none;}
    .main{flex-direction:column;}
}
</style>
</head>

<body>

<div class="navbar">
    <h2><i class="fa-solid fa-truck-fast"></i> Transport System</h2>
    <div>
        Welcome, <b><%= username %></b> |
        <a href="Logout.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
    </div>
</div>

<div class="main">

<div class="sidebar">
    <h3>Menu</h3>
    <a href="user-dashboard.jsp"><i class="fa-solid fa-house"></i> Dashboard</a>
    <a href="BookTrip.jsp"><i class="fa-solid fa-box"></i> Book Trip</a>
    <a href="MyBookings.jsp"><i class="fa-solid fa-file-lines"></i> My Bookings</a>
    <a href="Payments.jsp"><i class="fa-solid fa-credit-card"></i> Payments</a>
    <a href="Profile.jsp"><i class="fa-solid fa-user"></i> Profile</a>
    <a href="Support.jsp"><i class="fa-solid fa-headset"></i> Support</a>
</div>

<div class="content">
    <h2>User Dashboard</h2>

    <div class="cards">

        <div class="card" onclick="location.href='BookTrip.jsp'">
            <h3><i class="fa-solid fa-box"></i> Book Transport</h3>
            <p>Select route and vehicle to book your trip.</p>
        </div>

        <div class="card" onclick="location.href='MyBookings.jsp'">
            <h3><i class="fa-solid fa-file-lines"></i> My Bookings</h3>
            <p>Check your booking history and status.</p>
        </div>

        <div class="card" onclick="location.href='Payments.jsp'">
            <h3><i class="fa-solid fa-credit-card"></i> Payments</h3>
            <p>View your invoices and payment details.</p>
        </div>

        <div class="card" onclick="location.href='Profile.jsp'">
            <h3><i class="fa-solid fa-user"></i> Profile</h3>
            <p>View and update your personal information.</p>
        </div>

    </div>
</div>

</div>

</body>
</html>