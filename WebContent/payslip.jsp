<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="java.io.FileNotFoundException"%>
<%@page import="java.io.FileOutputStream"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.io.IOException"%>
<%@page import="java.io.File"%>
<%@page import="java.util.Date"%>
<%@page import="com.itextpdf.text.Document"%>
<%@page import="com.itextpdf.text.DocumentException"%>
<%@page import="java.io.FileNotFoundException"%>
<%@page import="com.itextpdf.text.pdf.PdfWriter"%>
<%@page import="com.itextpdf.text.Paragraph"%>
<%@page import="com.itextpdf.text.Font"%>
<%@page import="com.itextpdf.text.FontFactory"%>
<%@page import="com.itextpdf.text.Element"%>
<%@page import="com.itextpdf.text.Phrase"%>
<%@page import="com.itextpdf.text.Chunk"%>
<%@page import="com.itextpdf.text.pdf.PdfPCell"%>
<%@page import="com.itextpdf.text.pdf.PdfPTable"%>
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
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Send Payslip Details - Admin</title>
</head>
<body>
<%
String a = ""+session.getAttribute("idd")+"";
String b = request.getParameter("amt");
System.out.println(a);
System.out.println(b);

Connection conn=Dbcon.getconnection();
String qry = "select * from cliorders where id='"+a+"'";
PreparedStatement ps = conn.prepareStatement(qry);
ResultSet rs = ps.executeQuery();

if(rs.next()){
	String okay = ""+rs.getString(2)+"";
	Document document = new Document();
	try{
		SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy h-m-s");
		Date date = new Date();
		ServletContext context = getServletContext();
		String dirName =context.getRealPath("\\reportmail");
		System.out.println("dirname"+dirName);
		String fname="\\"+a+".pdf";
		session.setAttribute("fname", fname);
		String test=dirName+"\\"+a+".pdf";
		session.setAttribute("test", test);
		PdfWriter writer = PdfWriter.getInstance(document, new FileOutputStream(test));
		document.open();
		float fntSize, lineSpacing;
		fntSize = 15.0f;
		lineSpacing = 40f;

		Paragraph p1 = new Paragraph(new Phrase(lineSpacing,"PAYSLIP DETAILS FOR ORDER ID : '"+a+"'",FontFactory.getFont(FontFactory.COURIER, fntSize)));
		p1.setAlignment(Element.ALIGN_CENTER);
		p1.setAlignment(Element.ALIGN_CENTER);
		p1.setLeading(0,1);
		document.add(p1);
		document.add(Chunk.NEWLINE);
		PdfPTable table1 = new PdfPTable(2);
		table1.setWidthPercentage(100);
		table1.getDefaultCell().setHorizontalAlignment(Element.ALIGN_CENTER);
		table1.getDefaultCell().setVerticalAlignment(Element.ALIGN_MIDDLE);
		table1.getDefaultCell().setFixedHeight(70);
		table1.addCell("Payment");
		table1.addCell("Rs "+b);
		document.add(table1);
		PdfPTable table = new PdfPTable(4);
		table.setWidthPercentage(100);
		table.getDefaultCell().setHorizontalAlignment(Element.ALIGN_CENTER);
		table.getDefaultCell().setVerticalAlignment(Element.ALIGN_MIDDLE);
		table.getDefaultCell().setFixedHeight(70);
		table.addCell("Commodity");
		table.addCell("SubCommodity");
		table.addCell("Quantity");
		table.addCell("Weight");
		
		while(rs.next()){
			String c = ""+rs.getString(5)+"";
			String d = ""+rs.getString(6)+"";
			String e = ""+rs.getString(7)+"";
			String f = ""+rs.getString(8)+"";
			String g = ""+rs.getString(9)+"";
			String h = ""+rs.getString(10)+"";
		table.addCell(c);
		table.addCell(d);
		table.addCell(e);
		table.addCell(f);
		}
		
		document.add(table);
		document.close();
		
		String n = "null";
		String ok = "Payment Pending";
		String kk = "Payslip Sent";
		String jk = "Approval Pending";
		String ab = "update ordadmin set status='"+kk+"' where id='"+a+"'";
		PreparedStatement ps1 = conn.prepareStatement(ab);
		int bb = ps1.executeUpdate();
		
		String abc = "insert into ordpay values('"+a+"','"+b+"','"+n+"','"+n+"','"+n+"','"+n+"','"+ok+"','"+jk+"','"+okay+"')";
		PreparedStatement ps2 = conn.prepareStatement(abc);
		int bb2 = ps2.executeUpdate();
		
		response.sendRedirect("sndpay.jsp");
		
		}catch(DocumentException e1){
			e1.printStackTrace();
		}catch (FileNotFoundException e2){
			  e2.printStackTrace();
		}
	
}
%>
</body>
</html>