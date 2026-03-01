<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    HttpSession sess = request.getSession(false);
    if(sess == null || !"admin".equals(sess.getAttribute("role"))){
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String adminName = (String) sess.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | Admin Dashboard</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Segoe UI,sans-serif;
}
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

.sidebar a:hover{
    background:#141e30;
}

.content{
    flex:1;
    padding:30px;
    animation:fadeIn .6s ease;
}

@keyframes fadeIn{
    from{opacity:0;transform:translateY(20px);}
    to{opacity:1;transform:translateY(0);}
}

.cards{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(230px,1fr));
    gap:20px;
}

.card{
    background:white;
    padding:22px;
    border-radius:12px;
    box-shadow:0 10px 20px rgba(0,0,0,.08);
    transition:.3s;
    cursor:pointer;
}

.card:hover{
    transform:translateY(-6px);
}

.card h3{
    color:#243b55;
    margin-bottom:10px;
}

.card p{
    color:#555;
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
        <h2>Admin Dashboard</h2><br>

        <div class="cards">

            <div class="card" onclick="location.href='VehicleManagement.jsp'">
                <h3>🚛 Vehicle Management</h3>
                <p>Add, update and manage transport vehicles.</p>
            </div>

            <div class="card" onclick="location.href='DriverManagement.jsp'">
                <h3>👨‍✈️ Driver Management</h3>
                <p>Manage drivers and assign vehicles.</p>
            </div>

            <div class="card" onclick="location.href='RouteManagement.jsp'">
                <h3>🛣 Route Management</h3>
                <p>Create and manage transport routes.</p>
            </div>

            <div class="card" onclick="location.href='TripManagement.jsp'">
                <h3>📦 Trip Management</h3>
                <p>Schedule and monitor trips.</p>
            </div>

            <div class="card" onclick="location.href='AdminProfile.jsp'">
                <h3>👤 Admin Profile</h3>
                <p>View and update your profile details.</p>
            </div>

        </div>
    </div>

</div>

</body>
</html>