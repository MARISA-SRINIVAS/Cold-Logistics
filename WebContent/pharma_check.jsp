<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import = "java.io.*,java.util.*" %>
<%@ page import = "javax.servlet.*,java.text.*" %>
<%@ page import="java.io.*"%>
<%@ page import="databaseconn.Dbcon"%>
<%@ page import = "java.sql.Connection" %>
<%@ page import = "java.sql.DriverManager" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.Blob" %>
<%@ page import="java.util.Random" %>
<%@ page import="java.sql.Connection" %>  
<!DOCTYPE html>
<html>
<head>
<title>Routine Check - Pharmaceutical Products</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-GLhlTQ8iRABdZLl6O3oVMWSktQOp6b7In1Zl3/Jr59b6EGGoI1aFkw7cmDA6j6gD" crossorigin="anonymous">
<meta name="keywords" content="Dragging register form Responsive, Login Form Web Template, Flat Pricing Tables, Flat Drop-Downs, Sign-Up Web Templates, Flat Web Templates, Login Sign-up Responsive Web Template, Smartphone Compatible Web Template, Free Web Designs for Nokia, Samsung, LG, Sony Ericsson, Motorola Web Design" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false); function hideURLbar(){ window.scrollTo(0,1); } </script>

<!-- custom css file -->
<link rel="stylesheet" href="rclient/css/style.css">
<!-- //custom css file -->

<!-- google fonts -->
<link href='//fonts.googleapis.com/css?family=Open+Sans:400,300italic,300,400italic,600,600italic,700,700italic,800,800italic' rel='stylesheet' type='text/css'>
<link href='//fonts.googleapis.com/css?family=Montserrat:400,700' rel='stylesheet' type='text/css'>
<!-- //google fonts -->
		
</head>

<body style="background-image: url('three.jpg');">
<h1>Routine Check</h1>
<%
String a = request.getParameter("id");
String b = request.getParameter("dat");

Connection conn=Dbcon.getconnection();
String qry = "select * from routepharma where ordid='"+a+"' and date='"+b+"'";
PreparedStatement ps = conn.prepareStatement(qry);
ResultSet rs = ps.executeQuery();
%>
<div class="agile-its">
	<h2>Routine Check Report</h2>
	<div class="w3layouts">
		<div class="photos-upload-view">
		<%
		while(rs.next()){
			
		%>
			<form action="foodch.jsp" method="post">
			<div class="ferry ferry-from">
								<label>Order ID : <%=a%></label>
							</div>
			<div class="ferry ferry-from">
								<label>Date : <%=b%></label>
							</div>
							
					<div class="wthree-text">  
						<label class="anim">
						
							<p>1. Are high-risk pharmaceutical products kept at 5°C or below or above 60°C to avoid the temperature danger zone. - <%=rs.getString(3)%> </p>
						</label>
						<br><label class="anim">
						
							<p>2. Are overhead fixtures functioning as desired, to prevent dirt & condensation accumulation. - <%=rs.getString(4)%></p> 
						</label>
						<br><label class="anim">
							
							<p>3. Are all doors, windows and screens sealed firmly to avoid leakages to the outside. - <%=rs.getString(5)%></p> 
						</label>
						<br><label class="anim">
							
							<p>4. Are pharmaceutical items kept away from ready to be consumed products. - <%=rs.getString(6)%></p> 
						</label>
						<br><label class="anim">
							
							<p>5. Are all non-conforming/damaged items moved into marked bins/ areas for appropriate disposal. - <%=rs.getString(7)%></p> 
						</label>
						<br><label class="anim">
							
							<p>6. Is there any flaking of paint on any of the above. - <%=rs.getString(8)%></p> 
						</label>
						<br><label class="anim"> 
							
							<p>7. Is there any evidence of rodents or other infestation. - <%=rs.getString(9)%></p> 
						</label>
						<br><label class="anim">
							
							<p>8. Is proper stock rotation being practiced in the facility. - <%=rs.getString(10)%></p> 
						</label>
						<br><label class="anim">
							
							<p>9. In areas where open products are processed or stored, are any insect-expelled type of fly-killing devices used. - <%=rs.getString(11)%></p> 
						</label>
						<br><label class="anim">
							
							<p>10. Is there a system in place to trace and recall items if necessary. - <%=rs.getString(12)%></p> 
						</label>
						
						<div class="clear"> </div>	
							<%
		}
							%>
					</div>
					<center><br><a href="pharmareport.jsp" class="btn btn-success">Go Back</a></center>
			</form>
						
		</div>
		<div class="clear"></div>
	</div>
</div>
<div class="footer">
	<p> </p>
</div>

<!-- js files -->
<script src="rclient/js/filedrag.js"></script>
<script type="text/javascript" src="rclient/js/jquery.min.js"></script>
<!-- //js files -->

</body>
</html>