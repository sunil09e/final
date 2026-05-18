<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="pastic.dbcon.Database"%>
<%@page import="java.sql.*"%>

<%
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Center Profile - EcoCycle Recycling Centers</title>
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
        }

        .container {
            max-width: 1400px;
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

        .title-section {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .back-btn {
            background: white;
            color: #2E8B57;
            border: none;
            padding: 12px 24px;
            border-radius: 12px;
            cursor: pointer;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            text-decoration: none;
        }

        .back-btn:hover {
            transform: translateX(-5px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.15);
            background: #f0f0f0;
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

        /* Stats Cards */
        .stats-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            border-radius: 20px;
            padding: 20px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        .stat-card i {
            font-size: 2rem;
            color: #2E8B57;
            margin-bottom: 10px;
        }

        .stat-number {
            font-size: 1.8rem;
            font-weight: 800;
            color: #2d3748;
        }

        .stat-label {
            color: #718096;
            font-size: 0.85rem;
        }

        /* Table Container */
        .table-container {
            background: white;
            border-radius: 20px;
            overflow-x: auto;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            animation: fadeInUp 0.5s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Modern Table Design */
        .data-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            min-width: 1000px;
        }

        .data-table thead {
            background: linear-gradient(135deg, #2E8B57, #1f6b4a);
        }

        .data-table thead th {
            padding: 18px 15px;
            color: white;
            font-weight: 600;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 2px solid rgba(255,255,255,0.2);
        }

        .data-table thead th:first-child {
            border-top-left-radius: 20px;
        }

        .data-table thead th:last-child {
            border-top-right-radius: 20px;
        }

        .data-table tbody tr {
            transition: all 0.3s;
            border-bottom: 1px solid #e2e8f0;
        }

        .data-table tbody tr:hover {
            background: #f7fafc;
            transform: scale(1.01);
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
        }

        .data-table tbody td {
            padding: 16px 15px;
            color: #4a5568;
            font-size: 0.9rem;
            border-bottom: 1px solid #e2e8f0;
        }

        /* Password Styling */
        .password-cell {
            font-family: monospace;
            letter-spacing: 2px;
        }

        /* Badge for Status (if you want to add admin_status later) */
        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .badge-active {
            background: #c6f6d5;
            color: #22543d;
        }

        .badge-pending {
            background: #feebc8;
            color: #c05621;
        }

        /* License Preview */
        .license-preview {
            display: inline-block;
            cursor: pointer;
        }

        .license-icon {
            background: #e2e8f0;
            padding: 6px 12px;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 0.8rem;
            transition: all 0.3s;
        }

        .license-icon:hover {
            background: #2E8B57;
            color: white;
        }

        /* Modal for License Preview */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.7);
            z-index: 1000;
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: white;
            border-radius: 20px;
            max-width: 600px;
            width: 90%;
            max-height: 80vh;
            overflow-y: auto;
            animation: modalSlideIn 0.3s ease;
        }

        @keyframes modalSlideIn {
            from {
                opacity: 0;
                transform: scale(0.9);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        .modal-header {
            background: linear-gradient(135deg, #2E8B57, #1f6b4a);
            padding: 20px;
            border-radius: 20px 20px 0 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .modal-header h3 {
            color: white;
            margin: 0;
        }

        .close-modal {
            background: none;
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
        }

        .modal-body {
            padding: 25px;
            text-align: center;
        }

        .modal-body iframe {
            width: 100%;
            height: 400px;
            border: none;
            border-radius: 10px;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 40px;
        }

        .empty-state i {
            font-size: 4rem;
            color: #e2e8f0;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            color: #4a5568;
            margin-bottom: 10px;
        }

        .empty-state p {
            color: #718096;
        }

        /* Loading Animation */
        .loading {
            text-align: center;
            padding: 60px;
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

        /* Footer */
        .footer {
            text-align: center;
            margin-top: 40px;
            color: white;
            padding: 20px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .header-section {
                flex-direction: column;
                align-items: stretch;
            }
            
            .title-section {
                justify-content: space-between;
            }
            
            .back-btn {
                justify-content: center;
            }
            
            .page-title h1 {
                font-size: 1.2rem;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <!-- Header with Back Button -->
    <div class="header-section">
        <div class="title-section">
            <button class="back-btn" onclick="goBack()">
                <i class="fas fa-arrow-left"></i> Back
            </button>
            <div class="page-title">
                <h1>
                    <i class="fas fa-recycle"></i> 
                    Recycling Center Management
                </h1>
            </div>
        </div>
    </div>

    <!-- Table Container -->
    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr>
                    <th><i class="fas fa-hashtag"></i> ID</th>
                    <th><i class="fas fa-building"></i> Center Name</th>
                    <th><i class="fas fa-map-marker-alt"></i> Location</th>
                    <th><i class="fas fa-user"></i> Employee Name</th>
                    <th><i class="fas fa-phone"></i> Contact</th>
                    <th><i class="fas fa-envelope"></i> Email</th>
                    <th><i class="fas fa-id-card"></i> Emp ID</th>
                </tr>
            </thead>
            <tbody>
                <%
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                int centerCount = 0;
                int employeeCount = 0;
                int activeCount = 0;

                try {
                    conn = Database.create();

                    if(conn == null){
                        out.println("<tr><td colspan='9' style='text-align:center; padding:40px;'><i class='fas fa-database'></i> ❌ Database Connection Failed</td></tr>");
                    } else {
                        String sql = "SELECT * FROM recyclecenter";
                        pstmt = conn.prepareStatement(sql);
                        rs = pstmt.executeQuery();

                        boolean hasData = false;

                        while(rs.next()) {
                            hasData = true;
                            centerCount++;
                            employeeCount++;
                            // Count active centers if admin_status column exists
                            try {
                                String status = rs.getString("admin_status");
                                if("approved".equalsIgnoreCase(status)) {
                                    activeCount++;
                                }
                            } catch(Exception e) {
                                // admin_status column might not exist, ignore
                            }
                %>
                <tr>
                    <td><strong>#<%= rs.getInt("id") %></strong></td>
                    <td>
                        <i class="fas fa-recycle" style="color: #2E8B57; margin-right: 8px;"></i>
                        <%= rs.getString("center_name") %>
                    </td>
                    <td>
                        <i class="fas fa-map-marker-alt" style="color: #e53e3e; margin-right: 5px;"></i>
                        <%= rs.getString("center_location") %>
                    </td>
                    <td>
                        <i class="fas fa-user-circle" style="color: #4682B4; margin-right: 5px;"></i>
                        <%= rs.getString("employe_name") %>
                    </td>
                    <td>
                        <i class="fas fa-phone-alt" style="color: #2E8B57; margin-right: 5px;"></i>
                        <%= rs.getString("contact_number") %>
                    </td>
                    <td>
                        <i class="fas fa-envelope" style="color: #718096; margin-right: 5px;"></i>
                        <%= rs.getString("emp_email") %>
                    </td>
                    <td>
                        <i class="fas fa-id-badge" style="color: #ed8936; margin-right: 5px;"></i>
                        <%= rs.getString("emp_id") %>
                    </td>
                
         
                </tr>
                <%
                        }

                        if(!hasData){
                %>
                <tr>
                    <td colspan="9" class="empty-state">
                        <i class="fas fa-database"></i>
                        <h3>No Data Available</h3>
                        <p>No recycling centers found in the database.</p>
                    </td>
                </tr>
                <%
                        }
                    }
                } catch(Exception e) {
                    out.println("<tr><td colspan='9' style='text-align:center; padding:40px;'><i class='fas fa-exclamation-triangle'></i> ERROR: " + e.getMessage() + "</td></tr>");
                    e.printStackTrace();
                } finally {
                    try { if(rs != null) rs.close(); } catch(Exception e) {}
                    try { if(pstmt != null) pstmt.close(); } catch(Exception e) {}
                    try { if(conn != null) conn.close(); } catch(Exception e) {}
                }
                %>
            </tbody>
        </table>
    </div>
    
    <div class="footer">
        <p><i class="fas fa-recycle"></i> EcoCycle Recycling Management System | Sustainable Future</p>
    </div>
</div>

<!-- Modal for License Preview -->
<div id="licenseModal" class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h3><i class="fas fa-certificate"></i> License Document</h3>
            <button class="close-modal" onclick="closeModal()">&times;</button>
        </div>
        <div class="modal-body">
            <iframe id="licenseFrame" src="" style="width:100%; height:450px;"></iframe>
            <p style="margin-top: 15px; color: #718096;">
                <i class="fas fa-info-circle"></i> This is the official license document for the recycling center.
            </p>
        </div>
    </div>
</div>

<script>
    // Back button function
    function goBack() {
        if(document.referrer && document.referrer !== "") {
            window.history.back();
        } else {
            window.location.href = "dashboard.jsp";
        }
    }
    
    // View license modal
    function viewLicense(filePath) {
        const modal = document.getElementById('licenseModal');
        const frame = document.getElementById('licenseFrame');
        frame.src = filePath;
        modal.style.display = 'flex';
    }
    
    // Close modal
    function closeModal() {
        const modal = document.getElementById('licenseModal');
        const frame = document.getElementById('licenseFrame');
        frame.src = '';
        modal.style.display = 'none';
    }
    
    // Close modal when clicking outside
    window.onclick = function(event) {
        const modal = document.getElementById('licenseModal');
        if (event.target === modal) {
            closeModal();
        }
    }
    
    // Update stats with actual values from JSP
    document.addEventListener('DOMContentLoaded', function() {
        // The stats are updated from server-side variables
        // If you want to use JavaScript values, you can pass them from JSP
        <%
        // Pass stats to JavaScript
        out.println("var centerCount = " + centerCount + ";");
        out.println("var employeeCount = " + employeeCount + ";");
        out.println("var activeCount = " + activeCount + ";");
        %>
        
        document.getElementById('totalCenters').innerText = centerCount || 0;
        document.getElementById('totalEmployees').innerText = employeeCount || 0;
        document.getElementById('activeCenters').innerText = activeCount || 0;
        
        // Add row animation
        const rows = document.querySelectorAll('.data-table tbody tr');
        rows.forEach((row, index) => {
            row.style.opacity = '0';
            row.style.transform = 'translateX(-10px)';
            setTimeout(() => {
                row.style.transition = 'all 0.3s ease';
                row.style.opacity = '1';
                row.style.transform = 'translateX(0)';
            }, index * 50);
        });
    });
    
    // Keyboard shortcut for back button (Alt+Left Arrow)
    document.addEventListener('keydown', function(e) {
        if(e.altKey && e.key === 'ArrowLeft') {
            goBack();
        }
    });
    
    // Optional: Add tooltip for password field
    const passwordCells = document.querySelectorAll('.password-cell');
    passwordCells.forEach(cell => {
        cell.setAttribute('title', 'Password is encrypted and hidden for security');
    });
</script>

</body>
</html>