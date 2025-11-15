<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Pharmaceutical Manager Regsitration</title>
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

<body style="background-image: url('three.jpg');">
<br>
<h1>Pharmaceutical Manager Registration</h1>
<div class="agile-its">
	<h2>Register details here</h2>
	<div class="w3layouts">
		<div class="photos-upload-view">
			<form action="regphar.jsp" method="post">
					<div class="agileinfo">
					</div>
								<div class="agileinfo-row">
							<div class="ferry ferry-from">
								<label>Full Name</label>
								<input type="text" name="fnam" placeholder="Enter Full Name" required="">
							</div>
							<div class="ferry ferry-from">
								<label>ID Number</label>
								<input type="text" name="idnu" placeholder="Enter Full Name" required="">
							</div>
							<div class="ferry ferry-from">
								<label>Email</label>
								<input type="email" name="eme" placeholder="Enter Email" required="">
							</div>
							<div class="ferry ferry-from">
								<label>Date of Joining the Company</label><br>
								<input type="date" name="do" required="">
							</div>
							<div class="ferry ferry-from">
								<br><label>Job Type</label>
								<input type="text" name="jtyp" placeholder="Enter Job Type" required="">
							</div>
							<div class="ferry ferry-from">
								<label>Address</label><br>
								<textarea placeholder="Enter Your Address" name="addre" type="text" rows="10" cols="55" minlength="5" maxlength="500" required=""></textarea>
							</div>
							<div class="clear"></div>
						</div>
					<div class="wthree-text">  
						<label class="anim">
						</label>
						<div class="wthreesubmitaits">
							<br><input style="margin-left: 130px;" type="submit" name="submit" value="Register">
						</div>  
						<div class="clear"> </div>
					</div>
					<a href="pharmaceuticalsLR.html" style="margin-left: 177px;" class ="btn btn-outline-success">Go Back</a>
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