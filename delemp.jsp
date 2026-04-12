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
<form action="delemp.jsp"method="post">
Enter employee id to delete<input type="text"name="id"><br><br>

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
	String id=request.getParameter("id");
	if(id!=null)
	{
	out.println("<script>alert('employee delete sucessfully');</script>");
	
	String q="delete from add_emp where id=?";
	pmt=con.prepareStatement(q);
	pmt.setString(1,id);
	pmt.executeUpdate();
	}
     }catch(Exception e)
      {
         out.println(e);
       }
%>	


</body>
</html>