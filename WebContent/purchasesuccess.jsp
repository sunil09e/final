<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Purchase Successful!</h2>
<p>You have spent <strong><%= request.getAttribute("pointsSpent") %></strong> points.</p>
<p>Your remaining points: <strong><%= request.getAttribute("remainingPoints") %></strong></p>
<a href="buyproductusingpoints.jsp"><button style="padding:10px;background:blue;color:white;border:none;">Back to Products</button></a>

</body>
</html>