<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
.navbar
{
display:flex;
align-items:center;
justify-content:space-around;
padding:10px;
background:#34495e;
}
.navbar a{
    display:block;
    color:white;
    padding:12px;
    text-decoration:none;
}
.navbar a:hover{
    background:#1abc9c;
}
</style>
<body style="background-image:url('images/photo23.avif');
background-size:cover;
background-position:center;
background-repeat:no-repeat;
padding:0;
margin:0;
height:100vh;">

<div class="navbar">
<a href="admin.jsp">admin pannel</a>
<a href="first.jsp">home</a>
<a href="menu.jsp">menu</a>
<a href="login.jsp">login</a>
<a href="contact.jsp">contact</a>
</div>
<h1 style="text-align:center;text-color:black;font-family:comic sans ms;margin-top:300px;">WELCOME TO MY KITCHEN DIARY</h1>
<p style="text-align:center;">Fresh,fast,and full of flavor....!</p>
</body>
</html>