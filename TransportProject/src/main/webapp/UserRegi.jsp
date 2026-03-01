<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transport System | User Registration</title>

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

/* Glass Container */
.container{
    width:420px;
    padding:35px;
    border-radius:18px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(12px);
    box-shadow:0 20px 40px rgba(0,0,0,.6);
    animation:fadeUp .8s ease;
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

.input-group label{
    font-size:14px;
    color:#ddd;
}

.input-group input,
.input-group textarea{
    width:100%;
    padding:12px;
    margin-top:6px;
    border-radius:8px;
    border:none;
    outline:none;
    background:#1e2f38;
    color:#fff;
}

.input-group input::placeholder,
.input-group textarea::placeholder{
    color:#aaa;
}

.input-group input:focus,
.input-group textarea:focus{
    box-shadow:0 0 8px rgba(255,209,102,.6);
}

textarea{
    resize:none;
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
    font-size:18px;
    user-select:none;
}

/* Button */
button{
    width:100%;
    padding:14px;
    background:#ffd166;
    color:#000;
    border:none;
    border-radius:10px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
    margin-top:12px;
    transition:.3s;
}

button:hover{
    background:#ffbe33;
}

/* Responsive */
@media(max-width:500px){
    .container{width:90%;}
}
</style>

<script>
function validateForm(){
    let pass=document.getElementById("password").value;
    let cpass=document.getElementById("cpassword").value;

    if(pass!==cpass){
        alert("❌ Passwords do not match");
        return false;
    }
    return true;
}

function togglePassword(id,el){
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
    <h2>🚚 User Registration</h2>

    <form action="UserRegiServlet" method="post" onsubmit="return validateForm()">

        <div class="input-group">
            <label>Full Name</label>
            <input type="text" name="name" placeholder="Enter full name" required>
        </div>

        <div class="input-group">
            <label>Email (Username)</label>
            <input type="email" name="email" placeholder="Enter email" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <div class="password-box">
                <input type="password" id="password" name="password" placeholder="Enter password" required>
                <span class="toggle" onclick="togglePassword('password',this)">👁</span>
            </div>
        </div>

        <div class="input-group">
            <label>Confirm Password</label>
            <div class="password-box">
                <input type="password" id="cpassword" name="cpassword" placeholder="Confirm password" required>
                <span class="toggle" onclick="togglePassword('cpassword',this)">👁</span>
            </div>
        </div>

        <div class="input-group">
            <label>Address</label>
            <textarea name="address" rows="3" placeholder="Enter address" required></textarea>
        </div>

        <div class="input-group">
            <label>Contact Number</label>
            <input type="tel" name="contact" pattern="[0-9]{10}" placeholder="10 digit number" required>
        </div>

        <button type="submit">Register</button>

    </form>
</div>

</body>
</html>