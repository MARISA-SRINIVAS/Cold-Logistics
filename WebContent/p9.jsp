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
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="tcss/fonts/icomoon/style.css">
    <link rel="stylesheet" href="tcss/css/owl.carousel.min.css">
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="tcss/css/bootstrap.min.css">
    <!-- Style -->
    <link rel="stylesheet" href="tcss/css/style.css">
    <title>View Other Pharmaceutical Products - Pharmaceutical Products</title>
  </head>
  <body>
  <%
  Connection conn=Dbcon.getconnection();
  String qry = "select distinct id from pharma";
  PreparedStatement ps = conn.prepareStatement(qry);
  ResultSet rs = ps.executeQuery();
  %>
  <div class="content">
    <div class="container">
    <a href="pharmahome.jsp" class="btn btn-outline-success">Go Back</a>
      <center><h1 class="mb">VIEW OTHER PHARMACEUTICALS</h1></center>
      <div class="table-responsive custom-table-responsive">
        <table class="table custom-table">
          <thead>
            <tr>  
              <th scope="col">
              </th>
              <th scope="col"><center>Order ID</center></th>
              <th scope="col"><center>View Other Pharmaceutical Products</center></th>
            </tr>
          </thead>
          <%
          while(rs.next()){
          %>
          <tbody>
            <tr scope="row">
              <th scope="row">
              </th>
              <td><center><%=rs.getString(1)%></center></td>
              <td><center><a href="viewotphar.jsp?id=<%=rs.getString(1)%>" class="btn btn-outline-primary">View</a></center></td>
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