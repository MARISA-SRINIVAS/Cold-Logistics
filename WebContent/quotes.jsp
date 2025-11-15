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
<%@ page import="java.sql.SQLException" %>        
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
Random ran = new Random();
int ss = ran.nextInt(100000);
PrintWriter ou = response.getWriter();
String idd = ""+"CLI-"+session.getAttribute("at")+"";
String ff = request.getParameter("dat");
String a = request.getParameter("cname");
String b = request.getParameter("coemail");
String c = request.getParameter("quotes");
String d = "pending";
String e = "pending";

System.out.println(ss);
System.out.println(idd);
System.out.println(ff);
System.out.println(a);
System.out.println(b);
System.out.println(c);
System.out.println(d);
System.out.println(e);

try {
Connection conn=Dbcon.getconnection();
String qry = "insert into quotes values('"+ss+"','"+idd+"','"+ff+"','"+a+"','"+b+"','"+c+"','"+d+"','"+e+"')";
int ps =Dbcon.getconnection().prepareStatement(qry).executeUpdate();
if(ps>0) {
	ou.print("<html><body><script>alert('Quote Registered Successfully');</script></body></html>");
	RequestDispatcher rs = request.getRequestDispatcher("clientorders.jsp");
	rs.include(request, response); 
}
else {
	ou.print("<html><body><script>alert('Register UnSuccessful');</script></body></html>");	
	RequestDispatcher rs = request.getRequestDispatcher("clientorders.jsp");
	rs.include(request, response); 
}
} catch (SQLException e1) {
	e1.printStackTrace();
}
%>
</body>
</html>