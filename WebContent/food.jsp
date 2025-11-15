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
System.out.println(a);

Connection conn=Dbcon.getconnection();
String qry ="select * from foodproducts where id='"+a+"'";
PreparedStatement ps = conn.prepareStatement(qry);
ResultSet rs = ps.executeQuery();
rs.first();

while(rs.next()){
	
	String k1 = ""+rs.getString(1)+"";
	String k2 = ""+rs.getString(2)+"";
	String k3 = ""+rs.getString(3)+"";
	String k4 = ""+rs.getString(4)+"";
	String k5 = ""+rs.getString(5)+"";
	
	String kk1 = ""+rs.getString(6)+"";
	String kk2 = ""+rs.getString(7)+"";
	String kk3 = ""+rs.getString(8)+"";
	
	String k6 = "null";
	String k7 = "null";
	String k8 = "null";
	String qry1 = "insert into food values('"+k1+"','"+k2+"','"+k3+"','"+k4+"','"+k5+"','"+kk1+"','"+kk2+"','"+kk3+"','"+k6+"','"+k7+"','"+k8+"')";
	PreparedStatement ps1 = conn.prepareStatement(qry1);
	int ss = ps1.executeUpdate();
	
}
    String qry2 = "delete from foodproducts where id='"+a+"'";
    PreparedStatement ps2 = conn.prepareStatement(qry2);
    int ss1 = ps2.executeUpdate();
    
    String k9 = "Product not Classified";
    String qry3 = "insert into food1 values('"+a+"','"+k9+"')";
    PreparedStatement ps3 = conn.prepareStatement(qry3);
    int ss2 = ps3.executeUpdate();
    
    String qry4 ="select * from pharmaproducts where id='"+a+"'";
    PreparedStatement ps4 = conn.prepareStatement(qry4);
    ResultSet rs1 = ps4.executeQuery();
    
    String qry5 ="select * from chemproducts where id='"+a+"'";
    PreparedStatement ps5 = conn.prepareStatement(qry5);
    ResultSet rs2 = ps5.executeQuery();
    
    if(rs.next()==false && rs1.next()==false && rs2.next()==false){
    	
    	String hh = "Products Classified";
    	String qq ="update sentstatus set status='"+hh+"'";
        PreparedStatement ppq = conn.prepareStatement(qq);
        int rss = ppq.executeUpdate();
        
        if(rss>0){
        	
          	 ou.print("<html><body><script>alert('Order products sent to Food Storage');</script></body></html>");
          	 RequestDispatcher rsv = request.getRequestDispatcher("t1.jsp");
          	 rsv.include(request, response); 
          	 
          } else {
          	
          	ou.print("<html><body><script>alert('Order products not sent');</script></body></html>");
         	    RequestDispatcher rsv = request.getRequestDispatcher("t1.jsp");
         	    rsv.include(request, response); 	
         	    
          } 
    	
    } else {
    
    
    if(ss1>0){
    	
    	 ou.print("<html><body><script>alert('Order products sent to food storage');</script></body></html>");
    	 RequestDispatcher rss = request.getRequestDispatcher("t1.jsp");
    	 rss.include(request, response); 	
    	 
    }else {
    	
    	ou.print("<html><body><script>alert('Order products not sent');</script></body></html>");
   	    RequestDispatcher rss = request.getRequestDispatcher("t1.jsp");
   	    rss.include(request, response); 
   	    
    } 
    
    }
    
%>
</body>
</html>