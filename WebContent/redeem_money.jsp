<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="pastic.dbcon.Database" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Redeem Rewards | Points Exchange Portal</title>
    <!-- Google Fonts + Professional Font Stack -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&display=swap" rel="stylesheet">
    <!-- Font Awesome 6 (Free Icons) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', system-ui, -apple-system, 'Segoe UI', Roboto, Helvetica, sans-serif;
            background: linear-gradient(135deg, #f0f4fa 0%, #e6edf5 100%);
            min-height: 100vh;
            padding: 2rem 1.5rem;
            position: relative;
        }

        /* animated gradient background overlay */
        body::before {
            content: "";
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: radial-gradient(circle at 20% 30%, rgba(37, 99, 235, 0.03), transparent 70%);
            pointer-events: none;
            z-index: 0;
        }

        /* main container */
        .redemption-container {
            max-width: 700px;
            margin: 0 auto;
            position: relative;
            z-index: 2;
        }

        /* card style */
        .redemption-card {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(0px);
            border-radius: 2rem;
            box-shadow: 0 25px 45px -12px rgba(0, 0, 0, 0.15), 0 1px 2px rgba(0, 0, 0, 0.02);
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.6);
            transition: all 0.3s ease;
        }

        /* header gradient */
        .card-header {
            background: linear-gradient(135deg, #1e3c5c 0%, #1e4a76 100%);
            padding: 1.8rem 2rem;
            text-align: center;
            position: relative;
        }

        .card-header h2 {
            color: white;
            font-size: 1.8rem;
            font-weight: 700;
            letter-spacing: -0.3px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.7rem;
            margin-bottom: 0.4rem;
        }

        .card-header h2 i {
            font-size: 1.8rem;
            filter: drop-shadow(0 2px 4px rgba(0,0,0,0.1));
        }

        .header-sub {
            color: rgba(255,255,255,0.85);
            font-size: 0.9rem;
            font-weight: 400;
        }

        /* points highlight banner */
        .points-banner {
            background: linear-gradient(115deg, #fef9e6 0%, #fff7e8 100%);
            margin: 1.5rem 2rem 0 2rem;
            padding: 1rem 1.5rem;
            border-radius: 1.25rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 1rem;
            border: 1px solid #ffe5b4;
            box-shadow: 0 4px 12px rgba(0,0,0,0.02);
        }

        .points-label {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            font-weight: 600;
            color: #b45f06;
            background: #fff0d8;
            padding: 0.5rem 1.2rem;
            border-radius: 60px;
            font-size: 0.9rem;
        }

        .points-value {
            font-size: 2rem;
            font-weight: 800;
            background: linear-gradient(135deg, #e67e22, #f39c12);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            letter-spacing: -0.5px;
        }

        .points-value small {
            font-size: 1rem;
            font-weight: 500;
            color: #9b6a3c;
        }

        /* form styling */
        .redemption-form {
            padding: 0 2rem 2rem 2rem;
        }

        .input-group {
            margin-bottom: 1.6rem;
            display: flex;
            flex-direction: column;
        }

        .input-group label {
            font-size: 0.85rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #4a5f7a;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .input-group label i {
            font-size: 0.9rem;
            color: #3b82f6;
        }

        .input-field {
            display: flex;
            align-items: center;
            background: #f9fbfd;
            border: 1.5px solid #e2e8f0;
            border-radius: 1rem;
            padding: 0.6rem 1rem;
            transition: all 0.2s ease;
        }

        .input-field i {
            color: #94a3b8;
            font-size: 1.1rem;
            margin-right: 0.8rem;
        }

        .input-field input, .input-field .readonly-text {
            width: 100%;
            border: none;
            background: transparent;
            font-size: 1rem;
            font-weight: 500;
            font-family: 'Inter', monospace;
            color: #0f2b3d;
            outline: none;
        }

        .input-field input:focus {
            outline: none;
        }

        .input-field:focus-within {
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59,130,246,0.15);
            background: white;
        }

        .readonly-text {
            color: #1f5e3a;
            font-weight: 600;
            background: transparent;
            cursor: default;
        }

        /* special readonly styling */
        .readonly-badge {
            background: #ecfdf5;
            border-color: #a7f3d0;
        }

        .readonly-badge .readonly-text {
            font-weight: 700;
            color: #047857;
        }

        /* redeem input specific */
        .redeem-field {
            background: #ffffff;
        }

        /* button group */
        .action-buttons {
            display: flex;
            gap: 1rem;
            margin-top: 1rem;
            flex-wrap: wrap;
        }

        .btn-primary, .btn-secondary {
            flex: 1;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.7rem;
            padding: 0.9rem 1.2rem;
            border-radius: 2rem;
            font-weight: 700;
            font-size: 0.95rem;
            font-family: 'Inter', sans-serif;
            cursor: pointer;
            transition: all 0.2s ease;
            border: none;
            text-decoration: none;
        }

        .btn-primary {
            background: linear-gradient(95deg, #2563eb, #1d4ed8);
            color: white;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.25);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            background: linear-gradient(95deg, #1d4ed8, #1e3a8a);
            box-shadow: 0 10px 20px -5px rgba(37, 99, 235, 0.4);
        }

        .btn-secondary {
            background: #f1f5f9;
            color: #1e4a76;
            border: 1px solid #cbd5e1;
        }

        .btn-secondary:hover {
            background: #e6edf5;
            transform: translateY(-2px);
            border-color: #94a3b8;
        }

        /* alert styling */
        .alert-message {
            margin: 1rem 2rem 1.5rem 2rem;
            padding: 1rem 1.2rem;
            border-radius: 1rem;
            background: #fef2f2;
            border-left: 4px solid #ef4444;
            color: #b91c1c;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.8rem;
        }

        .alert-message i {
            font-size: 1.2rem;
        }

        .success-message {
            background: #f0fdf4;
            border-left-color: #22c55e;
            color: #15803d;
        }

        /* back button area */
        .back-section {
            padding: 1rem 2rem 1.8rem 2rem;
            border-top: 1px solid #edf2f7;
            display: flex;
            justify-content: center;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 0.6rem;
            color: #4a6f8f;
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9rem;
            transition: all 0.2s;
            padding: 0.5rem 1.2rem;
            border-radius: 2rem;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
        }

        .back-link:hover {
            background: #eef3fc;
            color: #2563eb;
            gap: 0.9rem;
            border-color: #cbd5e1;
        }

        /* responsive */
        @media (max-width: 580px) {
            body {
                padding: 1rem;
            }
            .card-header h2 {
                font-size: 1.4rem;
            }
            .points-banner {
                flex-direction: column;
                align-items: flex-start;
                margin: 1rem 1.2rem 0 1.2rem;
            }
            .redemption-form {
                padding: 0 1.2rem 1.5rem 1.2rem;
            }
            .back-section {
                padding: 1rem 1.2rem 1.5rem 1.2rem;
            }
            .action-buttons {
                flex-direction: column;
            }
        }

        /* animations */
        .redemption-card {
            animation: fadeSlideUp 0.4s ease-out;
        }

        @keyframes fadeSlideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .info-tip {
            font-size: 0.7rem;
            color: #6c86a3;
            margin-top: 0.3rem;
            display: flex;
            align-items: center;
            gap: 0.3rem;
        }
    </style>
</head>
<body>

<div class="redemption-container">
    <div class="redemption-card">
        <!-- Header Section -->
        <div class="card-header">
            <h2>
                <i class="fas fa-coins"></i> 
                Redeem Rewards
            </h2>
            <div class="header-sub">Convert your loyalty points into real money</div>
        </div>

        <%
            // ==================== BACKEND CODE (FULLY PRESERVED & FIXED) ====================
            String userid = "";
            String currentPoints = "0";
            boolean hasError = false;
            String errorMessage = "";
            
            // Get request_id from request attribute
            if (request.getAttribute("request_id") != null) {
                userid = request.getAttribute("request_id").toString();
                System.out.println("User ID from attribute: " + userid);
            } else if (request.getParameter("request_id") != null) {
                // Fallback to parameter if attribute is not available
                userid = request.getParameter("request_id");
                System.out.println("User ID from parameter: " + userid);
            } else {
                hasError = true;
                errorMessage = "User not logged in!";
            }
            
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            
            try {
                if (!hasError && userid != null && !userid.trim().isEmpty()) {
                    con = Database.create();
                    String sql = "SELECT points FROM points_table WHERE request_id = ?";
                    ps = con.prepareStatement(sql);
                    ps.setString(1, userid);
                    rs = ps.executeQuery();
                    
                    if (rs.next()) {
                        currentPoints = rs.getString("points");
                        if (currentPoints == null) currentPoints = "0";
                    } else {
                        hasError = true;
                        errorMessage = "No points found for this user!";
                    }
                }
            } catch (Exception e) {
                hasError = true;
                errorMessage = "Database Error: " + e.getMessage();
                e.printStackTrace();
            } finally {
                if (rs != null) try { rs.close(); } catch(Exception e) {}
                if (ps != null) try { ps.close(); } catch(Exception e) {}
                if (con != null) try { con.close(); } catch(Exception e) {}
            }
            // ==================== END BACKEND CODE ====================
        %>
        
        <!-- Display error if any -->
        <% if (hasError && errorMessage != null && !errorMessage.isEmpty()) { %>
            <div class='alert-message'>
                <i class='fas fa-exclamation-triangle'></i> 
                <span><%= errorMessage %></span>
            </div>
        <% } %>

        <!-- Points Banner (only show if no error) -->
        <% if (!hasError) { %>
        <div class="points-banner">
            <div class="points-label">
                <i class="fas fa-star-of-life"></i> 
                <span>Available Balance</span>
            </div>
            <div class="points-value">
                <%= currentPoints %> <small>points</small>
            </div>
            <div style="font-size: 0.7rem; color:#aa7c4a;">
                <i class="fas fa-info-circle"></i> 100 points = ₹10 value
            </div>
        </div>
        <% } %>

        <!-- Redemption Form - Only show if no error -->
        <% if (!hasError) { %>
        <form action="Redeemmoneys" method="post" class="redemption-form">
            
            <!-- Hidden User ID -->
            <input type="hidden" name="user_id" value="<%= userid %>">
            <input type="hidden" name="request_id" value="<%= userid %>">

            <!-- Current Points Field (readonly) -->
            <div class="input-group">
                <label><i class="fas fa-chart-line"></i> Current Points</label>
                <div class="input-field readonly-badge">
                    <i class="fas fa-trophy"></i>
                    <input type="text" name="points" value="<%= currentPoints %>" readonly class="readonly-text">
                </div>
            </div>

            <!-- Account Holder Name -->
            <div class="input-group">
                <label><i class="fas fa-user-circle"></i> Account Holder Name</label>
                <div class="input-field">
                    <i class="fas fa-signature"></i>
                    <input type="text" name="account_name" placeholder="Full name as per bank account" required>
                </div>
            </div>

            <!-- Account Number -->
            <div class="input-group">
                <label><i class="fas fa-credit-card"></i> Account Number</label>
                <div class="input-field">
                    <i class="fas fa-hashtag"></i>
                    <input type="text" name="account_number" placeholder="Enter 10-18 digit account number" required pattern="[0-9]{9,18}" title="Please enter a valid account number (9-18 digits)">
                </div>
                <div class="info-tip">
                    <i class="fas fa-shield-alt"></i> Secure & encrypted transfer
                </div>
            </div>

            <!-- Points to Redeem -->
            <div class="input-group">
                <label><i class="fas fa-exchange-alt"></i> Points to Redeem</label>
                <div class="input-field redeem-field">
                    <i class="fas fa-coins"></i>
                    <input type="number" name="redeem_points" placeholder="Enter points to redeem" required step="1" min="1" max="<%= currentPoints %>">
                </div>
                <div class="info-tip">
                    <i class="fas fa-lightbulb"></i> Minimum 100 points required. Maximum: <strong><%= currentPoints %></strong> points
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <button type="submit" class="btn-primary">
                    <i class="fas fa-hand-holding-usd"></i> Redeem Now
                </button>
                <a href="Exchangmoneyandvoucher.jsp" class="btn-secondary">
                    <i class="fas fa-times"></i> Cancel
                </a>
            </div>
        </form>
        <% } %>

        <!-- Error Message from Servlet (if any) -->
        <%
            if (request.getAttribute("error") != null) {
                String errorMsg = request.getAttribute("error").toString();
                out.println("<div class='alert-message'><i class='fas fa-circle-exclamation'></i> <span>" + errorMsg + "</span></div>");
            }
            
            // Success message if any
            if (request.getAttribute("success") != null) {
                String successMsg = request.getAttribute("success").toString();
                out.println("<div class='alert-message success-message'><i class='fas fa-check-circle'></i> <span>" + successMsg + "</span></div>");
            }
        %>

        <!-- Back Button Section -->
        <div class="back-section">
            <a href="Exchangmoneyandvoucher.jsp" class="back-link">
                <i class="fas fa-arrow-left"></i> Back to Exchange Center
            </a>
            <% if (!hasError) { %>
            <a href="javascript:history.back()" class="back-link">
                <i class="fas fa-undo-alt"></i> Go Back
            </a>
            <% } %>
        </div>
    </div>
</div>

<!-- Client-side validation script (purely UX, doesn't affect backend) -->
<script>
    (function() {
        const redeemInput = document.querySelector('input[name="redeem_points"]');
        const pointsReadonly = document.querySelector('input[name="points"]');
        
        if (redeemInput && pointsReadonly) {
            const maxPoints = parseInt(pointsReadonly.value, 10) || 0;
            redeemInput.setAttribute('max', maxPoints);
            
            // Add validation for minimum points (optional)
            redeemInput.addEventListener('input', function(e) {
                let val = parseInt(this.value, 10);
                if (isNaN(val)) {
                    this.value = '';
                    return;
                }
                if (val > maxPoints) {
                    this.value = maxPoints;
                }
                if (val < 0) {
                    this.value = 0;
                }
            });
            
            // Form submission validation
            const form = document.querySelector('form');
            if (form) {
                form.addEventListener('submit', function(e) {
                    const redeemVal = parseInt(redeemInput.value, 10);
                    if (isNaN(redeemVal) || redeemVal <= 0) {
                        e.preventDefault();
                        alert('Please enter valid points to redeem');
                        return false;
                    }
                    if (redeemVal < 100) {
                        e.preventDefault();
                        alert('Minimum 100 points required for redemption');
                        return false;
                    }
                    if (redeemVal > maxPoints) {
                        e.preventDefault();
                        alert('You cannot redeem more than your available points');
                        return false;
                    }
                    return true;
                });
            }
        }
    })();
</script>

</body>
</html>