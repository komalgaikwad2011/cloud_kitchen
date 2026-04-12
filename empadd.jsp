<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<body style="background-image:url('images/photo3.jpeg');
background-size:cover;
background-position:center;
background-repeat:no-repeat;
padding:0;
margin:0;
height:100vh;">



<fieldset style=background-color:grey;padding:20px;text-align:center;margin-top:100px;margin-left:100px;margin-right:100px;margin:-bottom:40px;>
<form action="empadd.jsp"method="post">
Enter employee id<input type="text"name="id"><br><br>
Enter employee name<input type="text"name="name"><br><br>
Enter employee address<input type="text"name="addr"><br><br>
Enter employee email<input type="email"name="email"><br><br>
Enter employee salary<input type="text"name="sal"><br><br>
<input type="submit"value="save"style="background-color:green">
<input type="reset"value="clear"style="background-color:green">
</form>
</fieldset>
<%
String id=request.getParameter("id");
String name=request.getParameter("name");
String addr=request.getParameter("addr");
String email=request.getParameter("email");
String sal=request.getParameter("sal");
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/login_details","root","");
PreparedStatement pmt;
	if(name!=null&&sal!=null)
	{
	if(!name.isEmpty()&&!sal.isEmpty())
	{
		out.println("<script>alert('employee details save sucessfully');</script>");
		String q1="insert into add_emp values(?,?,?,?,?)";
		pmt=con.prepareStatement(q1);
		pmt.setString(1,id);
		pmt.setString(2,name);
		pmt.setString(3,addr);
		pmt.setString(4,email);
		pmt.setString(5,sal);
		pmt.executeUpdate();
	}
	else if(name.isEmpty()||sal.isEmpty())
	{
	out.println("<script>alert('employee details fails to save');</script>");
	}
	}
%>
</body>
</html>