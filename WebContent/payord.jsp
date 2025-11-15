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
<%@ page import="java.util.UUID" %> 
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
<body>

<%
String a = request.getParameter("cardnum");
String b = request.getParameter("dat");
String c = request.getParameter("cvv");
String d = request.getParameter("cardnam");
String e = ""+session.getAttribute("at")+"";
String uniqueID = UUID.randomUUID().toString();
String acc = "Payment Done";
Connection conn=Dbcon.getconnection();
String qry = "update ordpay set name='"+d+"',cnum='"+a+"',date='"+b+"',transaction='"+uniqueID+"',status='"+acc+"' where ordid='"+e+"'";
PreparedStatement ps = conn.prepareStatement(qry);
int i = ps.executeUpdate();

if(i>0)
{
	out.print("<html><body><script>alert('Payment Successfull');</script></body></html>");
	RequestDispatcher rs = request.getRequestDispatcher("orstatus.jsp");
	rs.include(request, response); 
}
else
{
	out.print("<html><body><script>alert('Payment Unsuccessful');</script></body></html>");	
	RequestDispatcher rs = request.getRequestDispatcher("orstatus.jsp");
	rs.include(request, response); 
}

%>
</body>
</html>