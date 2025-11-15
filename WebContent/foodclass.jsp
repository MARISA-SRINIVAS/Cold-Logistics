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
String a = request.getParameter("id");
String b = request.getParameter("comm");
String c = request.getParameter("csub");
String d = request.getParameter("quan");
String e = request.getParameter("weigh");
String f = request.getParameter("class");

String kk1 = request.getParameter("shelf");
String kk2 = request.getParameter("lin");
String kk3 = request.getParameter("lout");

String g = "Classified";

System.out.println(a);
System.out.println(b);
System.out.println(c);
System.out.println(d);
System.out.println(e);
System.out.println(f);

Connection conn=Dbcon.getconnection();
String qry = "insert into foodproducts values('"+a+"','"+b+"','"+c+"','"+d+"','"+e+"','"+kk1+"','"+kk2+"','"+kk3+"','"+g+"')";
PreparedStatement ps = conn.prepareStatement(qry);
int ss = ps.executeUpdate();

String qry1 = "delete from otherpro where commodity='"+b+"' and id='"+a+"'";
PreparedStatement ps1 = conn.prepareStatement(qry1);
int ss1 = ps1.executeUpdate();



if(ss>0) {
	
	 ou.print("<html><body><script>alert('Order Product Classified');</script></body></html>");
	 RequestDispatcher rs = request.getRequestDispatcher("classview.jsp");
	 rs.include(request, response);
	 
} else {
	
	 ou.print("<html><body><script>alert('Classification Unsuccessful');</script></body></html>");
	 RequestDispatcher rs = request.getRequestDispatcher("classview.jsp");
	 rs.include(request, response);
	 
}
%>
</body>
</html>