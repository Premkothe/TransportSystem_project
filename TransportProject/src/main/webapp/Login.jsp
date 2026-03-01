<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | Login</title>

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
    display:flex;
    justify-content:center;
    align-items:center;
    color:#fff;
}

/* 🔹 Glass Card */
.container{
    width:400px;
    padding:35px;
    border-radius:18px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(10px);
    box-shadow:0 20px 40px rgba(0,0,0,0.6);
    animation:fadeUp 0.8s ease;
}

@keyframes fadeUp{
    from{opacity:0;transform:translateY(40px);}
    to{opacity:1;transform:translateY(0);}
}

h2{
    text-align:center;
    margin-bottom:25px;
    color:#ffd166;
}

/* Inputs */
.input-group{
    margin-bottom:15px;
}

label{
    font-size:14px;
    color:#ddd;
}

input, select{
    width:100%;
    padding:12px;
    margin-top:6px;
    border-radius:8px;
    border:none;
    outline:none;
    background:#1e2f38;
    color:#fff;
}

input::placeholder{
    color:#aaa;
}

input:focus, select:focus{
    box-shadow:0 0 8px rgba(255,209,102,0.6);
}

/* Dropdown arrow */
select{
    appearance:none;
    background:#1e2f38 url("data:image/svg+xml;utf8,<svg fill='white' height='24' viewBox='0 0 24 24' width='24' xmlns='http://www.w3.org/2000/svg'><path d='M7 10l5 5 5-5z'/></svg>") no-repeat;
    background-position:right 12px center;
    background-size:18px;
    cursor:pointer;
}

/* Password */
.password-box{
    position:relative;
}
.password-box input{
    padding-right:40px;
}
.toggle{
    position:absolute;
    right:12px;
    top:50%;
    transform:translateY(-50%);
    cursor:pointer;
}

/* Buttons */
button{
    width:100%;
    padding:14px;
    border:none;
    border-radius:10px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
    margin-top:12px;
}

/* Login Button */
.login-btn{
    background:#ffd166;
    color:#000;
}
.login-btn:hover{
    background:#ffbe33;
}

/* Cancel */
.cancel-btn{
    background:#444;
    color:#fff;
}
.cancel-btn:hover{
    background:#666;
}

/* Footer */
.footer{
    text-align:center;
    margin-top:18px;
    font-size:14px;
}
.footer a{
    color:#ffd166;
    font-weight:bold;
    text-decoration:none;
}
.footer a:hover{
    text-decoration:underline;
}

@media(max-width:500px){
    .container{width:90%;}
}
</style>

<script>
function togglePassword(id, el){
    let input=document.getElementById(id);
    if(input.type==="password"){
        input.type="text";
        el.textContent="🙈";
    }else{
        input.type="password";
        el.textContent="👁";
    }
}
</script>

</head>
<body>

<div class="container">
    <h2>🚚 Transport Login</h2>

    <form action="LoginServlet" method="post">

        <div class="input-group">
            <label>User Role</label>
            <select name="role" required>
                <option value="">-- Select Role --</option>
                <option value="admin">Admin</option>
                <option value="user">User</option>
            </select>
        </div>

        <div class="input-group">
            <label>Email</label>
            <input type="email" name="email" placeholder="Enter email" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <div class="password-box">
                <input type="password" id="pass" name="pass" placeholder="Enter password" required>
                <span class="toggle" onclick="togglePassword('pass',this)">👁</span>
            </div>
        </div>

        <button type="submit" class="login-btn">Login</button>
        <button type="reset" class="cancel-btn">Cancel</button>

        <div class="footer">
            New user? <a href="UserRegi.jsp">Register here</a>
        </div>

    </form>
</div>

</body>
</html>