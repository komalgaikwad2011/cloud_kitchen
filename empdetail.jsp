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


<style>
table
{
margin-left:auto;
margin-right:auto;
text-align:center;
background-color:white;
width:80%;
}
body
{
background-color:pink;
}
</style>
<body>
<h1 align="center">Employee  Information</h1>
<table border="1">
<tr>
<th>ID</th>
<th>name</th>
<th>addr</th>
<th>email</th>
<th>sal</th>
</tr>
<%
	try
	{
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/login_details","root","");
	PreparedStatement pmt;
	String q="select * from add_emp";
	pmt=con.prepareStatement(q);
	ResultSet rs=pmt.executeQuery();
	
	while(rs.next())
	{
		%>
	<tr>
		<td><%= rs.getString("id")%></td>
		<td><%= rs.getString("name")%></td>
		<td><%= rs.getString("addr")%></td>
		<td><%= rs.getString("email")%></td>
		<td><%= rs.getString("sal")%></td>

	</tr>
	<%
	}
	}catch(Exception e)
			{
		out.println(e);
			}
	%>	
</table>
</body>
</html>