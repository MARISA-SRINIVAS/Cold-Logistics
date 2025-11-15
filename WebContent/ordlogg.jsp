<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.io.*"%>
<%@ page import="databaseconn.Dbcon"%>
<%@ page import = "java.sql.Connection" %>
<%@ page import = "java.sql.DriverManager" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.Blob" %>
<%@ page import="java.util.Random" %>
<%@ page import="java.sql.Connection" %>  
<%@ page import="databaseconn.Dbcon"%>
<%@ page  import="java.sql.*,java.util.*,java.io.*"%>
<%@ page import="java.io.*,java.util.*,javax.mail.*"%>
<%@ page import="javax.mail.internet.*,javax.activation.*"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>   
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body  style="background-image: url('bgh.jpg');">
<%
PrintWriter ou = response.getWriter();   
String pass1 = request.getParameter("pass");
session.setAttribute("ab",pass1);
Connection conn=Dbcon.getconnection();
String qry = "select * from ordpay where ordid='"+pass1+"'";
PreparedStatement ps = conn.prepareStatement(qry);
ResultSet rs = ps.executeQuery();

if(rs.next())  {
	String b = ""+rs.getString(2)+"";
	session.setAttribute("bbb",b);
	ou.print("<head><script>alert('Login Successful');</script></head>");
	RequestDispatcher dd=request.getRequestDispatcher("payments.jsp");
	dd.include(request, response);
}else {
	ou.print("<head><script>alert('Login Unsuccessful');</script></head>");
	RequestDispatcher dd=request.getRequestDispatcher("orstatus.jsp");
	dd.include(request, response);
}
%>
</body>
</html>