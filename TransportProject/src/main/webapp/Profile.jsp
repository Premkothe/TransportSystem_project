<%@page import="util.DBConnector"%>
<%@page import="java.sql.*"%>
<%@page import="javax.servlet.http.HttpSession"%>

<%
HttpSession sess = request.getSession(false);
if(sess == null || !"user".equals(sess.getAttribute("role"))){
    response.sendRedirect("Login.jsp");
    return;
}

String username = (String) sess.getAttribute("username");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

int userId = 0;
String name = "";
String email = "";
String password = "";
String address = "";
String contact = "";

try{
    con = DBConnector.getConnection();
    ps = con.prepareStatement("SELECT * FROM users WHERE name=?");
    ps.setString(1, username);
    rs = ps.executeQuery();

    if(rs.next()){
        userId = rs.getInt("user_id");
        name = rs.getString("name");
        email = rs.getString("email");
        password = rs.getString("password");
        address = rs.getString("address");
        contact = rs.getString("contact");
    }
}catch(Exception e){
    out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | Profile</title>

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
    min-height:100vh;
    background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
    color:#fff;
}

/* Navbar */
.navbar{
    background:rgba(0,0,0,.35);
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

/* Layout */
.main{
    display:flex;
    min-height:calc(100vh - 70px);
}

/* Sidebar */
.sidebar{
    width:240px;
    background:rgba(0,0,0,.35);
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
    display:flex;
    justify-content:center;
    align-items:center;
    padding:30px;
}

/* Profile Card */
.profile-container{
    width:100%;
    max-width:460px;
}

.profile-card,
.profile-edit{
    background:rgba(255,255,255,.08);
    backdrop-filter:blur(14px);
    padding:35px;
    border-radius:22px;
    box-shadow:0 25px 50px rgba(0,0,0,.6);
    animation:fadeUp .6s ease;
}

.profile-card{
    text-align:center;
}

.profile-icon{
    font-size:90px;
    color:#ffd166;
    margin-bottom:10px;
}

.profile-info{
    margin:18px 0;
    text-align:left;
}

.profile-info p{
    margin-bottom:6px;
}

.profile-card button,
.profile-edit button{
    width:100%;
    padding:12px;
    margin-top:15px;
    border:none;
    border-radius:10px;
    background:#ffd166;
    color:#000;
    font-weight:bold;
    cursor:pointer;
    transition:.3s;
}

.profile-card button:hover,
.profile-edit button:hover{
    background:#ffbe33;
}

.profile-edit{
    display:none;
}

.profile-edit h2{
    text-align:center;
    margin-bottom:15px;
}

.profile-edit input{
    width:100%;
    padding:10px;
    margin:8px 0;
    border-radius:10px;
    border:none;
    outline:none;
}

.cancel-btn{
    background:#777 !important;
    color:#fff !important;
}

.cancel-btn:hover{
    background:#555 !important;
}

/* Animation */
@keyframes fadeUp{
    from{opacity:0;transform:translateY(25px);}
    to{opacity:1;transform:translateY(0);}
}

/* Responsive */
@media(max-width:768px){
    .sidebar{display:none;}
    .main{flex-direction:column;}
}
</style>
</head>

<body>

<div class="navbar">
    <h2><i class="fa-solid fa-truck-fast"></i> Transport System</h2>
    <div>
        Welcome, <b><%= username %></b> |
        <a href="Logout.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
    </div>
</div>

<div class="main">

<div class="sidebar">
    <h3>Menu</h3>
    <a href="user-dashboard.jsp"><i class="fa-solid fa-house"></i> Dashboard</a>
    <a href="BookTrip.jsp"><i class="fa-solid fa-box"></i> Book Trip</a>
    <a href="MyBookings.jsp"><i class="fa-solid fa-file-lines"></i> My Bookings</a>
    <a href="Payments.jsp"><i class="fa-solid fa-credit-card"></i> Payments</a>
    <a href="Profile.jsp"><i class="fa-solid fa-user"></i> Profile</a>
    <a href="Support.jsp"><i class="fa-solid fa-headset"></i> Support</a>
</div>

<div class="content">

<div class="profile-container">

<!-- VIEW -->
<div class="profile-card" id="viewCard">
    <i class="fa-solid fa-user-circle profile-icon"></i>
    <h2><%= name %></h2>
    <p><%= email %></p>

    <div class="profile-info">
        <p><strong>Address:</strong> <%= address %></p>
        <p><strong>Contact:</strong> <%= contact %></p>
    </div>

    <button onclick="showEdit()">
        <i class="fa-solid fa-pen"></i> Update Profile
    </button>
</div>

<!-- EDIT -->
<div class="profile-edit" id="editForm">
    <h2><i class="fa-solid fa-user-pen"></i> Edit Profile</h2>

    <form action="UpdateProfile.jsp" method="post">
        <input type="hidden" name="user_id" value="<%=userId%>">

        <input type="text" name="name" value="<%=name%>" required>
        <input type="email" name="email" value="<%=email%>" required>
        <input type="text" name="password" value="<%=password%>" required>
        <input type="text" name="address" value="<%=address%>" required>
        <input type="text" name="contact" value="<%=contact%>" required>

        <button type="submit">
            <i class="fa-solid fa-check"></i> Save Changes
        </button>

        <button type="button" onclick="hideEdit()" class="cancel-btn">
            Cancel
        </button>
    </form>
</div>

</div>
</div>
</div>

<script>
function showEdit(){
    viewCard.style.display="none";
    editForm.style.display="block";
}
function hideEdit(){
    editForm.style.display="none";
    viewCard.style.display="block";
}
</script>

</body>
</html>