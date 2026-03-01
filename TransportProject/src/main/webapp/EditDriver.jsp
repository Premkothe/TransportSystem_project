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

    int driverId = Integer.parseInt(request.getParameter("driver_id"));

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String name = "";
    String vehicleNo = "";
    String mobile = "";

    try{
        con = DBConnector.getConnection();
        ps = con.prepareStatement("SELECT * FROM driver WHERE driver_id=?");
        ps.setInt(1, driverId);
        rs = ps.executeQuery();

        if(rs.next()){
            name = rs.getString("name");
            vehicleNo = rs.getString("vehicle_no");
            mobile = rs.getString("mobile");
        }
    }catch(Exception e){
        out.println(e);
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Driver</title>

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
    transition:.3s;
}

.sidebar a:hover{background:#141e30;}

.content{
    flex:1;
    padding:40px;
    display:flex;
    justify-content:center;
    align-items:center;
}

.form-card{
    background:white;
    padding:35px;
    border-radius:15px;
    width:420px;
    box-shadow:0 15px 30px rgba(0,0,0,.12);
    animation:fadeSlide .5s ease;
}

@keyframes fadeSlide{
    from{opacity:0;transform:translateY(30px);}
    to{opacity:1;transform:translateY(0);}
}

input{
    width:100%;
    padding:12px;
    margin-bottom:18px;
    border-radius:8px;
    border:1px solid #ccc;
}

button{
    padding:12px;
    border:none;
    border-radius:8px;
    cursor:pointer;
    color:white;
}

.update-btn{
    width:100%;
    background:linear-gradient(120deg,#28a745,#1e7e34);
}

.cancel-btn{
    width:100%;
    margin-top:10px;
    background:#dc3545;
}
</style>
</head>
<body>

<!-- ✅ Navbar -->
<div class="navbar">
    <h2>🚚 Transport System - Admin Panel</h2>
    <div>
        Welcome, <b><%= adminName %></b>
        &nbsp;
        <a style="color:white;text-decoration:none;" href="Logout.jsp">Logout</a>
    </div>
</div>

<div class="main">

<!-- ✅ Sidebar -->
<div class="sidebar">
    <h3>Admin Menu</h3>
    <a href="admin-dashboard.jsp">🏠 Dashboard</a>
    <a href="VehicleManagement.jsp">🚛 Vehicle Management</a>
    <a href="DriverManagement.jsp">👨‍✈️ Driver Management</a>
    <a href="RouteManagement.jsp">🛣 Route Management</a>
    <a href="TripManagement.jsp">📦 Trip Management</a>
    <a href="AdminProfile.jsp">👤 My Profile</a>
</div>

<!-- ✅ Content -->
<div class="content">

<div class="form-card">
    <h2 style="margin-bottom:20px;">✏ Edit Driver</h2>

    <form action="UpdateDriverServlet" method="post">
        <input type="hidden" name="driver_id" value="<%= driverId %>">

        <input type="text" name="name" value="<%= name %>" placeholder="Driver Name" required>
        <input type="text" name="vehicle_no" value="<%= vehicleNo %>" placeholder="Vehicle Number" required>
        <input type="text" name="mobile" value="<%= mobile %>" placeholder="Mobile Number" required>

        <button type="submit" class="update-btn">Update Driver</button>
    </form>

    <a href="DriverManagement.jsp">
        <button class="cancel-btn">Cancel</button>
    </a>
</div>

</div>
</div>

</body>
</html>