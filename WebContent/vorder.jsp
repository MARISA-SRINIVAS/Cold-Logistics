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
<html lang="en">
  <head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="tcss/fonts/icomoon/style.css">
    <link rel="stylesheet" href="tcss/css/owl.carousel.min.css">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="tcss/css/bootstrap.min.css">
    <!-- Style -->
    <link rel="stylesheet" href="tcss/css/style.css">
    <title>Product Status - Clients</title>
  </head>
  <body>
  
  <div class="content">
  <form action="#" method="post">
    <div class="container">
    <%
  String a = request.getParameter("id");
  session.setAttribute("idd",a);
  Connection conn=Dbcon.getconnection();
  String qry = "select * from cliorders where id='"+a+"'";
  PreparedStatement ps = conn.prepareStatement(qry);
  ResultSet rs = ps.executeQuery();
  rs.first();
  %>
    <a href="clientshome.jsp" class="btn btn-outline-success">Go Back</a>
      <center><h1 class="mb">PRODUCT STATUS</h1></center>
      <a href="cli_check.jsp?id=<%=a%>" class="btn btn-primary">View Status of Your Products</a>
    <div class="table-responsive custom-table-responsive">
         <br><table class="table custom-table">
          <thead>
            <tr>  
              <th scope="col">
              </th>
              <th scope="col"><center>Commodity</center></th>
              <th scope="col"><center>SubCommodity</center></th>
              <th scope="col"><center>Quantity</center></th>
              <th scope="col"><center>Weight</center></th>
              <th scope="col"><center>Shelf Life</center></th>
              <th scope="col"><center>Load In Date</center></th>
              <th scope="col"><center>Load Out Date</center></th>
            </tr>
          </thead>
          <%
          while(rs.next()){
          %>
          <tbody>
            <tr scope="row">
              <th scope="row">
              </th>
              <td><center><%=rs.getString(5)%></center></td>
              <td><center><%=rs.getString(6)%></center></td>
              <td><center><%=rs.getString(7)%></center></td>
              <td><center><%=rs.getString(8)%></center></td>
              <td><center><%=rs.getString(9)%></center></td> 
              <td><center><%=rs.getString(10)%></center></td>
              <td><center><%=rs.getString(11)%></center></td> 
            </tr>
          </tbody>
          <%
          }
          %>
        </table>
      </div>
    </div>
    </form>
  </div>
    <script src="tcss/js/jquery-3.3.1.min.js"></script>
    <script src="tcss/js/popper.min.js"></script>
    <script src="tcss/js/bootstrap.min.js"></script>
    <script src="tcss/js/main.js"></script>
  </body>
</html>