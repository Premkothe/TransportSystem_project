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
	
	    Connection con = null;
	    Statement st = null;
	    ResultSet rs = null;
	
	    int totalDrivers = 0;
	
	    try{
	        con = DBConnector.getConnection();
	        st = con.createStatement();
	        rs = st.executeQuery("SELECT COUNT(*) FROM driver");
	        if(rs.next()){
	            totalDrivers = rs.getInt(1);
	        }
	    }catch(Exception e){
	        out.println(e);
	    }
	%>
	
	<!DOCTYPE html>
	<html>
	<head>
	<meta charset="UTF-8">
	<title>Driver Management</title>
	
	<!-- SAME CSS AS VEHICLE PAGE -->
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
	
	.content{flex:1;padding:30px;}
	
	.stats-card{
	    background:linear-gradient(120deg,#28a745,#20c997);
	    color:white;
	    padding:25px;
	    border-radius:15px;
	    width:280px;
	    text-align:center;
	    font-size:20px;
	    box-shadow:0 10px 20px rgba(0,0,0,.15);
	    margin-bottom:30px;
	}
	
	button{
	    padding:8px 14px;
	    color:white;
	    border:none;
	    border-radius:6px;
	    cursor:pointer;
	}
	
	.add-btn{background:#243b55;margin-bottom:20px;}
	.edit-btn{background:#28a745;}
	.delete-btn{background:#dc3545;}
	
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
	
	.form-container{
	    display:none;
	    justify-content:center;
	    align-items:center;
	    height:60vh;
	}
	
	.form-card{
	    background:white;
	    padding:35px;
	    border-radius:15px;
	    width:420px;
	    box-shadow:0 15px 30px rgba(0,0,0,.12);
	}
	
	input{
	    width:100%;
	    padding:12px;
	    margin-bottom:18px;
	    border-radius:8px;
	    border:1px solid #ccc;
	}
	
	.save-btn{
	    width:100%;
	    background:linear-gradient(120deg,#28a745,#1e7e34);
	    padding:12px;
	}
	
	.cancel-btn{
	    width:100%;
	    margin-top:10px;
	    background:#dc3545;
	    padding:12px;
	}
	</style>
	
	<script>
	function showForm(){
	    document.getElementById("driverTable").style.display="none";
	    document.getElementById("addBtn").style.display="none";
	    document.getElementById("statsCard").style.display="none";
	    document.getElementById("formSection").style.display="flex";
	}
	
	function hideForm(){
	    document.getElementById("driverTable").style.display="block";
	    document.getElementById("addBtn").style.display="inline-block";
	    document.getElementById("statsCard").style.display="block";
	    document.getElementById("formSection").style.display="none";
	}
	</script>
	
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
	
	<div id="statsCard" class="stats-card">
	    👨‍✈️ Total Drivers <br><br>
	    <h1><%= totalDrivers %></h1>
	</div>
	
	<button id="addBtn" class="add-btn" onclick="showForm()">➕ Add Driver</button>
	
	<div id="driverTable">
	<table>
	<tr>
	    <th>ID</th>
	    <th>Name</th>
	    <th>Vehicle No</th>
	    <th>Mobile</th>
	    <th>Action</th>
	</tr>
	
	<%
	try{
	    rs = st.executeQuery("SELECT * FROM driver");
	    while(rs.next()){
	%>
	<tr>
	    <td><%= rs.getInt("driver_id") %></td>
	    <td><%= rs.getString("name") %></td>
	    <td><%= rs.getString("vehicle_no") %></td>
	    <td><%= rs.getString("mobile") %></td>
	    <td>
	        <a href="EditDriver.jsp?driver_id=<%= rs.getInt("driver_id") %>">
	            <button type="button" class="edit-btn">Edit</button>
	        </a>
	
	        <a href="DeleteDriverServlet?driver_id=<%= rs.getInt("driver_id") %>"
	           onclick="return confirm('Are you sure you want to delete this driver?');">
	            <button type="button" class="delete-btn">Delete</button>
	        </a>
	    </td>
	</tr>
	<%
	    }
	}catch(Exception e){ out.println(e); }
	%>
	</table>
	</div>
	
	<div id="formSection" class="form-container">
	<div class="form-card">
	    <h2>➕ Add New Driver</h2>
	
	    <form action="DriverServlet" method="post">
	        <input type="text" name="name" placeholder="Driver Name" required>
	        <input type="text" name="vehicle_no" placeholder="Vehicle Number" required>
	        <input type="text" name="mobile" placeholder="Mobile Number" required>
	
	        <button type="submit" class="save-btn">Save Driver</button>
	    </form>
	
	    <button onclick="hideForm()" class="cancel-btn">Cancel</button>
	</div>
	</div>
	
	</div>
	</div>
	
	</body>
	</html>