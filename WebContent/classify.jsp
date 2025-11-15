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
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="tcss/fonts/icomoon/style.css">
    <link rel="stylesheet" href="tcss/css/owl.carousel.min.css">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="tcss/css/bootstrap.min.css">
    <!-- Style -->
    <link rel="stylesheet" href="tcss/css/style.css">
    
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%

String a = ""+session.getAttribute("idd")+"";
Connection conn=Dbcon.getconnection();
String qry = "select * from cliorders where id='"+a+"'";
PreparedStatement ps = conn.prepareStatement(qry);
ResultSet rs = ps.executeQuery();

while(rs.next()){
	
	String ok=""+rs.getString(6)+"";
	String ok1=""+rs.getString(5)+"";
	String ok2=""+rs.getString(7)+"";
	String ok3=""+rs.getString(8)+"";
	String ok4=""+rs.getString(9)+"";
	String ok5=""+rs.getString(10)+"";
	String ok6=""+rs.getString(11)+"";
	String kk = "Classified";
	String kk1 = "Not Classified";
	
	if(ok.equalsIgnoreCase("Agriculture")||ok.equalsIgnoreCase("Vegetables")||ok.equalsIgnoreCase("Fungi")||ok.equalsIgnoreCase("Fruits")||ok.equalsIgnoreCase("Seeds")||ok.equalsIgnoreCase("Spices")||ok.equalsIgnoreCase("Dairy Products")||ok.equalsIgnoreCase("Animal Products")||ok.equalsIgnoreCase("Nuts")||ok.equalsIgnoreCase("ProcessedFood")||ok.equalsIgnoreCase("Beverages")){
		
		String qry1 = "insert into foodproducts values('"+a+"','"+ok1+"','"+ok+"','"+ok2+"','"+ok3+"','"+ok4+"','"+ok5+"','"+ok6+"','"+kk+"')";
		PreparedStatement ps1 = conn.prepareStatement(qry1);
		int aa = ps1.executeUpdate();
	}
	else if(ok.equalsIgnoreCase("Vaccines")||ok.equalsIgnoreCase("Tablets")||ok.equalsIgnoreCase("Antibiotics")||ok.equalsIgnoreCase("Antiseptic")||ok.equalsIgnoreCase("Biologics")||ok.equalsIgnoreCase("Sterile")||ok.equalsIgnoreCase("Antitoxin")||ok.equalsIgnoreCase("Antigen")) {
		
		String qry2 = "insert into pharmaproducts values('"+a+"','"+ok1+"','"+ok+"','"+ok2+"','"+ok3+"','"+ok4+"','"+ok5+"','"+ok6+"','"+kk+"')";
		PreparedStatement ps2 = conn.prepareStatement(qry2);
		int bb = ps2.executeUpdate();	
	} 
	else if(ok.equalsIgnoreCase("Organic")||ok.equalsIgnoreCase("Inorganic")||ok.equalsIgnoreCase("Flammable")||ok.equalsIgnoreCase("Powder")||ok.equalsIgnoreCase("Toxic")||ok.equalsIgnoreCase("Radioactive")||ok.equalsIgnoreCase("Refrigeration")||ok.equalsIgnoreCase("Household")) {
		
		String qry3 = "insert into chemproducts values('"+a+"','"+ok1+"','"+ok+"','"+ok2+"','"+ok3+"','"+ok4+"','"+ok5+"','"+ok6+"','"+kk+"')";
		PreparedStatement ps3 = conn.prepareStatement(qry3);
		int cc = ps3.executeUpdate();
	} 
	else{
		String qrylast = "insert into otherpro values('"+a+"','"+ok1+"','"+ok+"','"+ok2+"','"+ok3+"','"+ok4+"','"+ok5+"','"+ok6+"','"+kk1+"')";
		PreparedStatement pslast = conn.prepareStatement(qrylast);
		int zz = pslast.executeUpdate();
	}
}

PrintWriter ou = response.getWriter();   
String c = "Order Classified";
String q = "update classtatus set status='"+c+"' where id='"+a+"'";
PreparedStatement psv = conn.prepareStatement(q);
int gh = psv.executeUpdate();

String jj = "Products Not Sent to Storage";
String nm = "insert into sentstatus values('"+a+"','"+jj+"')";
PreparedStatement psb = conn.prepareStatement(nm);
int gh1 = psb.executeUpdate();

if(gh>0){
	
	 ou.print("<html><body><script>alert('Order Classified Successfully');</script></body></html>");
	 RequestDispatcher rss = request.getRequestDispatcher("comvieword.jsp");
	 rss.include(request, response); 
}
else {
	
	 ou.print("<html><body><script>alert('Order Classification Unsuccessful');</script></body></html>");
	 RequestDispatcher rss = request.getRequestDispatcher("comvieword.jsp");
	 rss.include(request, response); 
}

%>
</body>
</html>