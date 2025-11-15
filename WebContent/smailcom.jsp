<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="databaseconn.Dbcon"%>
<%@ page  import="java.sql.*,java.util.*,java.io.*"%>
<%@ page import="java.io.*,java.util.*,javax.mail.*"%>
<%@ page import="javax.mail.internet.*,javax.activation.*"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>    
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
Multipart multipart = new MimeMultipart();
MimeBodyPart textPart = new MimeBodyPart();
String a = request.getParameter("id");
String b = request.getParameter("amt");
String c = request.getParameter("tid");
String a1 = request.getParameter("id");
String b1 = request.getParameter("amt");
String c1 = request.getParameter("tid");
String d1 = request.getParameter("cid");
try {

String nn="provided";
textPart.setText("<html><head>"+
        "<style type=\"text/css\">" +
        "</style>"
      + "</head>"
      + "<p>"+"Order Products for Order ID <b>'"+a+"'</b> has been approved. Move the ordered products to Storage"+"</p>"
      + "</html>",
      "ascii", "html");
multipart.addBodyPart(textPart);
String message1="Your Profile Accepted Successfully.Your password is '"+b+"'.";
String host="", user="", pass="";
host ="smtp.gmail.com";
user ="lingeshk.surya@gmail.com"; 
pass ="peukodyuzigblhxo"; 
String SSL_FACTORY = "javax.net.ssl.SSLSocketFactory";
String to ="lingeshk.surya@gmail.com";
String from ="lingeshk.surya@gmail.com";
String subject="Order Approval Status";
String messageText = message1;

boolean sessionDebug = true;

Properties props = System.getProperties();
props.put("mail.host",host);
props.put("mail.transport.protocol.","smtp");
props.put("mail.smtp.auth", "true");
props.put("mail.smtp.", "true");
props.put("mail.smtp.port", "465");
props.put("mail.smtp.socketFactory.fallback", "false");
props.put("mail.smtp.socketFactory.class", SSL_FACTORY);
Session mailSession = Session.getDefaultInstance(props,null);
mailSession.setDebug(sessionDebug);
Message msg = new MimeMessage(mailSession);
msg.setFrom(new InternetAddress(from));
InternetAddress[] address = {new InternetAddress(to)};
msg.setRecipients(Message.RecipientType.TO,address);
msg.setSubject(subject);
msg.setContent(messageText, "text/html");
msg.setContent(multipart);
Transport transport = mailSession.getTransport("smtp");
transport.connect(host,user,pass);
try {
transport.sendMessage(msg, msg.getAllRecipients());
}
catch (Exception err) {
out.println("message not successfully sended"); 
} 
transport.close();

}catch(Exception ex){
	ex.printStackTrace();
}

Multipart multipart1 = new MimeMultipart();
MimeBodyPart textPart1 = new MimeBodyPart();

try {

String nn1="provided";
textPart1.setText("<html><head>"+
        "<style type=\"text/css\">" +
        "</style>"
      + "</head>"
      + "<p>"+"Your Order Products for Order ID <b>'"+a1+"'</b> for amount <b>'"+"Rs "+b1+"'</b> has been approved by admin and has been moved to Cold Storage."+"</p>"
      + "</html>",
      "ascii", "html");
multipart1.addBodyPart(textPart1);
String message1="Your Profile Accepted Successfully.Your password is '"+b1+"'.";
String host="", user="", pass="";
host ="smtp.gmail.com";
user ="demosample178@gmail.com"; 
pass ="owiixglnlbxwogcs"; 
String SSL_FACTORY = "javax.net.ssl.SSLSocketFactory";
String to ="demosample178@gmail.com";
String from ="sprakash2110.surya@gmail.com";
String subject="Client Product Status";
String messageText = message1;

boolean sessionDebug = true;

Properties props = System.getProperties();
props.put("mail.host",host);
props.put("mail.transport.protocol.","smtp");
props.put("mail.smtp.auth", "true");
props.put("mail.smtp.", "true");
props.put("mail.smtp.port", "465");
props.put("mail.smtp.socketFactory.fallback", "false");
props.put("mail.smtp.socketFactory.class", SSL_FACTORY);
Session mailSession = Session.getDefaultInstance(props,null);
mailSession.setDebug(sessionDebug);
Message msg = new MimeMessage(mailSession);
msg.setFrom(new InternetAddress(from));
InternetAddress[] address = {new InternetAddress(to)};
msg.setRecipients(Message.RecipientType.TO,address);
msg.setSubject(subject);
msg.setContent(messageText, "text/html");
msg.setContent(multipart1);
Transport transport = mailSession.getTransport("smtp");
transport.connect(host,user,pass);
try {
transport.sendMessage(msg, msg.getAllRecipients());
}
catch (Exception err) {
out.println("message not successfully sended"); 
} 
transport.close();

}catch(Exception ex){
	ex.printStackTrace();
}

PrintWriter ou = response.getWriter();  
Connection conn=Dbcon.getconnection();
String hh = "Approved";
String jj = "pending";
String kk ="update ordpay set astatus='"+hh+"' where ordid='"+a+"'";
PreparedStatement ps1 = conn.prepareStatement(kk);
int bb = ps1.executeUpdate();

String kk1 = "insert into classtatus values('"+a+"','"+jj+"','"+d1+"')";
PreparedStatement ps2 = conn.prepareStatement(kk1);
int bbb = ps2.executeUpdate();

if(bb>0){
	 ou.print("<html><body><script>alert('Order Approved for moving to storage');</script></body></html>");
	 RequestDispatcher rs = request.getRequestDispatcher("ci3.jsp");
	 rs.include(request, response); 
}else {
	 ou.print("<html><body><script>alert('Order Approval Unsuccessful');</script></body></html>");
	 RequestDispatcher rs = request.getRequestDispatcher("ci3.jsp");
	 rs.include(request, response); 
}

%>
</body>
</html>