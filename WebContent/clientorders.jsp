<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>  
<%@ page import = "java.io.*,java.util.*" %>
<%@ page import = "javax.servlet.*,java.text.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Quotes - Clients</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="keywords" content="Dragging register form Responsive, Login Form Web Template, Flat Pricing Tables, Flat Drop-Downs, Sign-Up Web Templates, Flat Web Templates, Login Sign-up Responsive Web Template, Smartphone Compatible Web Template, Free Web Designs for Nokia, Samsung, LG, Sony Ericsson, Motorola Web Design" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false); function hideURLbar(){ window.scrollTo(0,1); } </script>

<!-- custom css file -->
<link rel="stylesheet" href="rclient/css/style.css">
<!-- //custom css file -->
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<!-- google fonts -->
<link href='//fonts.googleapis.com/css?family=Open+Sans:400,300italic,300,400italic,600,600italic,700,700italic,800,800italic' rel='stylesheet' type='text/css'>
<link href='//fonts.googleapis.com/css?family=Montserrat:400,700' rel='stylesheet' type='text/css'>
<!-- //google fonts -->
		
</head>

<body>
<br>
<h1>Make a Quote</h1>
<div class="agile-its">
	<h2>Enter Details</h2>
	<div class="w3layouts">
		<div class="photos-upload-view">
			<form action="quotes.jsp" method="post">
			 <%
               Date dNow = new Date( );
	           SimpleDateFormat ft = new SimpleDateFormat ("E dd.MM.yyyy 'at' hh:mm:ss a");
	           String hj = ""+ft.format(dNow)+"";
               String nn = ""+session.getAttribute("at")+""; 
	           session.setAttribute("ar",nn); 
	         %>
					<div class="agileinfo">
					</div>
					<input type="hidden" name="dat" value="<%=hj%>">
					<input type="hidden" name="cid" value="<%=nn%>">
						<div class="agileinfo-row">
						    <div class="ferry ferry-from">
								<label>Client ID : <%="CLI-"+nn%></label>
							</div>
							<div class="ferry ferry-from">
								<label>Date : <%=hj%></label>
							</div>
							<div class="ferry ferry-from">
								<br><label>Company Name</label>
								<input type="text" name="cname" placeholder="Enter Company Name" required="">
							</div>
							<div class="ferry ferry-from">
								<label>Contact Person's Email</label>
								<input type="email" name="coemail" placeholder="Enter Contact Person's Email" required="">
							</div>
							<div class="ferry ferry-from">
								<label>Enter details about your Products</label><br>
								<textarea placeholder="Enter Quote Details" name="quotes" type="text" rows="10" cols="55" minlength="5" maxlength="500" required=""></textarea>
							</div>
							<div class="clear"></div>
						</div>
					<div class="wthree-text">  
						<label class="anim">
						</label>
						<br><div class="wthreesubmitaits">
							<input style="margin-left: 130px;" type="submit" name="submit" value="Register">
						</div>  
						<div class="clear"> </div>
					</div>
					<a href="cliquotes.jsp" style="margin-left: 176px;" class ="btn btn-outline-success">Go Back</a>
			</form>
						
		</div>
		<div class="clear"></div>
	</div>
</div>
<div class="footer">
	<p><a href=""></a></p>
</div>

<!-- js files -->
<script src="rclient/js/filedrag.js"></script>
<script type="text/javascript" src="rclient/js/jquery.min.js"></script>
<!-- //js files -->

</body>
</html>