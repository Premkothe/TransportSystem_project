<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnector" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
HttpSession sess = request.getSession(false);
if(sess == null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}

String username = sess.getAttribute("username").toString();

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

String status = "";
int tripId = 0;
int routeId = 0;
int amount = 0;

try {
    con = DBConnector.getConnection();

    ps = con.prepareStatement(
        "SELECT trip_id, route_id, status FROM trip " +
        "WHERE trip_name=? ORDER BY trip_id DESC LIMIT 1"
    );
    ps.setString(1, username);
    rs = ps.executeQuery();

    if(rs.next()){
        tripId = rs.getInt("trip_id");
        routeId = rs.getInt("route_id");
        status = rs.getString("status");
    }

    boolean isConfirmed = "Confirmed".equalsIgnoreCase(status);

    if(isConfirmed){
        PreparedStatement ps2 = con.prepareStatement(
            "SELECT distance FROM route WHERE route_id=?"
        );
        ps2.setInt(1, routeId);
        ResultSet rs2 = ps2.executeQuery();

        if(rs2.next()){
            int distance = rs2.getInt("distance");
            amount = distance * 20;
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | Payments</title>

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
    background:rgba(0,0,0,0.35);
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
.navbar a:hover{ text-decoration:underline; }

/* Layout */
.main{
    display:flex;
    min-height:calc(100vh - 70px);
}

/* Sidebar */
.sidebar{
    width:240px;
    background:rgba(0,0,0,0.35);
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
    padding:40px;
    animation:fadeUp .7s ease;
}

@keyframes fadeUp{
    from{opacity:0;transform:translateY(25px);}
    to{opacity:1;transform:translateY(0);}
}

/* Card */
.card{
    width:420px;
    padding:30px;
    border-radius:18px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(12px);
    box-shadow:0 20px 40px rgba(0,0,0,.6);
}

.card p{
    margin-bottom:10px;
    font-size:16px;
}

/* Status */
.status-pending{
    color:#ffb703;
    font-weight:bold;
}
.status-confirmed{
    color:#51cf66;
    font-weight:bold;
}

/* Responsive */
@media(max-width:768px){
    .sidebar{width:200px;}
}
@media(max-width:600px){
    .main{flex-direction:column;}
    .sidebar{width:100%;}
    .card{width:100%;}
}
</style>

</head>

<body>

<div class="navbar">
    <h2>🚚 Transport System</h2>
    <div>
        Welcome, <b><%= username %></b> |
        <a href="Logout.jsp">Logout</a>
    </div>
</div>

<div class="main">

<div class="sidebar">
    <h3>Menu</h3>
    <a href="user-dashboard.jsp">🏠 Dashboard</a>
    <a href="BookTrip.jsp">📦 Book Trip</a>
    <a href="MyBookings.jsp">📄 My Bookings</a>
    <a href="Payments.jsp">💳 Payments</a>
    <a href="Profile.jsp">👤 Profile</a>
    <a href="Support.jsp">📞 Support</a>
</div>

<div class="content">

<h2>💳 Payment Details</h2>
<br>

<%
if(!isConfirmed){
%>

<div class="card">
    <p>Your trip status is:</p>
    <p class="status-pending"><%= status %></p>
    <br>
    <p>Payment will be available after admin confirms your trip.</p>
</div>

<%
}else{
%>

<div class="card">
    <p><b>Trip ID:</b> <%= tripId %></p>
    <p><b>Amount:</b> ₹ <%= amount %></p>
    <p class="status-confirmed">Ready for Payment</p>
</div>

<%
}
%>

</div>
</div>

</body>
</html>

<%
} catch(Exception e){
    out.println(e);
} finally {
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>