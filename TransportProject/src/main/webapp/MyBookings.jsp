<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnector" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
HttpSession sess = request.getSession(false);
if(sess== null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}
String username = sess.getAttribute("username").toString();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | My Bookings</title>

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
    padding:35px;
    animation:fadeUp .7s ease;
}

@keyframes fadeUp{
    from{opacity:0;transform:translateY(25px);}
    to{opacity:1;transform:translateY(0);}
}

/* Table */
table{
    width:100%;
    border-collapse:collapse;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(12px);
    border-radius:16px;
    overflow:hidden;
    box-shadow:0 20px 40px rgba(0,0,0,.5);
}

th{
    background:rgba(0,0,0,0.4);
    color:#ffd166;
    padding:14px;
}

td{
    padding:14px;
    text-align:center;
    border-bottom:1px solid rgba(255,255,255,0.1);
    color:#eee;
}

tr:hover{
    background:rgba(255,255,255,0.05);
}

/* Status Colors */
.status-pending{color:#ffb703;font-weight:bold;}
.status-confirmed{color:#38b000;font-weight:bold;}
.status-rejected{color:#ef233c;font-weight:bold;}

.journey-notstarted{color:#adb5bd;font-weight:bold;}
.journey-started{color:#4dabf7;font-weight:bold;}
.journey-completed{color:#51cf66;font-weight:bold;}

/* Responsive */
@media(max-width:768px){
    .sidebar{width:200px;}
}
@media(max-width:600px){
    .main{flex-direction:column;}
    .sidebar{width:100%;}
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
        <h2>📄 My Bookings</h2>
        <br>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    con = DBConnector.getConnection();

    String sql =
        "SELECT r.source, r.destination, t.vehicle_no, t.trip_date, t.status, t.journey_status " +
        "FROM trip t JOIN route r ON t.route_id = r.route_id " +
        "WHERE t.trip_name=?";

    ps = con.prepareStatement(sql);
    ps.setString(1, username);
    rs = ps.executeQuery();
%>

<table>
<tr>
    <th>Route</th>
    <th>Vehicle</th>
    <th>Trip Date</th>
    <th>Status</th>
    <th>Journey</th>
</tr>

<%
while(rs.next()){
    String status = rs.getString("status");
    String jStatus = rs.getString("journey_status");
%>

<tr>
    <td><%= rs.getString("source") %> → <%= rs.getString("destination") %></td>
    <td><%= rs.getString("vehicle_no") %></td>
    <td><%= rs.getDate("trip_date") %></td>

    <td>
    <% if("Pending".equals(status)){ %>
        <span class="status-pending">Pending</span>
    <% } else if("Confirmed".equals(status)){ %>
        <span class="status-confirmed">Confirmed</span>
    <% } else { %>
        <span class="status-rejected">Rejected</span>
    <% } %>
    </td>

    <td>
    <% if("Not Started".equals(jStatus)){ %>
        <span class="journey-notstarted">Not Started</span>
    <% } else if("Started".equals(jStatus)){ %>
        <span class="journey-started">Started</span>
    <% } else { %>
        <span class="journey-completed">Completed</span>
    <% } %>
    </td>
</tr>

<%
}
%>
</table>

<%
}catch(Exception e){
    out.println(e);
}finally{
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>

    </div>
</div>

</body>
</html>