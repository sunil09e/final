<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Money Redemption</h2>

<p>Request ID: <%= request.getAttribute("request_id") %></p>
<p>Remaining Points: <%= request.getAttribute("points") %></p>
<p>Converted Amount (INR): ₹ <%= request.getAttribute("money") %></p>

<a href="Exchangmoneyandvoucher.jsp">Back</a>

</body>
</html>