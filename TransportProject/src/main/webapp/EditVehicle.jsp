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

    String vehicleNo = request.getParameter("vehicle_no");
    String type = "";
    int capacity = 0;

    try{
        Connection con = DBConnector.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM vehicle WHERE vehicle_no=?"
        );
        ps.setString(1, vehicleNo);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            type = rs.getString("type");
            capacity = rs.getInt("capacity");
        }

        con.close();
    }catch(Exception e){
        out.println(e);
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Vehicle</title>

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
    padding:30px;
    display:flex;
    justify-content:center;
    align-items:center;
}

.form-card{
    background:white;
    padding:40px;
    border-radius:15px;
    width:450px;
    box-shadow:0 15px 30px rgba(0,0,0,.12);
    animation:fadeSlide .6s ease;
}

@keyframes fadeSlide{
    from{opacity:0;transform:translateY(30px);}
    to{opacity:1;transform:translateY(0);}
}

.form-card h2{
    text-align:center;
    margin-bottom:25px;
    color:#243b55;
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
    color:white;
    cursor:pointer;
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

<div class="navbar">
    <h2>🚚 Transport System - Admin Panel</h2>
    <div>
        Welcome, <b><%= adminName %></b>
        &nbsp;
        <a style="color:white;text-decoration:none;" href="Logout.jsp">Logout</a>
    </div>
</div>

<div class="main">

<div class="sidebar">
    <h3>Admin Menu</h3>
    <a href="admin-dashboard.jsp">🏠 Dashboard</a>
    <a href="VehicleManagement.jsp">🚛 Vehicle Management</a>
    <a href="DriverManagement.jsp">👨‍✈️ Driver Management</a>
    <a href="RouteManagement.jsp">🛣 Route Management</a>
    <a href="TripManagement.jsp">📦 Trip Management</a>
    <a href="AdminProfile.jsp">👤 My Profile</a>
</div>

<div class="content">

<div class="form-card">
    <h2>✏ Edit Vehicle</h2>

    <form action="UpdateVehicleServlet" method="post">
        <input type="text" name="vehicle_no" 
               value="<%= vehicleNo %>" readonly>

        <input type="text" name="type" 
               value="<%= type %>" required>

        <input type="number" name="capacity" 
               value="<%= capacity %>" required>

        <button type="submit" class="update-btn">
            Update Vehicle
        </button>
    </form>

    <a href="VehicleManagement.jsp">
        <button class="cancel-btn">Cancel</button>
    </a>

</div>

</div>
</div>

</body>
</html>