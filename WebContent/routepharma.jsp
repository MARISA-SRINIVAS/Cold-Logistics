<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import = "java.io.*,java.util.*" %>
<%@ page import = "javax.servlet.*,java.text.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Routine Check - Food Products</title>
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
Date dNow = new Date( );
SimpleDateFormat ft = new SimpleDateFormat ("E dd.MM.yyyy 'at' hh:mm:ss a");
String hj = ""+ft.format(dNow)+"";
session.setAttribute("id",a);
session.setAttribute("date",hj);
%>
<div class="agile-its">
	<h2>Check details if done</h2>
	<div class="w3layouts">
		<div class="photos-upload-view">
			<form action="pharmach.jsp" method="post">
			<div class="ferry ferry-from">
								<label>Order ID : <%=a%></label>
							</div>
			<div class="ferry ferry-from">
								<label>Date : <%=hj%></label>
							</div>
							
					<div class="wthree-text">  
						<label class="anim">
							<input type="checkbox" name="a" class="checkbox" value="checked">
							<p>1. Are high-risk pharma products kept at 5°C or below or above 60°C to avoid the temperature danger zone.</p> 
						</label>
						<br><label class="anim">
							<input type="checkbox" name="b" class="checkbox" value="checked">
							<p>2. Are overhead fixtures functioning as desired, to prevent dirt & condensation accumulation.</p> 
						</label>
						<br><label class="anim">
							<input type="checkbox" name="c" class="checkbox" value="checked">
							<p>3. Are all doors, windows and screens sealed firmly to avoid leakages to the outside.</p> 
						</label>
						<br><label class="anim">
							<input type="checkbox" name="d" class="checkbox" value="checked">
							<p>4. Are pharmaceutical items kept away from ready to be consumed products.</p> 
						</label>
						<br><label class="anim">
							<input type="checkbox" name="e" class="checkbox" value="checked">
							<p>5. Are all non-conforming/damaged items moved into marked bins/ areas for appropriate disposal.</p> 
						</label>
						<br><label class="anim">
							<input type="checkbox" name="f" class="checkbox" value="checked">
							<p>6. Is there any flaking of paint on any of the above.</p> 
						</label>
						<br><label class="anim"> 
							<input type="checkbox" name="g" class="checkbox" value="checked">
							<p>7. Is there any evidence of rodents or other infestation.</p> 
						</label>
						<br><label class="anim">
							<input type="checkbox" name="h" class="checkbox" value="checked">
							<p>8. Is proper stock rotation being practiced in the facility.</p> 
						</label>
						<br><label class="anim">
							<input type="checkbox" name="i" class="checkbox" value="checked">
							<p>9. In areas where open products are processed or stored, are any insect-expelled type of fly-killing devices used.</p> 
						</label>
						<br><label class="anim">
							<input type="checkbox" name="j" class="checkbox" value="checked">
							<p>10. Is there a system in place to trace and recall items if necessary.</p> 
						</label>
						
						<div class="clear"> </div>
							
							
					</div>
					<br><input style="margin-left: 45px;" type="submit" name="submit" value="Submit"> 
					<center><br><a href="pharmaroutine.jsp" class="btn btn-success">Go Back</a></center>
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