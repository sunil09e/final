<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="pastic.dbcon.Database"%>
<%@page import="java.sql.*"%>

<%
if(session.getAttribute("centerID") == null) {
    response.sendRedirect("index.jsp");
    return;
}

String empId = session.getAttribute("centerID").toString();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recycling Center Profile - EcoCycle</title>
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

        /* Debug message styling */
        .debug-msg {
            background: rgba(0,0,0,0.7);
            color: #ffd966;
            padding: 8px 15px;
            border-radius: 8px;
            font-size: 12px;
            font-family: monospace;
            position: fixed;
            top: 10px;
            right: 10px;
            z-index: 1000;
            display: none; /* Hidden by default, remove this line if you want to see debug */
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Header */
        .header {
            background: white;
            border-radius: 20px;
            padding: 20px 30px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            animation: slideDown 0.5s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .logo i {
            font-size: 2rem;
            color: #2E8B57;
        }

        .logo h1 {
            font-size: 1.5rem;
            color: #2d3748;
        }

        .nav-links {
            display: flex;
            gap: 20px;
        }

        .nav-links a {
            text-decoration: none;
            color: #4a5568;
            padding: 8px 16px;
            border-radius: 10px;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
        }

        .nav-links a:hover, .nav-links a.active {
            background: #2E8B57;
            color: white;
        }

        .logout-btn {
            background: #e53e3e;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 10px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            transition: all 0.3s;
        }

        .logout-btn:hover {
            background: #c53030;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(229, 62, 62, 0.3);
        }

        /* Profile Card */
        .profile-card {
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
            height: 180px;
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
            background: linear-gradient(135deg, #fff, #f0f0f0);
        }

        .profile-avatar i {
            font-size: 4.5rem;
            color: #2E8B57;
        }

        /* Profile Info */
        .profile-info {
            padding: 80px 40px 40px 40px;
        }

        .center-name {
            font-size: 2rem;
            color: #2d3748;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 5px 15px;
            border-radius: 25px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .status-active {
            background: #c6f6d5;
            color: #22543d;
        }

        .status-pending {
            background: #feebc8;
            color: #c05621;
        }

        .status-suspended {
            background: #fed7d7;
            color: #9b2c2c;
        }

        .center-location {
            color: #718096;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 1.1rem;
        }

        /* Info Grid */
        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            margin-top: 30px;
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
            font-size: 1.2rem;
            font-weight: 600;
            color: #2d3748;
            word-break: break-word;
        }

        .info-value small {
            font-size: 0.85rem;
            font-weight: normal;
            color: #718096;
        }

        /* License Section */
        .license-section {
            margin-top: 30px;
            background: linear-gradient(135deg, #fff9f0, #ffffff);
            border-radius: 20px;
            padding: 25px;
            border: 1px solid #fed7aa;
        }

        .license-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #fed7aa;
        }

        .license-header i {
            font-size: 2rem;
            color: #ed8936;
        }

        .license-header h3 {
            color: #c05621;
            font-size: 1.3rem;
        }

        .license-content {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            align-items: center;
        }

        .license-info {
            flex: 1;
        }

        .license-info p {
            margin: 8px 0;
            color: #4a5568;
        }

        .license-info strong {
            color: #2d3748;
        }

        .license-preview {
            background: #f7fafc;
            border-radius: 12px;
            padding: 15px;
            text-align: center;
            border: 1px solid #e2e8f0;
            min-width: 280px;
        }

        .license-preview iframe {
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .license-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 10px;
            padding: 8px 16px;
            background: #2E8B57;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 0.85rem;
            transition: all 0.3s;
        }

        .license-link:hover {
            background: #1f6b4a;
            transform: translateY(-2px);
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
            cursor: pointer;
        }

        .stat-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }

        .stat-item i {
            font-size: 2.2rem;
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

        .btn-danger {
            background: transparent;
            border: 2px solid #e53e3e;
            color: #e53e3e;
        }

        .btn-danger:hover {
            background: #e53e3e;
            color: white;
        }

        /* No Data Message */
        .no-data {
            text-align: center;
            padding: 60px 40px;
            background: white;
            border-radius: 30px;
        }

        .no-data i {
            font-size: 4rem;
            color: #e53e3e;
            margin-bottom: 20px;
        }

        .no-data h3 {
            color: #2d3748;
            margin-bottom: 10px;
        }

        .no-data p {
            color: #718096;
        }

        /* Responsive */
        @media (max-width: 968px) {
            .header {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .profile-avatar {
                left: 50%;
                transform: translateX(-50%);
            }
            
            .profile-info {
                text-align: center;
                padding-top: 80px;
            }
            
            .center-name {
                justify-content: center;
            }
            
            .center-location {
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
            
            .license-content {
                flex-direction: column;
                text-align: center;
            }
        }

        @media (max-width: 480px) {
            .btn {
                width: 100%;
                justify-content: center;
            }
        }

        /* Loading Animation */
        .loading {
            text-align: center;
            padding: 50px;
        }

        .loading i {
            font-size: 3rem;
            color: #2E8B57;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>
</head>
<body>

<div class="container">


    <%
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    boolean hasData = false;
    
    try {
        conn = Database.create();
        
        if(conn == null){
            out.println("<div class='no-data'><i class='fas fa-database'></i><h3>Database Connection Failed</h3><p>Unable to connect to the database. Please check your configuration.</p></div>");
        } else {
            String sql = "SELECT * FROM recyclecenter WHERE emp_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, empId);
            rs = pstmt.executeQuery();
            
            if(rs.next()) {
                hasData = true;
    %>
    
    <!-- Profile Card -->
    <div class="profile-card">
        <div class="profile-cover"></div>
        <div class="profile-avatar">
            <i class="fas fa-building"></i>
        </div>
        
        <div class="profile-info">
            <div class="center-name">
                <%= rs.getString("center_name") %>
                <%
                String adminStatus = rs.getString("admin_status");
                String statusClass = "status-pending";
                String statusIcon = "fa-clock";
                if("approved".equalsIgnoreCase(adminStatus)) {
                    statusClass = "status-active";
                    statusIcon = "fa-check-circle";
                } else if("suspended".equalsIgnoreCase(adminStatus)) {
                    statusClass = "status-suspended";
                    statusIcon = "fa-ban";
                }
                %>
                <span class="status-badge <%= statusClass %>">
                    <i class="fas <%= statusIcon %>"></i>
                    <%= adminStatus != null ? adminStatus.toUpperCase() : "PENDING" %>
                </span>
            </div>
            <div class="center-location">
                <i class="fas fa-map-marker-alt"></i> <%= rs.getString("center_location") %>
            </div>
            
            <!-- Information Grid -->
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-user-tie"></i>
                        <span>EMPLOYEE NAME</span>
                    </div>
                    <div class="info-value"><%= rs.getString("employe_name") %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-id-card"></i>
                        <span>EMPLOYEE ID</span>
                    </div>
                    <div class="info-value"><%= rs.getString("emp_id") %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-envelope"></i>
                        <span>EMAIL ADDRESS</span>
                    </div>
                    <div class="info-value"><%= rs.getString("emp_email") %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-phone-alt"></i>
                        <span>CONTACT NUMBER</span>
                    </div>
                    <div class="info-value"><%= rs.getString("contact_number") %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">
                        <i class="fas fa-building"></i>
                        <span>CENTER ID</span>
                    </div>
                    <div class="info-value">#<%= rs.getInt("id") %></div>
                </div>
                
              
            </div>
            

        
           
        </div>
    </div>
    
    <%
            } else {
                // No data found
    %>
    
    <div class="no-data">
        <i class="fas fa-search"></i>
        <h3>No Data Found</h3>
        <p>No recycling center data found for Employee ID: <strong><%= empId %></strong></p>
        <button class="btn btn-primary" onclick="window.location.href='registerCenter.jsp'" style="margin-top: 20px;">
            <i class="fas fa-plus"></i> Register Now
        </button>
    </div>
    
    <%
            }
        }
    } catch(Exception e) {
        out.println("<div class='no-data'><i class='fas fa-exclamation-triangle'></i><h3>Database Error</h3><p>" + e.getMessage() + "</p></div>");
        e.printStackTrace();
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e) {}
        try { if(pstmt != null) pstmt.close(); } catch(Exception e) {}
        try { if(conn != null) conn.close(); } catch(Exception e) {}
    }
    %>
</div>

<script>
    function logout() {
        if(confirm('Are you sure you want to logout from EcoCycle?')) {
            window.location.href = 'logout.jsp';
        }
    }
    
    function openEditModal() {
        alert('Edit Profile functionality - This will open a modal to edit profile details.');
        // You can implement modal here or redirect to edit page
        // window.location.href = 'editProfile.jsp';
    }
    
    function downloadReport() {
        alert('Generating monthly performance report...');
        // Implement report generation logic here
    }
    
    // Load statistics (you can fetch from database via AJAX)
    function loadStats() {
        // Replace with actual AJAX calls to fetch data
        // For now, using demo data
        document.getElementById('totalCollected').innerText = '2,840';
        document.getElementById('pendingRequests').innerText = '18';
        document.getElementById('co2Saved').innerText = '4.2';
    }
    
    // Add animation to elements on scroll
    document.addEventListener('DOMContentLoaded', function() {
        loadStats();
        
        // Add fade-in animation to all info items
        const infoItems = document.querySelectorAll('.info-item, .stat-item, .license-section');
        infoItems.forEach((item, index) => {
            item.style.animationDelay = `${index * 0.05}s`;
        });
    });
    
    // Optional: Hide debug message after 3 seconds (if you want to keep it visible, remove this)
    setTimeout(function() {
        const debug = document.getElementById('debugMsg');
        if(debug) debug.style.opacity = '0.5';
    }, 5000);
</script>

</body>
</html>