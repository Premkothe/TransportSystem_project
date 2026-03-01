<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnector" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
HttpSession sess = request.getSession(false);
if(sess == null || !"admin".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}

String adminName = (String) sess.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Trip Management</title>

<style>
*{margin:0;padding:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;}
body{background:#eef2f7;}

.navbar{
    background:linear-gradient(120deg,#141e30,#243b55);
    color:white;
    padding:15px 25px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.main{display:flex;min-height:calc(100vh - 60px);}

.sidebar{
    width:240px;
    background:#243b55;
    color:white;
    padding:20px;
}

.sidebar a{
    display:block;
    color:white;
    text-decoration:none;
    padding:12px;
    margin-bottom:10px;
    border-radius:6px;
}

.sidebar a:hover{background:#141e30;}

.content{flex:1;padding:30px;}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
    border-radius:10px;
    overflow:hidden;
    box-shadow:0 5px 15px rgba(0,0,0,.08);
}

th,td{padding:12px;text-align:center;}
th{background:#243b55;color:white;}
tr:hover{background:#f2f2f2;}

button{
    padding:8px 14px;
    border:none;
    border-radius:6px;
    cursor:pointer;
    color:white;
}

.confirm-btn{background:#28a745;}
.reject-btn{background:#dc3545;}
.disabled-btn{background:gray;cursor:not-allowed;}

.badge{
    padding:5px 10px;
    border-radius:20px;
    color:white;
    font-size:13px;
}

.pending{background:#ffc107;color:black;}
.confirmed{background:#28a745;}
.rejected{background:#dc3545;}
.completed{background:#007bff;}
</style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h2>🚚 Transport System - Admin Panel</h2>
    <div>
        Welcome, <b><%= adminName %></b>
        &nbsp;
        <a style="color:white;text-decoration:none;" href="Logout.jsp">Logout</a>
    </div>
</div>

<div class="main">

<!-- Sidebar -->
<div class="sidebar">
    <h3>Admin Menu</h3>
    <a href="admin-dashboard.jsp">🏠 Dashboard</a>
    <a href="VehicleManagement.jsp">🚛 Vehicle Management</a>
    <a href="DriverManagement.jsp">👨‍✈️ Driver Management</a>
    <a href="RouteManagement.jsp">🛣 Route Management</a>
    <a href="TripManagement.jsp">📦 Trip Management</a>
</div>

<div class="content">

<!-- ALERT SECTION -->
<%
String success = request.getParameter("success");
String error = request.getParameter("error");

if("confirmed".equals(success)){
%>
<script>alert("Trip Confirmed & Journey Started!");</script>
<%
}
if("rejected".equals(success)){
%>
<script>alert("Trip Rejected Successfully!");</script>
<%
}
if("exception".equals(error)){
%>
<script>alert("Something went wrong!");</script>
<%
}
%>

<h2 style="margin-bottom:20px;">📦 Trip List</h2>

<table>
<tr>
<th>ID</th>
<th>Trip Name</th>
<th>Vehicle</th>
<th>Date</th>
<th>Status</th>
<th>Journey Status</th>
<th>Action</th>
</tr>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    con = DBConnector.getConnection();
    ps = con.prepareStatement("SELECT * FROM trip ORDER BY trip_id DESC");
    rs = ps.executeQuery();

    while(rs.next()){
        String status = rs.getString("status");
        String journeyStatus = rs.getString("journey_status");
%>

<tr>
<td><%= rs.getInt("trip_id") %></td>
<td><%= rs.getString("trip_name") %></td>
<td><%= rs.getString("vehicle_no") %></td>
<td><%= rs.getDate("trip_date") %></td>

<!-- Status -->
<td>
<%
if("Pending".equals(status)){
%>
<span class="badge pending">Pending</span>
<%
}else if("Confirmed".equals(status)){
%>
<span class="badge confirmed">Confirmed</span>
<%
}else{
%>
<span class="badge rejected">Rejected</span>
<%
}
%>
</td>

<!-- Journey Status -->
<td>
<%
if("Completed".equals(journeyStatus)){
%>
<span class="badge completed">Completed</span>
<%
}else{
%>
<span class="badge confirmed"><%= journeyStatus %></span>
<%
}
%>
</td>

<!-- Action -->
<td>
<%
if("Pending".equals(status)){
%>
<a href="ConfirmTripServlet?trip_id=<%= rs.getInt("trip_id") %>&action=confirm">
<button class="confirm-btn">Confirm</button>
</a>

<a href="ConfirmTripServlet?trip_id=<%= rs.getInt("trip_id") %>&action=reject"
   onclick="return confirm('Are you sure you want to reject this trip?')">
<button class="reject-btn">Reject</button>
</a>
<%
}else{
%>
<button class="disabled-btn" disabled><%= status %></button>
<%
}
%>
</td>

</tr>

<%
    }
}catch(Exception e){
    out.println(e);
}finally{
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>

</table>

</div>
</div>

</body>
</html>