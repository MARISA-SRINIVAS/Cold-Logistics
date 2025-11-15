<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>Clients Home - Cold Logistics</title>
<!---->
<link href="clientshome/css/bootstrap.css" rel="stylesheet" type="text/css" media="all" />
<link href="clientshome/css/style.css" rel="stylesheet" type="text/css" media="all" />	
<!--for-mobile-apps-->
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta property="og:title" content="Vide" />
<meta name="keywords" content="Roasting Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, SonyEricsson, Motorola web design" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false);
function hideURLbar(){ window.scrollTo(0,1); } </script>
<!--//for-mobile-apps-->
<script src="clientshome/js/jquery.min.js"></script>
<!---->
<link href='//fonts.googleapis.com/css?family=Montserrat:400,700' rel='stylesheet' type='text/css'>
<link href='//fonts.googleapis.com/css?family=Yanone+Kaffeesatz:400,700,300,200' rel='stylesheet' type='text/css'>
<!---->
</head>
<body>
	<script src="clientshome/js/jquery.vide.min.js"></script>
	<div data-vide-bg="clientshome/video/tr">
		<div class="banner">
			
			<div class="container">
				<div class="navigation">
					<div class="logo">
						<h1><a href="">Clients</a></h1>
						<%
						String qq = ""+session.getAttribute("attr")+"";
						session.setAttribute("att",qq);
						%>
					</div>
					<div class="navigation-right">
						<span class="menu"><img src="clientshome/images/menu.png" alt=" " /></span>
						<nav class="link-effect-3" id="link-effect-3">
							<ul class="nav1 nav nav-wil">
								<li><a data-hover="Quotes" href="cliquotes.jsp">Quotes</a></li>
								<li><a data-hover="Orders" href="clilogg.jsp">Orders</a></li>
								<li><a data-hover="Payments" href="orstatus.jsp" >Payments</a></li>
								<li><a data-hover="ProductStatus" href="prstatus.jsp?id=<%=qq%>" >ProductStatus</a></li>
								<li><a data-hover="LogOut" href="logclient.jsp">LogOut</a></li>
							</ul>
						</nav>
								<!-- script-for-menu -->
									<script>
									   $( "span.menu" ).click(function() {
										 $( "ul.nav1" ).slideToggle( 300, function() {
										 // Animation complete.
										  });
										 });
									</script>
								<!-- /script-for-menu -->
					</div>
					<div class="clearfix"></div>
				</div>
				<div class="w3ls_banner_info">
					<h3>Register Quotes and then Order</h3>
					<p>Register quotes first. Register the rough details of the products in the Quotes.</p>
				</div>
			</div>
		</div>
	</div>
	<!--banner-->
	<!--content-->
	<div class="content">
		<!--best-->
		<div class="best-w3">
			<div class="container">
				<h2 class="tittle">Introduction to Clients</h2>
				<div class="best-grids">
					<div class="col-md-4 best-grid1">
						<img src="clientshome/images/cook.jpg" class="img-responsive gray" alt=""/>
					</div>
					<div class="col-md-8 best-grid">
						
						<div class="best-bottom">
							<div class="col-md-6 best-left">
								<h5>Register Quotes</h5>
								<p>Register your quotes first and check your quote status in Quotes</p>
							</div>
							<div class="col-md-6 best-right">
								<h5>Register Order</h5>
								<p>Upload your order in Orders in csv format data.</p>
							</div>
							<div class="clearfix"></div>
						</div>
						<div class="best-bottom">
							<div class="col-md-6 best-left">
								<h5>Order Payment</h5>
								<p>Payment for Order can be done by login with order ID in Payments</p>
							</div>
							<div class="col-md-6 best-right">
								<h5>Product Status</h5>
								<p>You can check your product status like condition,loss quantity,loss percentage in Product Status.</p>
							</div>
							<div class="clearfix"></div>
						</div>
					</div>
					<div class="clearfix"></div>
				</div>
			</div>
		</div>
		<!--best-->
		<!--menu-->
		<div class="special-w3">
			<div class="container">
				<h3 class="tittle1">Special Menu</h3>
				<div class="special-grids">
					<div class="col-md-4 menu-grid">
						<div class="menu1">
							<img src="clientshome/images/m1.jpg" class="img-responsive gray" alt=""/>
						</div>
						<div class="menu-bottom">
							<h4>Fruits</h4>
							<p>Fruits can be stored in the cold storage. It should be made sure that it is in well ventilated place</p>
						</div>
					</div>
					<div class="col-md-4 menu-grid">
						<div class="menu1">
							<img src="clientshome/images/m2.jpg" class="img-responsive gray" alt=""/>
						</div>
						<div class="menu-bottom">
							<h4>Vegetables</h4>
							<p>Vegetables needs to be checked regularly in cold storage as their life span is very short.</p>
						</div>
					</div>
					<div class="col-md-4 menu-grid">
						<div class="menu1">
							<img src="clientshome/images/m3.jpg" class="img-responsive gray" alt=""/>
						</div>
						<div class="menu-bottom">
							<h4>Medicines</h4>
							<p>Medicines needed to be stored in a very cool area without dust and other impurities.</p>
						</div>
					</div>
					<div class="clearfix"></div>
				</div>
				<div class="special-grids">
					<div class="col-md-4 menu-grid">
						<div class="menu1">
							<img src="clientshome/images/m4.jpg" class="img-responsive gray" alt=""/>
						</div>
						<div class="menu-bottom">
							<h4>Syringes</h4>
							<p>Syringes needed to be well packed and stored in a well ventilated in the storage cool room.</p>
						</div>
					</div>
					<div class="col-md-4 menu-grid">
						<div class="menu1">
							<img src="clientshome/images/m5.jpg" class="img-responsive gray" alt=""/>
						</div>
						<div class="menu-bottom">
							<h4>Biologics</h4>
							<p>Biologics needed to be stored in special containers with special conditions.</p>
						</div>
					</div>
					<div class="col-md-4 menu-grid">
						<div class="menu1">
							<img src="clientshome/images/m3.jpg" class="img-responsive gray" alt=""/>
						</div>
						<div class="menu-bottom">
							<h4>Chemicals</h4>
							<p>Chemicals are highly reactive, hence needed separate place away from all the other products.</p>
						</div>
					</div>
					<div class="clearfix"></div>
				</div>
			</div>
		</div>
		<!--menu-->
		<!--special dishes-->

		<!--special dishes-->
	</div>
		<!--footer-->
			<div class="footer-w3l">
				<div class="container">
					<div class="footer-grids">
						<div class="col-md-3 footer-grid">
							<h4>About Clients</h4>
							<ul>
								<li>Clients can store various type of products in cold storage. Clients can bulk order in Orders. Clients can see their order status and can do the payment.
								    If needs some editing in orders clients can also do it as well. If need to see their status of their products in storage clients can see it in Product Status</li>
							</ul>
						</div>
						
						<div class="clearfix"></div>
					</div>
				</div>
			</div>
		<!--footer-->
		<!--copy-->
			<div class="copy-section">
				<div class="container">
					<div class="footer-top">
						<p><a href=""></a></p>
					</div>
				</div>
			</div>
		<!--copy-->
</body>
</html>