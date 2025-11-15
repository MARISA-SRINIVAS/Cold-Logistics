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

String a = request.getParameter("cname");
String b = request.getParameter("hname");
String c = request.getParameter("addre");
String d = request.getParameter("state");
String e = request.getParameter("coname");
String f = request.getParameter("cophone");
String g = request.getParameter("coemail");
String h = "pending";

System.out.println(a);
System.out.println(b);
System.out.println(c);
System.out.println(d);
System.out.println(e);
System.out.println(f);
System.out.println(g);

try {
Connection conn=Dbcon.getconnection();
String qry = "insert into clientlog values('"+ss+"','"+a+"','"+b+"','"+c+"','"+d+"','"+e+"','"+f+"','"+g+"','"+h+"')";
int ps =Dbcon.getconnection().prepareStatement(qry).executeUpdate();

if(ps>0) {
	ou.print("<html><body><script>alert('Registered Successfully');</script></body></html>");
	RequestDispatcher rs = request.getRequestDispatcher("clientsLR.html");
	rs.include(request, response); 
}

else {
	ou.print("<html><body><script>alert('Register UnSuccessful');</script></body></html>");	
	RequestDispatcher rs = request.getRequestDispatcher("regclient.jsp");
	rs.include(request, response); 
}

} catch (SQLException e1) {
	e1.printStackTrace();
}

%>
</body>
</html>