<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="databaseconn.Dbcon"%>
<%@ page import="java.io.*"%>
<%@ page import="databaseconn.Dbcon"%>
<%@ page import = "java.sql.Connection" %>
<%@ page import = "java.sql.DriverManager" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.Blob" %>
<%@ page import="java.util.Random" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
PrintWriter ou = response.getWriter();   
String em = request.getParameter("name");
String pass = request.getParameter("password");
String us = "admin";
String pss = "adminpass";

if(em.equalsIgnoreCase(us) && pass.equalsIgnoreCase(pss)) {
	 ou.print("<html><body><script>alert('Admin Login Successful');</script></body></html>");
	 RequestDispatcher rs = request.getRequestDispatcher("adminhome.jsp");
	 rs.include(request, response); 
}else
	{
		ou.print("<html><body><script>alert('Login Unsuccessful');</script></body></html>");
		RequestDispatcher rs = request.getRequestDispatcher("logadmin.jsp");
		rs.include(request, response); 
	}
%>
</body>
</html>