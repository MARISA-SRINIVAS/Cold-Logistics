<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>  
<!DOCTYPE html>
<html>
<head>
<title>Client Regsitration</title>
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

<body style="background-image: url('client.jpg');">
<br>
<h1 style="color: black;">Client Registration</h1>
<div class="agile-its">
	<h2>Register details here</h2>
	<div class="w3layouts">
		<div class="photos-upload-view">
			<form action="regcli.jsp" method="post">
					<div class="agileinfo">
					</div>
						<div class="agileinfo-row">
							<div class="ferry ferry-from">
								<label>Company Name</label>
								<input type="text" name="cname" placeholder="Enter Company Name" required="">
							</div>
							<div class="ferry ferry-from">
								<label>License Holder's Name</label>
								<input type="text" name="hname" placeholder="Enter License Holder's Name" required="">
							</div>
							<div class="ferry ferry-from">
								<label>Company Address</label><br>
								<textarea placeholder="Enter Company Address" name="addre" type="text" rows="10" cols="55" minlength="5" maxlength="500" required=""></textarea>
							</div>
							<div class="ferry ferry-from">
								<br><label>State</label><br>
								<select name="state" >
<option value="none" selected="" disabled="">Select State</option>
<option value="Andaman and Nicobar (UT)">Andaman and Nicobar (UT)</option>
<option value="Andhra Pradesh">Andhra Pradesh</option>
<option value="Andhra Pradesh (Before Division)">Andhra Pradesh (Before Division)</option>
<option value="Arunachal Pradesh">Arunachal Pradesh</option>
<option value="Assam">Assam</option>
<option value="Bihar">Bihar</option>
<option value="Chandigarh (UT)">Chandigarh (UT)</option>
<option value="Chhattishgarh">Chhattishgarh</option>
<option value="Dadra and Nagar Haveli (UT)">Dadra and Nagar Haveli (UT)</option>
<option value="Daman and Diu (UT)">Daman and Diu (UT)</option>
<option value="Delhi">Delhi</option>
<option value="Goa">Goa</option>
<option value="Gujarat">Gujarat</option>
<option value="Haryana">Haryana</option>
<option value="Himachal Pradesh">Himachal Pradesh</option>
<option value="Jammu and Kashmir">Jammu and Kashmir</option>
<option value="Jharkhand">Jharkhand</option>
<option value="Karnataka">Karnataka</option>
<option value="Kerala">Kerala</option>
<option value="Ladakh (UT)">Ladakh (UT)</option>
<option value="Lakshadweep (UT)">Lakshadweep (UT)</option>
<option value="Madhya Pradesh">Madhya Pradesh</option>
<option value="Maharashtra">Maharashtra</option>
<option value="Manipur">Manipur</option>
<option value="Meghalaya">Meghalaya</option>
<option value="Mizoram">Mizoram</option>
<option value="Nagaland">Nagaland</option>
<option value="Orissa">Orissa</option>
<option value="Pondicherry (UT)">Pondicherry (UT)</option>
<option value="Punjab">Punjab</option>
<option value="Rajasthan">Rajasthan</option>
<option value="Sikkim">Sikkim</option>
<option value="Tamil Nadu">Tamil Nadu</option>
<option value="Telangana">Telangana</option>
<option value="Tripura">Tripura</option>
<option value="Uttaranchal">Uttaranchal</option>
<option value="Uttar Pradesh">Uttar Pradesh</option>
<option value="West Bengal">West Bengal</option>
</select>
							</div>
							<div class="ferry ferry-from">
								<br><br><label>Contact Person's Name</label>
								<input type="text" name="coname" placeholder="Enter Contact Person's Name" required="">
							</div>
							<div class="ferry ferry-from">
								<label>Contact Person's Phone number</label>
								<input type="text" name="cophone" placeholder="Enter Contact Person's Phone Number" required="">
							</div>
                            <div class="ferry ferry-from">
								<label>Contact Person's Email</label>
								<input type="text" name="coemail" placeholder="Enter Contact Person's Email ID" required="">
							</div>
							<div class="clear"></div>
						</div>
					<div class="wthree-text">  
						<label class="anim">
						</label>
						<div class="wthreesubmitaits">
							<input style="margin-left: 130px;" type="submit" name="submit" value="Register">
						</div>  
						<div class="clear"> </div>
					</div>
					<a href="clientsLR.html" style="margin-left: 176px;" class ="btn btn-outline-success">Go Back</a>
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