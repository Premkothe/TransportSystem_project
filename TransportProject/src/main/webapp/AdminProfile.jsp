<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnector" %>

<%
    HttpSession sess = request.getSession(false);
    if(sess == null || !"admin".equals(sess.getAttribute("role"))){
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    int adminId = (Integer) sess.getAttribute("adminid");

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String name = "";
    String username = "";

    try{
        con = DBConnector.getConnection();

        if("POST".equalsIgnoreCase(request.getMethod())){

            String newName = request.getParameter("name");
            String newUsername = request.getParameter("username");

            ps = con.prepareStatement("UPDATE admin SET name=?, username=? WHERE admin_id=?");
            ps.setString(1,newName);
            ps.setString(2,newUsername);
            ps.setInt(3,adminId);

            int i = ps.executeUpdate();
            ps.close();

            if(i>0){
                sess.setAttribute("username", newUsername);
                response.sendRedirect("AdminProfile.jsp?success=1");
                return;
            }
        }

        ps = con.prepareStatement("SELECT * FROM admin WHERE admin_id=?");
        ps.setInt(1,adminId);
        rs = ps.executeQuery();

        if(rs.next()){
            name = rs.getString("name");
            username = rs.getString("username");
        }

    }catch(Exception e){
        out.println(e);
    }finally{
        if(rs!=null) rs.close();
        if(ps!=null) ps.close();
        if(con!=null) con.close();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Profile</title>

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
}

/* CENTER CARD + FLOATING */
.card{
    background:white;
    padding:40px;
    border-radius:15px;
    box-shadow:0 15px 30px rgba(0,0,0,.1);
    width:420px;
    text-align:center;
    animation:float 3s ease-in-out infinite;
    transition:.4s;
}

@keyframes float{
    0%{transform:translateY(0px);}
    50%{transform:translateY(-10px);}
    100%{transform:translateY(0px);}
}

.profile-text{
    margin:15px 0;
    font-size:18px;
    color:#333;
}

input{
    width:100%;
    padding:10px;
    margin-bottom:15px;
    border-radius:6px;
    border:1px solid #ccc;
}

button{
    padding:10px 20px;
    background:#243b55;
    color:white;
    border:none;
    border-radius:6px;
    cursor:pointer;
    margin-top:10px;
}

button:hover{background:#141e30;}
</style>

<script>
function showForm(){
    document.getElementById("viewMode").style.display="none";
    document.getElementById("editMode").style.display="block";
}

<% if(request.getParameter("success")!=null){ %>
    alert("Profile Updated Successfully ✅");
<% } %>
</script>

</head>
<body>

<div class="navbar">
    <h2>🚚 Transport System - Admin Panel</h2>
    <div>
        Welcome, <b><%= username %></b>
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

        <div class="card">

            <!-- VIEW MODE -->
            <div id="viewMode">
                <h2>My Profile</h2>

                <div class="profile-text"><b>Name:</b> <%= name %></div>
                <div class="profile-text"><b>Email:</b> <%= username %></div>

                <button onclick="showForm()">Update Profile</button>
            </div>

            <!-- EDIT MODE -->
            <div id="editMode" style="display:none;">
                <h2>Edit Profile</h2>

                <form method="post">
                    <input type="text" name="name" value="<%= name %>" required>
                    <input type="email" name="username" value="<%= username %>" required>
                    <button type="submit">Save Changes</button>
                </form>
            </div>

        </div>

    </div>
</div>

</body>
</html>