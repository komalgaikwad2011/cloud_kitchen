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
<form action="empupdate.jsp"method="post">
Enter employee id<input type="text"name="id"><br><br>
Enter employee salary to update<input type="text"name="sal"><br><br>

<input type="submit"value="save"style="background-color:green">
<input type="reset"value="clear"style="background-color:green">
</form>
</fieldset>
<%
	try
	{
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/login_details","root","");
	PreparedStatement pmt;
	String sal=request.getParameter("sal");
	String id=request.getParameter("id");
	if(id!=null&&sal!=null)
	{
	out.println("<script>alert('employee details update sucessfully');</script>");
	
	String q="update add_emp set sal=? where id=?";
	pmt=con.prepareStatement(q);
	pmt.setString(1,sal);
	pmt.setString(2,id);
	pmt.executeUpdate();
	}
     }catch(Exception e)
      {
         out.println(e);
       }
%>	


</body>
</html>