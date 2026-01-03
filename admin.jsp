<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body style="background-image:url('images/photo3.jpeg');
background-size:cover;
background-position:center;
background-repeat:no-repeat;
padding:0;
margin:0;
height:100vh;">
<fieldset style=background-color:grey;padding:20px;text-align:center;margin-top:100px;margin-left:200px;margin-right:200px;margin:-bottom:40px;>

<form method="post">
<input type="text"name="username"placeholder="username"><br><br>
<input type="password"name="pass"placeholder="password"><br><br><br>
<input type="submit"value="login"style="background-color:green">
<%
	String name=request.getParameter("username");
	String pass=request.getParameter("pass");
	if(name!=null&&pass!=null)
	{
		if(name.equals("komal")&&pass.equals("2011"))
		{
			response.sendRedirect("admin_pannel.jsp");
		}
	   else
	    {
		   out.println("<script>alert('enter valid username and pass');</script>");
	    }
	}
%>
</form>
</fieldset>


</body>
</html>