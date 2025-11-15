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
<%@ page import="java.util.Date"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page import="java.text.ParseException" %>   
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="en">
  <head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="tcss/fonts/icomoon/style.css">
    <link rel="stylesheet" href="tcss/css/owl.carousel.min.css">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="tcss/css/bootstrap.min.css">
    <!-- Style -->
    <link rel="stylesheet" href="tcss/css/style.css">
    <title>View Other Pharmaceuticals - Pharmaceuticals</title>
  </head>
  <body>
  <%
  String kk1 = "Vaccines";
  String kk2 = "Tablets";
  String kk3 = "Antibiotics";
  String kk4 = "Antiseptic";
  String kk5 = "Biologics";
  String kk6 = "Sterile";
  String kk7 = "Antitoxin";
  String kk8 = "Antiseptic";
  String kk9 = "Antigen";
  
  String a = request.getParameter("id");
  Connection conn=Dbcon.getconnection();
  String qry = "select * from pharma where id='"+a+"' and subcommodity!='"+kk1+"' and subcommodity!='"+kk2+"' and subcommodity!='"+kk3+"' and subcommodity!='"+kk4+"' and subcommodity!='"+kk5+"' and subcommodity!='"+kk6+"' and subcommodity!='"+kk7+"' and subcommodity!='"+kk8+"' and subcommodity!='"+kk9+"'";
  PreparedStatement ps = conn.prepareStatement(qry);
  ResultSet rs = ps.executeQuery();
  %>
  <div class="content">
    <div class="container">
    <a href="p9.jsp" class="btn btn-outline-success">Go Back</a>
      <center><h1 class="mb">VIEW OTHER PHARMACEUTICALS</h1></center>
      <div class="table-responsive custom-table-responsive">
        <table class="table custom-table">
          <thead>
            <tr>  
              <th scope="col">
              </th>
              <th scope="col" style="background-color: #363840;color: white;">Commodity</th>
              <th scope="col" style="background-color: #363840;color: white;">Sub Commodity</th>
              <th scope="col" style="background-color: #363840;color: white;">Quantity</th>
              <th scope="col" style="background-color: #363840;color: white;">Weight</th>
              <th scope="col" style="background-color: #363840;color: white;">Shelf Life</th>
              <th scope="col" style="background-color: #363840;color: white;">Load in Date</th>
              <th scope="col" style="background-color: #363840;color: white;">Load out Date</th>
              <th scope="col" style="background-color: #363840;color: white;">Loss %</th>
              <th scope="col" style="background-color: #363840;color: white;">Quantity in Fresh</th>
              <th scope="col" style="background-color: #363840;color: white;">Freshness</th>
            </tr>
          </thead>
          <%
          while(rs.next()){
        	  
        	  Date dNow = new Date();
              SimpleDateFormat sdf = new SimpleDateFormat("MM/dd/yyyy");
              String dload = ""+rs.getString(7)+"";
              Date d1 = sdf.parse(dload);
              long difference_In_Time = dNow.getTime() - d1.getTime();
              long difference_In_Days = (difference_In_Time / (1000 * 60 * 60 * 24)) % 365;   
        	  System.out.println(difference_In_Days);
        	  
        	  String h1=""+rs.getString(6)+"";
              Integer a1 = Integer.parseInt(h1);
              String h2=""+difference_In_Days+"";
              Integer a2 = Integer.parseInt(h2);
              int a3 = a1-a2;
              
              String f1 = "Product is in FRESH condition";
              String f2 = "Product is in GOOD condition";
              String f3 = "Product is in OK condition";
              String f4 = "Product is NOT IN GOOD condition";
              String f5 = "Product is in BAD condition";
              String f6 = "Product is Expired";
              
              String loss1 = "0%";
              String loss2 = "1%";
              String loss3 = "15%";
              String loss4 = "35%";
              String loss5 = "55%";
              String loss6 = "100%";
        	  
          %>
          <tbody>
            <tr scope="row">
              <th scope="row">
              </th>
              <td style="background-color: #2e6cf2;color: white;"><%=rs.getString(2)%></td>
              <td style="background-color: #2e6cf2;color: white;"><%=rs.getString(3)%></td>
              <td style="background-color: #2e6cf2;color: white;"><%=rs.getString(4)%></td>
              <td style="background-color: #2e6cf2;color: white;"><%=rs.getString(5)%></td>
              <td style="background-color: #2e6cf2;color: white;"><%=rs.getString(6)%></td>
              <td style="background-color: #2e6cf2;color: white;"><%=rs.getString(7)%></td>
              <td style="background-color: #2e6cf2;color: white;"><%=rs.getString(8)%></td>
              
                     <%  
             
             if(a3>30){
            	 %><td style="background-color: #36851c;color: white;"><center><%=loss1%></center></td><% 
             }else if(a3>=18 && a3 <30){
            	 %><td style="background-color: #62d61e;color: white;"><center><%=loss2%></center></td><% 
             }else if(a3>=10 && a3 <18){
            	 %><td style="background-color: #e0a928;color: white;"><center><%=loss3%></center></td><% 
             }else if(a3>=5 && a3 <10){
            	 %><td style="background-color: orange;color: white;"><center><%=loss4%></center></td><% 
             }else if(a3>=1 && a3 <5){
            	 %><td style="background-color: #e04a4a;color: white;"><center><%=loss5%></center></td><% 
             }else{
            	 %><td style="background-color: red;color: white;"><center><%=loss6%></center></td><% 
             }
            
             %>
              
                  <%
             
             String q1 = ""+rs.getString(4)+"";
        	 Integer quantity = Integer.parseInt(q1);
 
             if(a3>30){
            	 
            	 %><td style="background-color: #36851c;color: white;"><center><%=q1%></center></td><% 
             }else if(a3>=18 && a3 <30){
            	 
            	 float percent = 1/100f;
            	 double v = quantity*percent;
            	 int loss = (int)v;
            	 int rem = quantity-loss;
            	 
            	 %><td style="background-color: #62d61e;color: white;"><center><%=rem%></center></td><% 
             }else if(a3>=10 && a3 <18){
            	 
            	 float percent = 15/100f;
            	 double v = quantity*percent;
            	 int loss = (int)v;
            	 int rem = quantity-loss;
            	 
            	 %><td style="background-color: #e0a928;color: white;"><center><%=rem%></center></td><% 
             }else if(a3>=5 && a3 <10){
            	 
            	 float percent = 35/100f;
            	 double v = quantity*percent;
            	 int loss = (int)v;
            	 int rem = quantity-loss;
            	 
            	 %><td style="background-color: orange;color: white;"><center><%=rem%></center></td><% 
             }else if(a3>=1 && a3 <5){
            	 
            	 float percent = 55/100f;
            	 double v = quantity*percent;
            	 int loss = (int)v;
            	 int rem = quantity-loss;
            	 
            	 %><td style="background-color: #e04a4a;color: white;"><center><%=rem%></center></td><% 
             }else{
            	 
            	 float percent = 100/100f;
            	 double v = quantity*percent;
            	 int loss = (int)v;
            	 int rem = quantity-loss;
            	 
            	 %><td style="background-color: red;color: white;"><center><%=rem%></center></td><% 
             }
             
             %>
              
             <%  
             
             if(a3>30){
            	 %><td style="background-color: #36851c;color: white;"><%=f1%></td><% 
             }else if(a3>=18 && a3 <30){
            	 %><td style="background-color: #62d61e;color: white;"><%=f2%></td><% 
             }else if(a3>=10 && a3 <18){
            	 %><td style="background-color: #e0a928;color: white;"><%=f3%></td><% 
             }else if(a3>=5 && a3 <10){
            	 %><td style="background-color: orange;color: white;"><%=f4%></td><% 
             }else if(a3>=1 && a3 <5){
            	 %><td style="background-color: #e04a4a;color: white;"><%=f5%></td><% 
             }else{
            	 %><td style="background-color: red;color: white;"><%=f6%></td><% 
             }
            
            %>
              
            </tr>
          </tbody>
          <%
          }
          %>
        </table>
      </div>
    </div>
    
  </div>
    <script src="tcss/js/jquery-3.3.1.min.js"></script>
    <script src="tcss/js/popper.min.js"></script>
    <script src="tcss/js/bootstrap.min.js"></script>
    <script src="tcss/js/main.js"></script>
  </body>
</html>