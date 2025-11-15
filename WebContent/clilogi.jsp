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
<%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body style="background-image: url('bgh.jpg');">
<%
PrintWriter ou = response.getWriter();
String a = request.getParameter("eme");
String b = request.getParameter("pass");
session.setAttribute("quotenum",b);
try {
	Connection conn=Dbcon.getconnection();
	String qry = "select * from quotes where coemail='"+a+"'and id='"+b+"'";
	PreparedStatement ps = conn.prepareStatement(qry);
	ResultSet rs = ps.executeQuery();
	if(rs.next())  {
		session.setAttribute("clientid",rs.getString(2));
		session.setAttribute("cname",rs.getString(4));
		ou.print("<head><script>alert('Login Successful');</script></head>");
		RequestDispatcher dd=request.getRequestDispatcher("cliorders.jsp");
		dd.include(request, response);
	}else {
		ou.print("<head><script>alert('Login Unsuccessful');</script></head>");
		RequestDispatcher dd=request.getRequestDispatcher("clilogg.jsp");
		dd.include(request, response);
	}
	
} catch (SQLException e1) {
	e1.printStackTrace();
}
%>
</body>
</html>