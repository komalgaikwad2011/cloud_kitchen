<%@ page import="java.sql.*" %>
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
<body style="background-image:url('images/photo3.jpeg');
background-size:cover;
background-position:center;
background-repeat:no-repeat;
padding:0;
margin:0;
height:100vh;">
<div class="navbar">
<a href="first.jsp">home</a>
<a href="menu.jsp">menu</a>
<a href="login.jsp">login</a>
<a href="contact.jsp">contact</a>
</div>


<fieldset style=background-color:grey;padding:20px;text-align:center;margin-top:100px;margin-left:100px;margin-right:100px;margin:-bottom:40px;>
<form action="login.jsp"method="post">
Enter username<input type="text"name="name"><br><br>
Enter password<input type="password"name="pass"><br><br>
<input type="submit"value="login"style="background-color:green">
<input type="reset"value="clear"style="background-color:green">
</form>
</fieldset>
<%
String name=request.getParameter("name");
String pass=request.getParameter("pass");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/login_details","root","");
PreparedStatement pmt;
	if(name!=null&&pass!=null)
	{
	if(!name.isEmpty()&&!pass.isEmpty())
	{
		out.println("<script>alert('login successfull');</script>");
		String q1="insert into login_detail values(?,?)";
		pmt=con.prepareStatement(q1);
		pmt.setString(1,name);
		pmt.setString(2,pass);
		pmt.executeUpdate();
	}
	else if(name.isEmpty()||pass.isEmpty())
	{
	out.println("<script>alert('enter valid username and pass');</script>");
	}
	}
%>
</body>
</html>