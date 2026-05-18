<%-- <%@ page import="java.util.Date" %>
<%@ page import="java.util.Date" %>

<%
String description = (String) request.getAttribute("description");

Integer pointsRequiredObj = (Integer) request.getAttribute("pointsRequired");
Integer stockObj = (Integer) request.getAttribute("stock");
Integer userPointsObj = (Integer) request.getAttribute("userPoints");

int pointsRequired = (pointsRequiredObj != null) ? pointsRequiredObj : 0;
int stock = (stockObj != null) ? stockObj : 0;
int userPoints = (userPointsObj != null) ? userPointsObj : 0;

Date today = new Date();
%>


<h2>Redeem Product</h2>
<p><strong>Description:</strong> <%= description %></p>
<p><strong>Points Required:</strong> <%= pointsRequired %></p>
<p><strong>Stock Available:</strong> <%= stock %></p>
<p><strong>Your Credit Points:</strong> <%= userPoints %></p>
<p><strong>Estimated Delivery:</strong> <%= today %></p>
<form action="confirmpurchase" method="post">

<input type="hidden" name="productId" value="${productId}">
<input type="hidden" name="pointsRequired" value="${pointsRequired}">

Quantity:
<input type="number" name="quantity" min="1" required>

<button type="submit">Confirm Purchase</button>

</form>

 --%>
 <%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
String description = (String) request.getAttribute("description");

Integer pointsRequiredObj = (Integer) request.getAttribute("pointsRequired");
Integer stockObj = (Integer) request.getAttribute("stock");
Integer userPointsObj = (Integer) request.getAttribute("userPoints");

int pointsRequired = (pointsRequiredObj != null) ? pointsRequiredObj : 0;
int stock = (stockObj != null) ? stockObj : 0;
int userPoints = (userPointsObj != null) ? userPointsObj : 0;

