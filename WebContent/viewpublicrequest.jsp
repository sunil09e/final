<%@page import="com.itextpdf.text.log.SysoCounter"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="pastic.dbcon.Database"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EcoCycle | Upload Requests</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-green: #27ae60;
            --secondary-green: #2ecc71;
            --light-green: #d5f5e3;
            --dark-green: #229954;
            --accent-blue: #3498db;
            --accent-orange: #e67e22;
            --light-gray: #f8f9fa;
            --medium-gray: #e9ecef;
            --dark-gray: #495057;
            --text-color: #2c3e50;
            --white: #ffffff;
            --shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            --radius: 10px;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f1f8e9 0%, #e8f5e9 100%);
            color: var(--text-color);
            line-height: 1.6;
            min-height: 100vh;
        }
        
        .container {
            max-width: 1300px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* Header Styles */
        header {
            background: var(--white);
            border-radius: var(--radius);
            padding: 20px 30px;
            margin-bottom: 30px;
            box-shadow: var(--shadow);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-left: 5px solid var(--primary-green);
        }
        
        .logo {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .logo-icon {
            background: var(--primary-green);
            color: white;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }
        
        .logo-text h1 {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary-green);
            margin-bottom: 5px;
        }
        
        .logo-text p {
            font-size: 14px;
            color: var(--dark-gray);
        }
        
        .stats-container {
            display: flex;
            gap: 20px;
        }
        
        .stat-card {
            background: var(--white);
            padding: 15px 20px;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            text-align: center;
            min-width: 120px;
            border-top: 4px solid var(--primary-green);
        }
        
        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary-green);
            margin-bottom: 5px;
        }
        
        .stat-label {
            font-size: 14px;
            color: var(--dark-gray);
            font-weight: 500;
        }
        
        /* Main Content */
        .main-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            overflow: hidden;
            margin-bottom: 30px;
        }
        
        .card-header {
            background: linear-gradient(135deg, var(--primary-green), var(--dark-green));
            color: white;
            padding: 20px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .card-title {
            font-size: 20px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .card-actions {
            display: flex;
            gap: 10px;
        }
        
        .btn {
            padding: 10px 18px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
            font-size: 14px;
        }
        
        .btn-primary {
            background: var(--accent-blue);
            color: white;
        }
        
        .btn-success {
            background: var(--secondary-green);
            color: white;
        }
        
        .btn-light {
            background: var(--light-gray);
            color: var(--dark-gray);
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        /* Table Styles */
        .table-container {
            overflow-x: auto;
            padding: 0;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        thead {
            background-color: var(--light-green);
        }
        
        th {
            padding: 18px 16px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            color: var(--dark-green);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 2px solid var(--primary-green);
        }
        
        tbody tr {
            border-bottom: 1px solid var(--medium-gray);
            transition: all 0.2s;
        }
        
        tbody tr:hover {
            background-color: rgba(46, 204, 113, 0.05);
            transform: translateY(-1px);
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }
        
        td {
            padding: 16px;
            font-size: 14px;
        }
        
        .status {
            padding: 8px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            display: inline-block;
            text-align: center;
            min-width: 100px;
        }
        
        .status-pending {
            background-color: rgba(230, 126, 34, 0.15);
            color: var(--accent-orange);
            border: 1px solid rgba(230, 126, 34, 0.3);
        }
        
        .status-approved {
            background-color: rgba(39, 174, 96, 0.15);
            color: var(--primary-green);
            border: 1px solid rgba(39, 174, 96, 0.3);
        }
        
        .status-rejected {
            background-color: rgba(231, 76, 60, 0.15);
            color: #e74c3c;
            border: 1px solid rgba(231, 76, 60, 0.3);
        }
        
        .plastic-img {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 6px;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
        }
        
        .plastic-img:hover {
            transform: scale(1.8);
            z-index: 10;
            position: relative;
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
        }
        
        .action-btn {
            padding: 8px 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 13px;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .action-btn-view {
            background: var(--accent-blue);
            color: white;
        }
        
        .action-btn-approve {
            background: var(--secondary-green);
            color: white;
        }
        
        .action-btn-reject {
            background: #e74c3c;
            color: white;
        }
        
        .action-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        
        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: var(--dark-gray);
        }
        
        .empty-state i {
            font-size: 64px;
            margin-bottom: 20px;
            color: var(--medium-gray);
        }
        
        .empty-state h3 {
            font-size: 22px;
            margin-bottom: 10px;
            color: var(--dark-gray);
        }
        
        .empty-state p {
            font-size: 16px;
            max-width: 500px;
            margin: 0 auto;
        }
        
        /* Footer */
        footer {
            text-align: center;
            padding: 25px;
            margin-top: 40px;
            color: var(--dark-gray);
            font-size: 14px;
            border-top: 1px solid var(--medium-gray);
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
        }
        
        .footer-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 10px;
        }
        
        .footer-links a {
            color: var(--primary-green);
            text-decoration: none;
            transition: color 0.2s;
        }
        
        .footer-links a:hover {
            color: var(--dark-green);
            text-decoration: underline;
        }
        
        /* Responsive Design */
        @media (max-width: 992px) {
            header {
                flex-direction: column;
                gap: 20px;
                text-align: center;
            }
            
            .stats-container {
                width: 100%;
                justify-content: center;
            }
            
            .card-header {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }
            
            .card-actions {
                width: 100%;
                justify-content: flex-end;
            }
        }
        
        @media (max-width: 768px) {
            .stats-container {
                flex-wrap: wrap;
            }
            
            th, td {
                padding: 12px 10px;
            }
            
            .action-buttons {
                flex-direction: column;
            }
        }
        
        /* Eco-themed decorative elements */
        .eco-badge {
            display: inline-block;
            background: var(--light-green);
            color: var(--primary-green);
            padding: 4px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
            margin-left: 8px;
        }
        
        .pulse {
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <div class="logo">
                <div class="logo-icon pulse">
                    <i class="fas fa-recycle"></i>
                </div>
                <div class="logo-text">
                    <h1>EcoCycle <span class="eco-badge"></span></h1>
                    <p>Plastic Waste Management System</p>
                </div>
            </div>
            
        </header>
        
        <div class="main-card">
            <div class="card-header">
                <div class="card-title">
                    <i class="fas fa-list-alt"></i> Upload Requests Management
                </div>
                
            </div>
            
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Contributor</th>
                            <th>Contact</th>
                            <th>Location</th>
                            <th>Address</th>
                            <th>Plastic Image</th>
                            <th>Status</th>
                            <th>Uploaded Time</th>
                        </tr>
                    </thead>
                    <tbody>
<%
Connection con = null;
int totalCount = 0;
int pendingCount = 0;
int approvedCount = 0;
int recycledKg = 0;

try {
	String centerloc=session.getAttribute("location").toString();
    con = Database.create();
    String sql = "SELECT * FROM plastic_driven.upload_request WHERE location = ? AND status = 'requested'";
    PreparedStatement pstmt = con.prepareStatement(sql);
    pstmt.setString(1, centerloc);
    ResultSet rs = pstmt.executeQuery();
    while (rs.next()) {
        totalCount++;
        String status = rs.getString(6);
        if ("pending".equals(status)) {
            pendingCount++;
        } else if ("approved".equals(status)) {
            approvedCount++;
            recycledKg += 5; // Assuming 5kg per approved request
        }
        
        // Determine status class
        String statusClass = "";
        if ("pending".equals(status)) {
            statusClass = "status-pending";
        } else if ("approved".equals(status)) {
            statusClass = "status-approved";
        } else if ("rejected".equals(status)) {
            statusClass = "status-rejected";
        }
%>
                        <tr>
                            <td><strong><%= rs.getString(1) %></strong></td>
                            <td><%= rs.getString(2) %></td>
                            <td><%= rs.getString(3) %></td>
                            <td><i class="fas fa-map-marker-alt" style="color: var(--accent-blue); margin-right: 5px;"></i> <%= rs.getString(4) %></td>
                                                      <td><%=rs.getString("address") %></td>
                          
                            <td>
                                <img src="asserts/<%= rs.getString(5) %>" class="plastic-img" alt="Plastic Waste" />
                            </td>
                            <td>
                                <span class="status <%= statusClass %>"><%= rs.getString(6) %></span>
                            </td>
                                                        <td><%= rs.getString("created_at") %></td>
                            
                        </tr>
<%
    }
} catch (Exception e) {
    out.println("<tr><td colspan='7' class='empty-state'><i class='fas fa-exclamation-triangle'></i><h3>Error Loading Data</h3><p>" + e.getMessage() + "</p></td></tr>");
}
%>
                    </tbody>
                </table>
            </div>
        </div>
        
        <footer>
            <p>EcoCycle Plastic Waste Management System &copy; 2025 | Helping create a cleaner planet</p>
            <div class="footer-links">
                <a href="#"><i class="fas fa-info-circle"></i> About EcoCycle</a>
                <a href="#"><i class="fas fa-envelope"></i> Contact Support</a>
                <a href="#"><i class="fas fa-shield-alt"></i> Privacy Policy</a>
            </div>
        </footer>
    </div>
    
    <script>
        // Update statistics
        document.getElementById('totalRequests').textContent = '<%= totalCount %>';
        document.getElementById('pendingRequests').textContent = '<%= pendingCount %>';
        document.getElementById('approvedRequests').textContent = '<%= approvedCount %>';
        document.getElementById('recycledKg').textContent = '<%= recycledKg %>';
        
        // Add interactivity to action buttons
        document.querySelectorAll('.action-btn').forEach(button => {
            button.addEventListener('click', function() {
                const requestId = this.getAttribute('data-id');
                const row = this.closest('tr');
                const name = row.cells[1].textContent;
                
                if (this.classList.contains('action-btn-view')) {
                    alert(`Viewing details for request #${requestId} from ${name}`);
                    // In a real application, you would open a modal or navigate to a details page
                } else if (this.classList.contains('action-btn-approve')) {
                    if (confirm(`Approve plastic collection request from ${name}?`)) {
                        // In a real application, you would make an AJAX call here
                        row.cells[5].innerHTML = '<span class="status status-approved">approved</span>';
                        alert(`Request #${requestId} approved successfully!`);
                        
                        // Update statistics
                        const pendingEl = document.getElementById('pendingRequests');
                        const approvedEl = document.getElementById('approvedRequests');
                        const recycledEl = document.getElementById('recycledKg');
                        
                        pendingEl.textContent = parseInt(pendingEl.textContent) - 1;
                        approvedEl.textContent = parseInt(approvedEl.textContent) + 1;
                        recycledEl.textContent = parseInt(recycledEl.textContent) + 5;
                    }
                }
            });
        });
        
        // Refresh button functionality
        document.getElementById('refreshBtn').addEventListener('click', function() {
            this.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Refreshing...';
            setTimeout(() => {
                location.reload();
            }, 1000);
        });
        
        // Add subtle animation to stats cards on load
        document.addEventListener('DOMContentLoaded', function() {
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach((card, index) => {
                setTimeout(() => {
                    card.style.transform = 'translateY(0)';
                    card.style.opacity = '1';
                }, index * 200);
            });
        });
    </script>
</body>
</html>