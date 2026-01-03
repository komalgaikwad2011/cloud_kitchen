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
}</style>
<body style="background-image:url('images/photo2.jpeg');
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

<fieldset style=background-color:grey>
<form action="contact.jsp" style="text-align:center">
<h1 style=text-align:center>Contact us</h1>
<h3>Get in touch</h3>
phone +91 9511289033<br>
Email:komalgaikawad5625@gmail.com<br>
Location:Ahilyanagar,Maharashtra<br>
Time:Mon-Sun,9 AM-6 PM<br>
<h3>Send a Message</h3>
<input type="text"name="name"placeholder="Your name"><br><br>
<input type="email"name="email"placeholder="Your Email"><br><br>
<input type="text"name="message"placeholder="Your Message"><br><br>
<input type="submit"value="send"style=background-color:blue><br><br>
</form>
</fieldset>

<%
String name=request.getParameter("name");
String email=request.getParameter("email");
String message=request.getParameter("message");

if(name!=null&&email!=null&&message!=null)
	{
	if(!name.isEmpty()&&!email.isEmpty()&&!message.isEmpty())
	{
		try
		{
			
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/login_details","root","");
			PreparedStatement pmt;

		String q2="insert into contact_detail values(?,?,?)";
		pmt=con.prepareStatement(q2);
		pmt.setString(1,name);
		pmt.setString(2,email);
		pmt.setString(3,message);
		pmt.executeUpdate();
		con.close();
		out.println("<script>alert('feedback send  successfuly');</script>");

		}catch(Exception e)
		{
		out.println(e);
		}
	}
	else if(name.isEmpty()||email.isEmpty()&&message.isEmpty())
		{
		out.println("<script>alert('enter all information');</script>");
		}
	}
	
%>
</body>
</html>