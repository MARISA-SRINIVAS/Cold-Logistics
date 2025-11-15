<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
	<title>Commodities Home - Cold Logistics</title>
	<!--for-mobile-apps-->
		<meta name="viewport" content="width=device-width, initial-scale=1">
		<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		<meta name="keywords" content="Joy AmusementPark Responsive Website Template, Web Templates, Flat Web Templates, Android Compatible web template, 
		Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, Sony Ericsson, Motorola web design" />
		<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false); function hideURLbar(){ window.scrollTo(0,1); } </script>
	<!--//for-mobile-apps-->
	
	<!-- Custom-Theme-Files -->
    <!-- Bootstrap-CSS --> 			<link rel="stylesheet" href="commodityhome/css/bootstrap.min.css">
    <!-- JQuery --> 				<script src="commodityhome/js/jquery.min.js"></script>
    <!-- Bootstrap-Main --> 		<script src="commodityhome/js/bootstrap.min.js">		</script>
    <!-- Index-Page-Styling --> 	<link rel="stylesheet" href="commodityhome/css/style.css" type="text/css" media="all">
	
	<script type="text/javascript" src="commodityhome/js/tabulous.js"></script>
	<script type="text/javascript" src="commodityhome/js/flip.js"></script>
	<style type="text/css">
.w3ls_banner_info {

padding: 2em;
text-align: center;
background: rgb(0 0 0 / 89%);
width: 59%;
margin: 14em auto;
color: white;
}    
	</style>
	<!-- Gallery effect CSS --> <link rel="stylesheet" href="commodityhome/css/swipebox.css">
	
	<!--JS for animate-->
	<link href="commodityhome/css/animate.css" rel="stylesheet" type="text/css" media="all">
	<script src="commodityhome/js/wow.min.js"></script>
		<script>
			new WOW().init();
		</script>
	<!--//end-animate-->
	
	<!--startsmothscrolling-->
	<script type="text/javascript" src="commodityhome/js/move-top.js"></script>
	<script type="text/javascript" src="commodityhome/js/easing.js"></script>
		<script type="text/javascript">
			jQuery(document).ready(function($) {
				$(".scroll").click(function(event){		
					event.preventDefault();
					$('html,body').animate({scrollTop:$(this.hash).offset().top},1200);
				});
			});
		</script>
	<!--endsmothscrolling-->

</head>

<body>
<!-- Header Starts -->
<script src="commodityhome/js/jquery.vide.min.js"></script>
<div class="head-menu">
	<div class="header" data-vide-bg="commodityhome/video/park" id="home">
	<br><br><div class="w3ls_banner_info">
<h3>COMMODITIES</h3>
<p>Manage order products and classify the raw data from the clients and process the data for further process</p>
</div>
		<div class="menu-w3l">
			<nav class="navbar navbar-inverse">
				<div class="container">
					<div class="navbar-header">
						<button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#myNavbar">
							<span class="icon-bar"></span>
							<span class="icon-bar"></span>
							<span class="icon-bar"></span> 
						</button>
					</div>
						
					<div class="collapse navbar-collapse " id="myNavbar">
						<ul class="nav navbar-nav navbar-right">
							<li><a href="qcheck.jsp">Quotes Check</a></li>
							<li><a href="ordpro.jsp">Order Products</a></li>
							<li><a href="comview.jsp">Manage Orders</a></li>
						    <li><a href="ordsto.jsp">Storage Manager</a></li>
							<li><a href="logcommodity.jsp">LogOut</a></li>
						</ul>
					</div>
				</div>
			</nav>
		  <div class="clearfix"> </div>
		</div> <!-- Menu Ends -->
	</div>
</div> <!-- Header Ends -->

<!--  About Starts -->
<div class="about" id="about">
	<div class="container">
		<div class="about-padding-w3ls">
			<h1> COMMODITY PRODUCTS </h1>
			<div class="col-md-6 about-img">
				<div class="w3l-img1">
					<img src="commodityhome/images/about-img2.jpg" alt="logo">
						
				</div>
			</div>
			
			<div class="col-md-6 about-text">
				<div class="about-text-padding-agile">
				
					<h4>About Commodity Products  </h4>
					<p> The raw data from the clients is approved by admin after payment.
					    After that commodity manager will manage the order products and classify them.
					    Classification of raw data can be done by using the Algorthm called Decision Tree Algorithm.
					</p>
				
				</div>		
			</div>
		  <div class="clearfix"> </div>
		</div>
	</div>
