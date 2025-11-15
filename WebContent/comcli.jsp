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
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
PrintWriter ou = response.getWriter();   
String em = request.getParameter("eme");
String pass = request.getParameter("pass");
session.setAttribute("attr",pass);
Connection conn=Dbcon.getconnection();
String qry = "select * from clientlog where coemail='"+em+"'and id='"+pass+"'";
PreparedStatement ps = conn.prepareStatement(qry);;
ResultSet rs = ps.executeQuery();

if(rs.next())  {
	out.print("<head><script>alert('Login Successful');</script></head>");
	RequestDispatcher dd=request.getRequestDispatcher("clientshome.jsp");
	dd.include(request, response);
}else {
	out.print("<head><script>alert('Login Unsuccessful');</script></head>");
	RequestDispatcher dd=request.getRequestDispatcher("logclient.jsp");
	dd.include(request, response);
}
%>
</body>
</html>