<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.sql.*"%>
<%@page import="pastic.dbcon.Database"%>
<!DOCTYPE html>
<html>
<head>
    <title>Eco-Redeem | Sustainable Rewards</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 30px 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        /* Header Section */
        .header {
            text-align: center;
            margin-bottom: 50px;
            animation: fadeInDown 1s ease;
        }

        .header h1 {
            color: white;
            font-size: 3.5em;
            font-weight: 700;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
            letter-spacing: 2px;
            margin-bottom: 10px;
        }

        .header p {
            color: rgba(255,255,255,0.9);
            font-size: 1.2em;
            font-weight: 300;
        }

        .header i {
            color: #ffd700;
            margin-right: 10px;
        }

        /* Products Grid */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 30px;
            padding: 20px;
        }

        /* Product Card */
        .product-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            transition: all 0.3s ease;
            animation: fadeInUp 1s ease;
            position: relative;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.2);
        }

        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 25px 45px rgba(0,0,0,0.3);
        }

        .product-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: #ff6b6b;
            color: white;
            padding: 8px 15px;
            border-radius: 25px;
            font-size: 0.85em;
            font-weight: 600;
            z-index: 2;
            box-shadow: 0 5px 15px rgba(255,107,107,0.3);
        }

        .product-badge.in-stock {
            background: #4CAF50;
        }

        .product-badge.low-stock {
            background: #ffa502;
        }

        .product-badge.out-of-stock {
            background: #ff6b6b;
        }

        .product-image {
            height: 250px;
            overflow: hidden;
            position: relative;
        }

        .product-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .product-card:hover .product-image img {
            transform: scale(1.1);
        }

        .product-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(to bottom, transparent 0%, rgba(0,0,0,0.7) 100%);
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .product-card:hover .product-overlay {
            opacity: 1;
        }

        .product-info {
            padding: 25px;
        }

        .product-category {
            display: inline-block;
            background: #e8f5e9;
            color: #4CAF50;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 600;
            margin-bottom: 15px;
            letter-spacing: 0.5px;
        }

        .product-title {
            font-size: 1.5em;
            font-weight: 600;
            color: #333;
            margin-bottom: 10px;
            line-height: 1.3;
        }

        .product-description {
            color: #666;
            font-size: 0.95em;
            line-height: 1.6;
            margin-bottom: 20px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .product-details {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 15px;
            margin-bottom: 20px;
        }

        .detail-item {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
        }

        .detail-item:last-child {
            margin-bottom: 0;
        }

        .detail-item i {
            width: 30px;
            color: #667eea;
            font-size: 1.2em;
        }

        .detail-item span {
            color: #555;
            font-weight: 500;
        }

        .detail-item strong {
            color: #333;
            margin-left: auto;
            font-size: 1.1em;
        }

        .points-required {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 10px 15px;
            border-radius: 10px;
            text-align: center;
            margin: 15px 0;
            font-weight: 600;
            font-size: 1.2em;
            box-shadow: 0 5px 15px rgba(102,126,234,0.3);
        }

        .points-required i {
            margin-right: 8px;
        }

        /* Redeem Button */
        .redeem-form {
            display: flex;
            justify-content: center;
        }

        .redeem-btn {
            width: 100%;
            padding: 15px 25px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            position: relative;
            overflow: hidden;
        }

        .redeem-btn:before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255,255,255,0.3);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .redeem-btn:hover:before {
            width: 300px;
            height: 300px;
        }

        .redeem-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102,126,234,0.4);
        }

        .redeem-btn:active {
            transform: translateY(0);
        }

        .redeem-btn i {
            font-size: 1.2em;
            transition: transform 0.3s ease;
        }

        .redeem-btn:hover i {
            transform: translateX(5px);
        }

        /* Loading Animation */
        .loading {
            text-align: center;
            padding: 50px;
            color: white;
            font-size: 1.5em;
        }

        .loading i {
            animation: spin 1s infinite linear;
            margin-right: 10px;
        }

        /* Animations */
        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes spin {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .header h1 {
                font-size: 2.5em;
            }
            
            .products-grid {
                grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
                gap: 20px;
                padding: 10px;
            }
        }

        /* Empty State */
        .no-products {
            text-align: center;
            padding: 100px 20px;
            color: white;
            background: rgba(255,255,255,0.1);
            border-radius: 20px;
            margin: 20px;
        }

        .no-products i {
            font-size: 5em;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        .no-products h2 {
            font-size: 2em;
            margin-bottom: 10px;
        }

        .no-products p {
            opacity: 0.8;
        }

        /* Scrollbar Styling */
        ::-webkit-scrollbar {
            width: 10px;
        }

        ::-webkit-scrollbar-track {
            background: #f1f1f1;
        }

        ::-webkit-scrollbar-thumb {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 5px;
        }

        ::-webkit-scrollbar-thumb:hover {
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header Section -->
        <div class="header">
            <h1><i class="fas fa-recycle"></i> Eco-Redeem</h1>
            <p>Sustainable Rewards for a Greener Tomorrow</p>
        </div>

        <!-- Products Grid -->
        <div class="products-grid">
            <%
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            int productCount = 0;

            try {
                con = Database.create();
                stmt = con.createStatement();
                rs = stmt.executeQuery("SELECT * FROM eco_products");

                while (rs.next()) {
                    productCount++;
                    int stock = rs.getInt("stock");
                    String stockStatus = stock > 10 ? "in-stock" : (stock > 0 ? "low-stock" : "out-of-stock");
                    String stockText = stock > 10 ? "In Stock" : (stock > 0 ? "Low Stock" : "Out of Stock");
            %>
            <div class="product-card">
                <div class="product-badge <%= stockStatus %>">
                    <i class="fas <%= stock > 0 ? "fa-check-circle" : "fa-times-circle" %>"></i> 
                    <%= stockText %>
                </div>
                
                <div class="product-image">
                    <img src="asserts/<%= rs.getString("img_path") %>" 
                         alt="<%= rs.getString("product_name") %>"
                         onerror="this.src='https://via.placeholder.com/300x200?text=Product+Image'">
                    <div class="product-overlay"></div>
                </div>
                
                <div class="product-info">
                    <span class="product-category">
                        <i class="fas fa-tag"></i> <%= rs.getString("category") %>
                    </span>
                    
                    <h3 class="product-title"><%= rs.getString("product_name") %></h3>
                    
                    <p class="product-description"><%= rs.getString("description") %></p>
                    
                    <div class="product-details">
                        <div class="detail-item">
                            <i class="fas fa-cubes"></i>
                            <span>Available Stock</span>
                            <strong><%= stock %> units</strong>
                        </div>
                    </div>
                    
                    <div class="points-required">
                        <i class="fas fa-star"></i>
                        <%= rs.getInt("points_required") %> Points Required
                    </div>
                    
                  <%--   <form action="RedeemcoProductServlet" method="post" class="redeem-form">
                        <button type="submit" 
                                name="productId" 
                                value="<%= rs.getInt(1) %>"
                                class="redeem-btn"
                                <%= stock <= 0 ? "disabled style='opacity:0.5; cursor:not-allowed;'" : "" %>>
                            <i class="fas fa-gift"></i> 
                            <%= stock > 0 ? "Redeem Now" : "Out of Stock" %>
                            <i class="fas fa-arrow-right"></i>
                        </button>
                    </form> --%>
                </div>
            </div>
            <%
                }
                
                if (productCount == 0) {
            %>
            <div class="no-products">
                <i class="fas fa-box-open"></i>
                <h2>No Products Available</h2>
                <p>Check back later for new eco-friendly products!</p>
            </div>
            <%
                }
                
            } catch(Exception e) {
            %>
            <div class="no-products" style="background: rgba(255,99,71,0.2);">
                <i class="fas fa-exclamation-triangle"></i>
                <h2>Error Loading Products</h2>
                <p><%= e.getMessage() %></p>
            </div>
            <%
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                        if (con != null) con.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            %>
        </div>
    </div>
</body>
</html>