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

String username = (String) sess.getAttribute("username");

Connection con = null;
PreparedStatement psRoute = null;
PreparedStatement psVehicle = null;
ResultSet rsRoute = null;
ResultSet rsVehicle = null;

try {
    con = DBConnector.getConnection();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Trip</title>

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
    background: linear-gradient(135deg,#0f2027,#203a43,#2c5364);
    min-height:100vh;
    color:white;
}

/* NAVBAR */
.navbar{
    background:rgba(0,0,0,0.4);
    backdrop-filter: blur(8px);
    padding:15px 30px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 4px 15px rgba(0,0,0,.4);
}

.navbar a{
    color:white;
    text-decoration:none;
    margin-left:20px;
    transition:.3s;
}

.navbar a:hover{
    color:#ffd369;
}

/* LAYOUT */
.main{
    display:flex;
    min-height:calc(100vh - 70px);
}

/* SIDEBAR */
.sidebar{
    width:230px;
    background:rgba(0,0,0,0.5);
    padding:25px;
}

.sidebar a{
    display:block;
    color:white;
    text-decoration:none;
    padding:12px;
    margin-bottom:10px;
    border-radius:8px;
    transition:.3s;
}

.sidebar a:hover{
    background:rgba(255,255,255,0.1);
    transform:translateX(6px);
}

/* CONTENT */
.content{
    flex:1;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* CARD */
.box{
    background: linear-gradient(145deg,#203a43,#2c5364);
    padding:35px;
    width:420px;
    border-radius:20px;
    box-shadow:0 25px 60px rgba(0,0,0,.6);
    animation: floatCard 4s ease-in-out infinite alternate;
    border:1px solid rgba(255,255,255,0.1);
}

@keyframes floatCard{
    from{ transform:translateY(0px);}
    to{ transform:translateY(-12px);}
}

.box h2{
    text-align:center;
    margin-bottom:20px;
    color:#ffd369;
}

/* FORM */
select,input{
    width:100%;
    padding:10px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid rgba(255,255,255,0.1);
    background:#1c2b33;
    color:white;
}

select:focus,input:focus{
    outline:none;
    border:1px solid #ffd369;
}

button{
    width:100%;
    padding:10px;
    margin-top:15px;
    border:none;
    border-radius:8px;
    background:#ffd369;
    color:black;
    font-weight:bold;
    cursor:pointer;
    transition:.3s;
}

button:hover{
    background:#ffb703;
    transform:scale(1.05);
}
</style>
</head>

<body>

<div class="navbar">
    <h2><i class="fa-solid fa-truck-fast"></i> Transport System</h2>
    <div>
        Welcome, <b><%= username %></b>
        <a href="Logout.jsp">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
    </div>
</div>

<div class="main">

<div class="sidebar">
    <h3>Menu</h3>
    <a href="user-dashboard.jsp">Dashboard</a>
    <a href="BookTrip.jsp">Book Trip</a>
    <a href="MyBookings.jsp">My Bookings</a>
    <a href="Payments.jsp">Payments</a>
    <a href="Profile.jsp">Profile</a>
    <a href="Support.jsp">Support</a>
</div>

<div class="content">
<div class="box">

<h2><i class="fa-solid fa-box"></i> Book Trip</h2>

<form action="BookTripServlet" method="post">

<select name="route_id" required>
<option value="">Select Route</option>
<%
psRoute = con.prepareStatement("SELECT * FROM route");
rsRoute = psRoute.executeQuery();
while(rsRoute.next()){
%>
<option value="<%=rsRoute.getInt("route_id")%>">
<%=rsRoute.getString("source")%> →
<%=rsRoute.getString("destination")%>
(<%=rsRoute.getInt("distance")%> km)
</option>
<% } %>
</select>

<select name="vehicle_no" required>
<option value="">Select Vehicle</option>
<%
psVehicle = con.prepareStatement("SELECT * FROM vehicle");
rsVehicle = psVehicle.executeQuery();
while(rsVehicle.next()){
%>
<option value="<%=rsVehicle.getString("vehicle_no")%>">
<%=rsVehicle.getString("vehicle_no")%> -
<%=rsVehicle.getString("type")%>
(<%=rsVehicle.getInt("capacity")%> Ton)
</option>
<% } %>
</select>

<input type="date" name="trip_date" required>

<button type="submit">
<i class="fa-solid fa-paper-plane"></i> Book Trip
</button>

</form>
</div>
</div>
</div>

</body>
</html>

<%
} catch(Exception e){
    out.println(e);
} finally {
    if(rsRoute!=null) rsRoute.close();
    if(rsVehicle!=null) rsVehicle.close();
    if(psRoute!=null) psRoute.close();
    if(psVehicle!=null) psVehicle.close();
    if(con!=null) con.close();
}
%>