</div><!--  About Ends -->

<!--  Visiting-time Starts -->
<div class="visiting-time" id="timing">
	<div class="container">
		<div class="visiting-padding">
		</div>
	</div>
</div><!--  Visiting-time Ends -->

<!--  info Starts -->
<div class="info" id="facilities">
	<div class="container">
		<div class="info-padding-agileits">
			<h2> Features in Commodities </h2>
			
			<div class="up-info">
				<div class="col-xs-3 col-sm-3 col-md-6 col-lg-6 w3-info info1">
					<div class="icon hovereffect">
						
					</div>
					<h5>Quotes Check</h5>
					<p>In the Quotes menu the client requirement in minimalistic form is viewed to check whether they have storage area in the facility of the cold storage.</p>
				</div>
				
				<div class="col-xs-3 col-sm-3 col-md-6 col-lg-6 w3-info info2">
					<div class="icon hovereffect">
						
					</div>
					<h5>Order Products</h5>
					<p>The orders of the particular client is processed here where the order comes in raw form the data is analyzed using machine learning algorithm called decision tree algorithm for further processing.</p>
				</div>
			  <div class="clearfix"> </div>
			</div>
			
			<div class="down-info">
				<div class="col-xs-3 col-sm-3 col-md-6 col-lg-6 w3-info info3">
					<div class="icon hovereffect">
						
					</div>
					<h5>Manage Orders</h5>
					<p>The unclassified products which is not classified using machine learning algorithm is then processed in the manage orders. The products needs to be manually classified.</p>
				</div>
				
				<div class="col-xs-3 col-sm-3 col-md-6 col-lg-6 w3-info info4">
					<div class="icon hovereffect">
						
					</div>
					<h5>Storage Manager</h5>
					<p>After fully classifying the order products from the client, the processed data is sent to the food products, pharmaceuticals and chemicals for further processing of product monitoring.</p>
				</div>
			  <div class="clearfix"> </div>
			</div>
		  <div class="clearfix"> </div>
		</div>
	</div>
</div><!--  info Ends -->


<!-- Tickets Starts here -->
<!-- Tickets Ends -->
	
<!-- Gallery start -->
  <!-- Gallery Ends -->
	

<!-- Ticket Booking -->
 <!-- Ticket Booking Ends -->


<!-- Contact Starts -->
<div class="contact" id="contact">
	<div class="container">
		<div class="contact-padding">
			<div>
				<div class="col-md-4 address">
					<h4>About Commodities</h4>
					<p style="color: white;">
						Commodities will help in raw data processing from the clients and ready the processed data for calculation of different set of variables in the food products, pharmaceutical products and chemicals in the future processing the client's data.
					</p>
				</div>
			  <div class="clearfix"></div>
			</div>
			
			<div class="footer">
				<p><a href="" target="_blank"></a></p>
			</div>

		</div>
	</div>
</div> <!-- Contact Ends -->


	<!--gallery-->
	<!-- Include jQuery & Filterizr -->
    <script src="commodityhome/js/jquery.filterizr.js"></script>
    <script src="commodityhome/js/controls.js"></script>
    <!-- Kick off Filterizr -->
    <script type="text/javascript">
        $(function() {
            //Initialize filterizr with default options
            $('.filtr-container').filterizr();
        });
    </script> 
	
	<!-- swipe box js -->
	<script src="commodityhome/js/jquery.swipebox.min.js"></script> 
	<script type="text/javascript">
			jQuery(function($) {
				$(".swipebox").swipebox();
			});
	</script>
	<!-- //swipe box js -->
	<!--//gallery-->
	
	<!--strat-date-piker-->
	<link rel="stylesheet" href="commodityhome/css/jquery-ui.css" />
		<script src="commodityhome/js/jquery-ui.js"></script>
		<script>
		  $(function() {
	      $( "#datepicker,#datepicker1" ).datepicker();
			});
		</script>
	<!--/End-date-piker-->
	
	<!-- Slide-To-Top JavaScript (No-Need-To-Change) -->
		<script type="text/javascript">
			$(document).ready(function() {
			$().UItoTop({ easingType: 'easeOutQuart' });
				});
		</script>
		<a href="#" id="toTop" style="display: block;"> <span id="toTopHover" style="opacity: 1;"> </span></a>
	<!-- //Slide-To-Top JavaScript -->
	
</body>
</html>