<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnector" %>
<%@ page import="javax.servlet.http.HttpSession" %>

<%
    HttpSession sess = request.getSession(false);
    if(sess == null || !"admin".equals(sess.getAttribute("role"))){
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String adminName = (String) sess.getAttribute("username");

    int id = Integer.parseInt(request.getParameter("id"));

    String source="", destination="";
    int distance=0;

    try{
        Connection con = DBConnector.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM route WHERE route_id=?");
        ps.setInt(1,id);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            source = rs.getString("source");
            destination = rs.getString("destination");
            distance = rs.getInt("distance");
        }
    }catch(Exception e){ out.println(e); }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Route</title>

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
    display:flex;
    justify-content:center;
    align-items:center;
    padding:30px;
}

/* Edit Card */
.form-card{
    background:white;
    padding:35px;
    border-radius:15px;
    width:420px;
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
    font-size:14px;
    transition:.3s;
}

input:focus{
    border-color:#243b55;
    outline:none;
    box-shadow:0 0 5px rgba(36,59,85,.3);
}

button{
    width:100%;
    padding:12px;
    background:linear-gradient(120deg,#28a745,#1e7e34);
    color:white;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
    transition:.3s;
}

button:hover{
    transform:translateY(-3px);
    box-shadow:0 8px 15px rgba(0,0,0,.2);
}

.back-link{
    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
    color:#243b55;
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
            <h2>🛣 Edit Route</h2>

            <form action="UpdateRouteServlet" method="post">
                <input type="hidden" name="id" value="<%= id %>">

                <input type="text" name="source" value="<%= source %>" required>
                <input type="text" name="destination" value="<%= destination %>" required>
                <input type="number" name="distance" value="<%= distance %>" required>

                <button type="submit">Update Route</button>
            </form>

            <a class="back-link" href="RouteManagement.jsp">⬅ Back to Route Management</a>
        </div>

    </div>
</div>

</body>
</html>