Date today = new Date();
SimpleDateFormat dateFormat = new SimpleDateFormat("MMMM dd, yyyy");
String formattedDate = dateFormat.format(today);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Redeem Product</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            width: 100%;
            max-width: 550px;
            margin: 0 auto;
        }

        .card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            animation: slideIn 0.5s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .card-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .card-header h2 {
            font-size: 28px;
            font-weight: 600;
            margin: 0;
            letter-spacing: 0.5px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.2);
        }

        .card-body {
            padding: 30px;
        }

        .product-details {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 25px;
            border-left: 5px solid #667eea;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #e9ecef;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            font-size: 16px;
            color: #6c757d;
            font-weight: 500;
        }

        .detail-value {
            font-size: 18px;
            font-weight: 600;
            color: #2d3748;
        }

        .detail-value.highlight {
            color: #667eea;
            font-size: 20px;
        }

        .detail-value.stock {
            color: #48bb78;
        }

        .detail-value.points {
            color: #ecc94b;
            background: #fff9e6;
            padding: 5px 12px;
            border-radius: 20px;
            font-weight: 700;
        }

        .delivery-info {
            background: #ebf8ff;
            border-radius: 10px;
            padding: 15px;
            margin: 20px 0;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #2b6cb0;
            font-weight: 500;
        }

        .delivery-icon {
            font-size: 24px;
        }

        .points-warning {
            background: linear-gradient(135deg, #fef3c7 0%, #fde68a 100%);
            border-radius: 10px;
            padding: 15px;
            margin: 20px 0;
            color: #92400e;
            font-weight: 500;
            text-align: center;
            border-left: 5px solid #f59e0b;
        }

        .points-success {
            background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%);
            border-radius: 10px;
            padding: 15px;
            margin: 20px 0;
            color: #065f46;
            font-weight: 500;
            text-align: center;
            border-left: 5px solid #10b981;
        }

        .form-group {
            margin-top: 25px;
        }

        .quantity-label {
            display: block;
            font-size: 16px;
            color: #4a5568;
            font-weight: 500;
            margin-bottom: 10px;
        }

        .quantity-input {
            width: 100%;
            padding: 15px;
            font-size: 16px;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            outline: none;
            transition: all 0.3s ease;
            background: #f8fafc;
        }

        .quantity-input:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            background: white;
        }

        .quantity-input:hover {
            border-color: #764ba2;
        }

        .total-points {
            background: #f7fafc;
            border-radius: 12px;
            padding: 15px;
            margin: 20px 0;
            text-align: center;
            font-size: 18px;
            border: 2px dashed #cbd5e0;
        }

        .total-points span {
            color: #667eea;
            font-weight: 700;
            font-size: 24px;
        }

        .btn-submit {
            width: 100%;
            padding: 18px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }

        .btn-submit:active {
            transform: translateY(0);
        }

        .btn-submit:disabled {
            opacity: 0.5;
            cursor: not-allowed;
            transform: none;
        }

        .stock-badge {
            display: inline-block;
            padding: 5px 10px;
            background: #48bb78;
            color: white;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
            margin-left: 10px;
        }

        .out-of-stock {
            background: #f56565;
        }

        @media (max-width: 480px) {
            .card-header h2 {
                font-size: 24px;
            }
            
            .card-body {
                padding: 20px;
            }
            
            .detail-row {
                flex-direction: column;
                align-items: flex-start;
                gap: 5px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <div class="card-header">
                <h2>🎁 Redeem Your Product</h2>
            </div>
            
            <div class="card-body">
                <div class="product-details">
                    <div class="detail-row">
                        <span class="detail-label">Product Description</span>
                        <span class="detail-value highlight"><%= description != null ? description : "N/A" %></span>
                    </div>
                    
                    <div class="detail-row">
                        <span class="detail-label">Points Required</span>
                        <span class="detail-value points">
                            <%= pointsRequired %> ⭐
                        </span>
                    </div>
                    
                    <div class="detail-row">
                        <span class="detail-label">Stock Available</span>
                        <span class="detail-value stock">
                            <%= stock %> units
                            <% if (stock > 0) { %>
                                <span class="stock-badge">In Stock</span>
                            <% } else { %>
                                <span class="stock-badge out-of-stock">Out of Stock</span>
                            <% } %>
                        </span>
                    </div>
                    
                    <div class="detail-row">
                        <span class="detail-label">Your Credit Points</span>
                        <span class="detail-value highlight">
                            <%= userPoints %> ⭐
                        </span>
                    </div>
                </div>

                <div class="delivery-info">
                    <span class="delivery-icon">📦</span>
                    <span>Estimated Delivery: <strong><%= formattedDate %></strong></span>
                </div>

                <% if (userPoints < pointsRequired) { %>
                    <div class="points-warning">
                        ⚠️ Insufficient points! You need <%= pointsRequired - userPoints %> more points to redeem this product.
                    </div>
                <% } else if (stock == 0) { %>
                    <div class="points-warning">
                        😞 Sorry, this product is currently out of stock.
                    </div>
                <% } else { %>
                    <div class="points-success">
                        ✅ You have enough points to redeem this product!
                    </div>
                <% } %>

                <form action="confirmpurchase" method="post" onsubmit="return validateForm()">
                    <input type="hidden" name="pointsRequired" value="<%= pointsRequired %>">
                    
                    <div class="form-group">
                        <label class="quantity-label">Select Quantity:</label>
                        <input type="number" 
                               name="quantity" 
                               class="quantity-input"
                               value="1" 
                               min="1" 
                               max="<%= stock %>"
                               id="quantityInput"
                               onchange="updateTotalPoints()"
                               <%= (userPoints < pointsRequired || stock == 0) ? "disabled" : "" %>>
                    </div>

                    <div class="total-points" id="totalPoints">
                        Total Points: <span><%= pointsRequired %></span> ⭐
                    </div>

                    <button type="submit" 
                            class="btn-submit" 
                            <%= (userPoints < pointsRequired || stock == 0) ? "disabled" : "" %>>
                         Confirm Purchase
                    </button>
                </form>
            </div>
        </div>
    </div>

    <script>
        function updateTotalPoints() {
            const quantity = document.getElementById('quantityInput').value;
            const pointsPerItem = <%= pointsRequired %>;
            const totalPoints = quantity * pointsPerItem;
            document.querySelector('#totalPoints span').textContent = totalPoints;
        }

        function validateForm() {
            const quantity = document.getElementById('quantityInput').value;
            const stock = <%= stock %>;
            const userPoints = <%= userPoints %>;
            const pointsPerItem = <%= pointsRequired %>;
            const totalPoints = quantity * pointsPerItem;

            if (quantity < 1 || quantity > stock) {
                alert('Please select a valid quantity between 1 and ' + stock);
                return false;
            }

            if (totalPoints > userPoints) {
                alert('Insufficient points! You need ' + (totalPoints - userPoints) + ' more points.');
                return false;
            }

            return confirm('Are you sure you want to redeem ' + quantity + ' item(s) for ' + totalPoints + ' points?');
        }
    </script>
</body>
</html>	