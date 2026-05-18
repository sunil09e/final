<%@ page import="org.json.JSONArray,org.json.JSONObject" %>

<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>

    <style>
        body {
            font-family: Arial;
            background: #f1f8e9;
            padding: 20px;
        }

        h2 {
            text-align: center;
        }

        .container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
        }

        .card {
            width: 250px;
            margin: 15px;
            padding: 15px;
            border-radius: 10px;
            background: white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            text-align: center;
        }

        img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .price {
            color: green;
            font-weight: bold;
        }
a {
    display: inline-block;
    margin-top: 10px;
    padding: 10px 15px;
    background: linear-gradient(45deg, #4CAF50, #2E7D32);
    color: white;
    text-decoration: none;
    border-radius: 6px;
    transition: 0.3s;
}

a:hover {
    background: #1b5e20;
    transform: scale(1.05);
}

        a {
            display: inline-block;
            margin-top: 10px;
            padding: 8px 12px;
            background: green;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>

<body>

<h2>🌿 Eco-Friendly Products</h2>

<div class="container">
<%
JSONArray products = (JSONArray) request.getAttribute("products");

if (products != null && products.length() > 0) {

    for (int i = 0; i < products.length(); i++) {

        JSONObject item = products.getJSONObject(i);

        String title = item.optString("title");
        String price = item.optString("price", "Price not available");

        // ✅ MULTIPLE LINK FIELDS (IMPORTANT)
        String link = item.optString("link", "");
        if (link.isEmpty()) link = item.optString("product_link", "");
        if (link.isEmpty()) link = item.optString("offers_link", "");

        String image = item.optString("thumbnail");

        // ✅ FILTER: skip invalid links
        if (link == null || link.isEmpty() || !link.startsWith("http")) {
            continue; // skip this product
        }
%>

<div class="card">
    <img src="<%= image %>" alt="Product Image">
    <h4><%= title %></h4>
    <p class="price"><%= price %></p>
    <a href="<%= link %>" target="_blank">Buy Now</a>
</div>

<%
    }
} else {
%>

<p>No products found</p>

<%
}
%>


</div>

</body>
</html>
