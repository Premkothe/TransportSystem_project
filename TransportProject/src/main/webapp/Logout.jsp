<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    HttpSession sessionObj = request.getSession(false);
    String role = null;

    if(sessionObj != null){
        role = (String) sessionObj.getAttribute("role");
        sessionObj.invalidate();   // destroy session
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logging Out...</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Segoe UI,sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
    overflow:hidden;
}

/* Floating animation background circles */
body::before,
body::after{
    content:"";
    position:absolute;
    width:300px;
    height:300px;
    background:rgba(255,255,255,0.1);
    border-radius:50%;
    animation:float 6s infinite ease-in-out;
}

body::before{
    top:-100px;
    left:-100px;
}

body::after{
    bottom:-120px;
    right:-120px;
    animation-delay:3s;
}

@keyframes float{
    0%,100%{transform:translateY(0);}
    50%{transform:translateY(30px);}
}

/* Glass Card */
.logout-card{
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(15px);
    padding:40px;
    width:350px;
    border-radius:20px;
    text-align:center;
    color:white;
    box-shadow:0 20px 40px rgba(0,0,0,.4);
    animation:slideUp .8s ease;
}

@keyframes slideUp{
    from{
        opacity:0;
        transform:translateY(60px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

.logout-icon{
    font-size:60px;
    margin-bottom:15px;
    animation:rotate 1.5s infinite linear;
}

@keyframes rotate{
    from{transform:rotate(0deg);}
    to{transform:rotate(360deg);}
}

.countdown{
    font-size:22px;
    margin-top:15px;
    font-weight:bold;
    color:#00ffcc;
}

.progress-bar{
    margin-top:15px;
    width:100%;
    height:6px;
    background:rgba(255,255,255,0.3);
    border-radius:5px;
    overflow:hidden;
}

.progress{
    height:100%;
    width:100%;
    background:#00ffcc;
    animation:progressAnim 2s linear forwards;
}

@keyframes progressAnim{
    from{width:100%;}
    to{width:0%;}
}
</style>

<script>
let timeLeft = 2;

function countdown(){
    document.getElementById("timer").innerText = timeLeft;
    timeLeft--;

    if(timeLeft < 0){
        window.location.href="Login.jsp";
    }
}

setInterval(countdown,2000);
</script>

</head>

<body onload="countdown()">

<div class="logout-card">

    <div class="logout-icon">🔒</div>

    <h2>
        <% if("admin".equals(role)){ %>
            Admin Logged Out
        <% } else { %>
            User Logged Out
        <% } %>
    </h2>

    <p>You have successfully logged out.</p>

    <div class="countdown">
        Redirecting in <span id="timer">2</span> sec...
    </div>

    <div class="progress-bar">
        <div class="progress"></div>
    </div>

</div>

</body>
</html>