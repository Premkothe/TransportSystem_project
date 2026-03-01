<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
HttpSession sess = request.getSession(false);
if(sess == null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}
String username = (String)sess.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | Support</title>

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
    display:flex;
    justify-content:center;
    align-items:center;
    padding:30px;
}

/* Support Card */
.support-card{
    width:100%;
    max-width:420px;
    background:rgba(255,255,255,.08);
    backdrop-filter:blur(14px);
    padding:35px;
    border-radius:22px;
    box-shadow:0 25px 50px rgba(0,0,0,.6);
    animation:fadeUp .6s ease;
}

.support-card h2{
    text-align:center;
    margin-bottom:15px;
    color:#ffd166;
}

.support-card p{
    text-align:center;
    margin-bottom:20px;
    opacity:.9;
}

.support-card input,
.support-card textarea{
    width:100%;
    padding:10px;
    margin:8px 0;
    border-radius:10px;
    border:none;
    outline:none;
}

.support-card textarea{
    resize:none;
}

.support-card button{
    width:100%;
    padding:12px;
    margin-top:12px;
    border:none;
    border-radius:10px;
    background:#ffd166;
    color:#000;
    font-weight:bold;
    cursor:pointer;
    transition:.3s;
}

.support-card button:hover{
    background:#ffbe33;
}

/* Animation */
@keyframes fadeUp{
    from{opacity:0;transform:translateY(25px);}
    to{opacity:1;transform:translateY(0);}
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

<div class="support-card">
    <h2><i class="fa-solid fa-headset"></i> Support</h2>
    <p>Any issue or query? Send us a message.</p>

    <form action="#" method="post">
        <input type="text" name="subject" placeholder="Subject" required>
        <textarea rows="4" name="message" placeholder="Write your message..." required></textarea>
        <button type="submit">
            <i class="fa-solid fa-paper-plane"></i> Send Message
        </button>
    </form>
</div>

</div>
</div>

</body>
</html>