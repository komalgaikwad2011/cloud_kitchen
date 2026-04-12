<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Admin Panel - Online Food Order System</title>
<style>
body{
    font-family: Arial;
    background-color:#f4f4f4;
}
.header{
    background:#2c3e50;
    color:white;
    padding:15px;
    text-align:center;
}
.menu{
    width:200px;
    background:#34495e;
    height:100vh;
    float:left;
}
.menu a{
    display:block;
    color:white;
    padding:12px;
    text-decoration:none;
}
.menu a:hover{
    background:#1abc9c;
}
.content{
    margin-left:210px;
    padding:20px;
    
}
.box{
    background:white;
    padding:20px;
    margin-bottom:15px;
    border-radius:5px;
  
}
.logout{
    float:right;
    color:white;
}
</style>
</head>

<body>

<div class="header">
    <h2>Admin Panel - Cloud Khichen</h2>
    <a href="first.jsp" class="logout">Logout</a>
</div>

<div class="menu">
    <a href="order.jsp">Orders</a>
    <a href="login_customer.jsp">Login Customers</a>
    <a href="feedback.jsp">Feedback</a>
     <a href="empdetail.jsp">employee details</a>
     <a href="empadd.jsp">add employee</a>
     <a href="delemp.jsp">delete employee</a>
     <a href="empupdate.jsp">update employee salary</a>
</div>


   
    

<div class="content">

    <div class="box">
        <h3>Recent Orders</h3>
        <p>View and update food order status.</p>
    </div>

    <div class="box">
        <h3>Food Management</h3>
        <p>Add, update, or delete food items.</p>
    </div>

</div>

</body>
</html>


</body>
</html>