<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="pastic.dbcon.Database"%>
<%@page import="java.sql.*"%>

<%
if(session.getAttribute("useremail") == null) {
    response.sendRedirect("index.jsp");
    return;
}

String email = session.getAttribute("useremail").toString();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile - EcoCycle</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 20px;
            position: relative;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Header Section */
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 20px;
        }

        .back-btn {
            background: white;
            color: #2E8B57;
            border: none;
            padding: 12px 28px;
            border-radius: 12px;
            cursor: pointer;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            font-size: 1rem;
        }

        .back-btn:hover {
            transform: translateX(-5px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.15);
            background: #f8f9fa;
        }

        .page-title {
            background: white;
            padding: 12px 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .page-title h1 {
            color: #2d3748;
            font-size: 1.5rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .page-title h1 i {
            color: #2E8B57;
        }

        /* Profile Card */
        .profile-container {
            background: white;
            border-radius: 30px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
            animation: fadeInUp 0.6s ease-out;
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

        /* Profile Cover */
        .profile-cover {
            background: linear-gradient(135deg, #2E8B57, #1f6b4a, #4682B4);
            height: 150px;
            position: relative;
            background-size: 200% 200%;
            animation: gradientShift 8s ease infinite;
        }

        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Profile Avatar */
        .profile-avatar {
            position: absolute;
            bottom: -60px;
            left: 50px;
            width: 130px;
            height: 130px;
            background: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            border: 5px solid white;
            background: linear-gradient(135deg, #fff, #f8f9fa);
        }

        .profile-avatar i {
            font-size: 4rem;
            color: #2E8B57;
        }

        /* Profile Info */
        .profile-info {
            padding: 80px 40px 40px 40px;
        }

        .user-name {
            font-size: 2rem;
            color: #2d3748;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .user-email {
            color: #718096;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 1rem;
            padding-bottom: 20px;
            border-bottom: 2px solid #e2e8f0;
        }

        /* Info Grid */
        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            margin-top: 20px;
        }

        .info-item {
            background: linear-gradient(135deg, #f8fafc, #ffffff);
            border-radius: 20px;
            padding: 22px;
            transition: all 0.3s;
            border: 1px solid #e2e8f0;
            position: relative;
            overflow: hidden;
        }

        .info-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 4px;
            height: 100%;
            background: linear-gradient(135deg, #2E8B57, #4682B4);
            transition: width 0.3s;
        }

        .info-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
            border-color: #2E8B57;
        }

        .info-item:hover::before {
            width: 6px;
        }

        .info-label {
            display: flex;
            align-items: center;
            gap: 10px;
            color: #2E8B57;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 12px;
        }

        .info-label i {
            font-size: 1.1rem;
        }

        .info-value {
            font-size: 1.1rem;
            font-weight: 600;
            color: #2d3748;
            word-break: break-word;
        }

        /* Stats Section */
        .stats-section {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-top: 30px;
            padding-top: 30px;
            border-top: 2px solid #e2e8f0;
        }

        .stat-item {
            text-align: center;
            padding: 25px 20px;
            background: linear-gradient(135deg, #f7fafc, #ffffff);
            border-radius: 20px;
            transition: all 0.3s;
        }

        .stat-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }

        .stat-item i {
            font-size: 2rem;
            background: linear-gradient(135deg, #2E8B57, #4682B4);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 12px;
        }

        .stat-number {
            font-size: 1.8rem;
            font-weight: 800;
            color: #2d3748;
        }

        .stat-label {
            font-size: 0.85rem;
            color: #718096;
            margin-top: 5px;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            padding-top: 30px;
            border-top: 2px solid #e2e8f0;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 28px;
            border-radius: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            border: none;
            text-decoration: none;
            font-size: 0.95rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, #2E8B57, #1f6b4a);
            color: white;
            box-shadow: 0 4px 12px rgba(46, 139, 87, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(46, 139, 87, 0.4);
        }

        .btn-outline {
            background: transparent;
            border: 2px solid #2E8B57;
            color: #2E8B57;
        }

        .btn-outline:hover {
            background: #2E8B57;
            color: white;
            transform: translateY(-2px);
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 80px 40px;
            background: white;
            border-radius: 30px;
        }

        .empty-state i {
            font-size: 5rem;
            color: #e2e8f0;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            color: #4a5568;
            margin-bottom: 10px;
            font-size: 1.5rem;
        }

        .empty-state p {
            color: #718096;
            margin-bottom: 20px;
        }

        /* Footer */
        .footer {
            text-align: center;
            margin-top: 40px;
            color: white;
            padding: 20px;
            opacity: 0.9;
        }

        /* Debug Message (Hidden by default, shows only if needed) */
        .debug-msg {
            background: rgba(0,0,0,0.8);
            color: #ffd966;
            padding: 8px 15px;
            border-radius: 8px;
            font-size: 12px;
            font-family: monospace;
            position: fixed;
            bottom: 10px;
            right: 10px;
            z-index: 1000;
            display: none;
        }

        /* Responsive */
        @media (max-width: 968px) {
            .profile-avatar {
                left: 50%;
                transform: translateX(-50%);
            }
            
            .profile-info {
                text-align: center;
                padding-top: 80px;
            }
            
            .user-name {
                justify-content: center;
            }
            
            .user-email {
                justify-content: center;
            }
            
            .info-grid {
                grid-template-columns: 1fr;
            }
            
            .stats-section {
                grid-template-columns: 1fr;
            }
            
            .action-buttons {
                justify-content: center;
            }
        }

        @media (max-width: 768px) {
            .header-section {
                flex-direction: column;
                align-items: stretch;
            }
            
            .back-btn {
                justify-content: center;
            }
            
            .page-title h1 {
                font-size: 1.2rem;
            }
            
            .btn {
                width: 100%;
                justify-content: center;
            }
        }

        /* Animation for loading */
        @keyframes shimmer {
            0% { background-position: -1000px 0; }
            100% { background-position: 1000px 0; }
        }
    </style>
</head>
<body>

<div class="container">
    <!-- Header with Back Button -->
    <div class="header-section">
        <button class="back-btn" onclick="goBack()">
            <i class="fas fa-arrow-left"></i> Back
        </button>
        <div class="page-title">
            <h1>
                <i class="fas fa-user-circle"></i> 
                My Profile
            </h1>
        </div>
    </div>

    <%
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    boolean hasData = false;
    String username = "", useremail = "", userlocation = "", userpassword = "", useraddress = "", usercontact = "";
    int userId = 0;

    try {
        conn = Database.create();

        if(conn == null){
            out.println("<div class='empty-state'><i class='fas fa-database'></i><h3>Database Connection Failed</h3><p>Unable to connect to the database. Please check your configuration.</p></div>");
        } else {
            String sql = "SELECT * FROM user WHERE usermail = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, email);
            rs = pstmt.executeQuery();

            if(rs.next()) {
                hasData = true;
                userId = rs.getInt("id");
                username = rs.getString("username");
                useremail = rs.getString("usermail");
                userlocation = rs.getString("userlocation");
                userpassword = rs.getString("userpassword");
                useraddress = rs.getString("useraddress");
                usercontact = rs.getString("usercontact");
    %>

    <!-- Profile Card -->
    <div class="profile-container">
        <div class="profile-cover"></div>
        <div class="profile-avatar">
            <i class="fas fa-user"></i>
        </div>
        
        <div class="profile-info">
            <div class="user-name">
                <%= username %>
                <span class="status-badge" style="background: #c6f6d5; color: #22543d; padding: 4px 12px; border-radius: 20px; font-size: 0.7rem;">
                    <i class="fas fa-check-circle"></i> Active
                </span>
            </div>
            <div class="user-email">
                <i class="fas fa-envelope"></i> <%= useremail %>
            </div>
            
            <!-- Information Grid -->
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-id-card"></i>
                        <span>USER ID</span>
                    </div>
                    <div class="info-value">#<%= userId %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-map-marker-alt"></i>
                        <span>LOCATION</span>
                    </div>
                    <div class="info-value"><%= userlocation %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-phone-alt"></i>
                        <span>CONTACT NUMBER</span>
                    </div>
                    <div class="info-value"><%= usercontact %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-home"></i>
                        <span>ADDRESS</span>
                    </div>
                    <div class="info-value"><%= useraddress %></div>
                </div>
                
   
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-calendar-alt"></i>
                        <span>MEMBER SINCE</span>
                    </div>
                    <div class="info-value">
                        <%
                        // You can add a registration date column if available
                        out.print("2024");
                        %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <%
            } else {
                // No data found
    %>
    
    <div class="empty-state">
        <i class="fas fa-user-slash"></i>
        <h3>No Profile Data Found</h3>
        <p>We couldn't find any profile information for email: <strong><%= email %></strong></p>
        <button class="btn btn-primary" onclick="window.location.href='register.jsp'" style="margin-top: 20px;">
            <i class="fas fa-user-plus"></i> Complete Registration
        </button>
    </div>
    
    <%
            }
        }
    } catch(Exception e) {
        out.println("<div class='empty-state'><i class='fas fa-exclamation-triangle'></i><h3>Database Error</h3><p>" + e.getMessage() + "</p></div>");
        e.printStackTrace();
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e) {}
        try { if(pstmt != null) pstmt.close(); } catch(Exception e) {}
        try { if(conn != null) conn.close(); } catch(Exception e) {}
    }
    %>
    
    <div class="footer">
        <p><i class="fas fa-leaf"></i> EcoCycle - Empowering Sustainable Living | <i class="fas fa-recycle"></i> Reduce, Reuse, Recycle</p>
    </div>
</div>

<div class="debug-msg" id="debugMsg">
    <i class="fas fa-bug"></i> Logged in as: <%= email %>
</div>

<script>
    // Back button function
    function goBack() {
        if(document.referrer && document.referrer !== "") {
            window.history.back();
        } else {
            window.location.href = "index.jsp";
        }
    }
    
    // Edit profile function
    function editProfile() {
        alert("Edit Profile feature will be available soon.\nYou can update your profile information.");
        // You can redirect to edit profile page
        // window.location.href = "editProfile.jsp";
    }
    
    // Change password function
    function changePassword() {
        alert("Change Password feature will be available soon.\nPlease use the change password option from settings.");
        // You can redirect to change password page
        // window.location.href = "changePassword.jsp";
    }
    
    // Load user statistics (can be fetched from database via AJAX)
    function loadUserStats() {
        // In real implementation, fetch from database using user ID
        // For now, using demo data
        document.getElementById('totalRecycled').innerText = Math.floor(Math.random() * 500) + 100;
        document.getElementById('totalPoints').innerText = Math.floor(Math.random() * 2000) + 500;
        document.getElementById('completedRequests').innerText = Math.floor(Math.random() * 30) + 5;
    }
    
    // Add animation on page load
    document.addEventListener('DOMContentLoaded', function() {
        loadUserStats();
        
        // Add animation to info items
        const infoItems = document.querySelectorAll('.info-item, .stat-item');
        infoItems.forEach((item, index) => {
            item.style.animation = `fadeInUp 0.5s ease-out ${index * 0.05}s both`;
        });
        
        // Optional: Hide debug message after 3 seconds
        setTimeout(function() {
            const debug = document.getElementById('debugMsg');
            if(debug) debug.style.opacity = '0.5';
        }, 5000);
    });
    
    // Keyboard shortcut for back button (Alt+Left Arrow)
    document.addEventListener('keydown', function(e) {
        if(e.altKey && e.key === 'ArrowLeft') {
            goBack();
        }
    });
    
    // Tooltip for password field
    const passwordField = document.querySelector('.info-value i.fa-lock');
    if(passwordField) {
        passwordField.parentElement.setAttribute('title', 'Password is encrypted and stored securely');
    }
</script>

</body>
</html>