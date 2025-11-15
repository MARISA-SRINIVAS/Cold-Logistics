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
PrintWriter ou = response.getWriter();
String aa = request.getParameter("a");
String bb = request.getParameter("b");
String cc = request.getParameter("c");
String dd = request.getParameter("d");
String ee = request.getParameter("e");
String ff = request.getParameter("f");
String gg = request.getParameter("g");
String hh = request.getParameter("h");
String ii = request.getParameter("i");
String jj = request.getParameter("j");

String cid = ""+session.getAttribute("id")+"";
String cdate = ""+session.getAttribute("date")+"";

System.out.println(aa);
System.out.println(bb);
System.out.println(cc);
System.out.println(dd);
System.out.println(ee);
System.out.println(ff);
System.out.println(gg);
System.out.println(hh);
System.out.println(ii);
System.out.println(jj);
System.out.println(cid);
System.out.println(cdate);



try {
Connection conn=Dbcon.getconnection();
String qry = "insert into routepharma values('"+cid+"','"+cdate+"','"+aa+"','"+bb+"','"+cc+"','"+dd+"','"+ee+"','"+ff+"','"+gg+"','"+hh+"','"+ii+"','"+jj+"')";
int ps =Dbcon.getconnection().prepareStatement(qry).executeUpdate();

if(ps>0) {
	ou.print("<html><body><script>alert('Routine Check Updated Successfully');</script></body></html>");
	RequestDispatcher rs = request.getRequestDispatcher("pharmaroutine.jsp");
	rs.include(request, response); 
}

else {
	ou.print("<html><body><script>alert('Routine check unsuccessful');</script></body></html>");	
	RequestDispatcher rs = request.getRequestDispatcher("routepharma.jsp");
	rs.include(request, response); 
}

} catch (SQLException e1) {
	e1.printStackTrace();
}

%>
</body>
</html>