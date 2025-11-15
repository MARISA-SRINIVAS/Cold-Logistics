<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<title>Client Orders - Clients</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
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

<body>
<h1>Client Orders</h1>
<div class="agile-its">
	<h2>Upload </h2>
	<div class="w3layouts">
		<div class="photos-upload-view">
			<form action="fileupload.jsp" method="post" enctype="multipart/form-data">
		<%
			String cc = ""+session.getAttribute("quotenum")+"";
		    session.setAttribute("aaa",cc);
			String dd = ""+session.getAttribute("clientid")+"";
			System.out.println("cliorders status : "+dd);
			session.setAttribute("bbb",dd);
			String ff = ""+session.getAttribute("cname")+"";
			session.setAttribute("ccc",ff);
		%>
				<input type="hidden" id="MAX_FILE_SIZE" name="MAX_FILE_SIZE" value="300000" />
					<div class="agileinfo">
					<!-- <input type="submit" class="choose" value="Browse File...">
					<h3>OR</h3> -->
						<input type="file" id="fileselect" name="fileselect" multiple="multiple" />
						<div id="filedrag">Drag And Drop Your Files Here</div>
							<div id="messages">
								<h4>Status Messages</h4>
							</div>
					</div>
						<div class="agileinfo-row">
							<div class="clear"></div>
						</div>
					<div class="wthree-text">  
						<div class="wthreesubmitaits">
							<input type="submit" style="margin-left: 133px;" name="submit" value="Upload">
						</div>  
						<div class="clear"> </div>
					</div>
					<a href="clientshome.jsp" style="margin-left: 177px;" class ="btn btn-outline-success">Go Back</a>
			</form>
						
		</div>
		<div class="clear"></div>
	</div>
</div>
<!-- js files -->
<script src="rclient/js/filedrag.js"></script>
<script type="text/javascript" src="rclient/js/jquery.min.js"></script>
<!-- //js files -->

</body>
</html>