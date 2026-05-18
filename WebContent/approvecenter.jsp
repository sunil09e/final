<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="pastic.dbcon.Database"%>
<%@ page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EcoCycle | Center Approvals</title>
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
        --transition: all 0.3s ease;
        --danger: #e74c3c;
        --warning: #f39c12;
        --success: #27ae60;
        --info: #3498db;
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
        position: relative;
        overflow: hidden;
    }
    
    header::before {
        content: "";
        position: absolute;
        top: 0;
        right: 0;
        width: 150px;
        height: 100%;
        background: linear-gradient(135deg, rgba(39, 174, 96, 0.1) 0%, rgba(46, 204, 113, 0.05) 100%);
        z-index: 0;
    }
    
    .logo {
        display: flex;
        align-items: center;
        gap: 15px;
        position: relative;
        z-index: 1;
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
        box-shadow: 0 4px 10px rgba(39, 174, 96, 0.3);
        animation: pulse 2s infinite;
    }
    
    @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.05); }
        100% { transform: scale(1); }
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
        margin-bottom: 30px;
        flex-wrap: wrap;
    }
    
    .stat-card {
        background: var(--white);
        padding: 20px;
        border-radius: var(--radius);
        box-shadow: var(--shadow);
        text-align: center;
        min-width: 150px;
        border-top: 4px solid var(--primary-green);
        transition: var(--transition);
        position: relative;
        overflow: hidden;
        flex: 1;
    }
    
    .stat-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
    }
    
    .stat-card::after {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: linear-gradient(135deg, rgba(39, 174, 96, 0.05) 0%, rgba(46, 204, 113, 0.02) 100%);
        z-index: 0;
    }
    
    .stat-value {
        font-size: 32px;
        font-weight: 700;
        color: var(--primary-green);
        margin-bottom: 5px;
        position: relative;
        z-index: 1;
    }
    
    .stat-label {
        font-size: 14px;
        color: var(--dark-gray);
        font-weight: 500;
        position: relative;
        z-index: 1;
    }
    
    /* Main Content */
    .main-card {
        background: var(--white);
        border-radius: var(--radius);
        box-shadow: var(--shadow);
        overflow: hidden;
        margin-bottom: 30px;
        transition: var(--transition);
    }
    
    .main-card:hover {
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    }
    
    .card-header {
        background: linear-gradient(135deg, var(--primary-green), var(--dark-green));
        color: white;
        padding: 20px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: relative;
        overflow: hidden;
    }
    
    .card-header::before {
        content: "";
        position: absolute;
        top: 0;
        right: 0;
        width: 100px;
        height: 100%;
        background: linear-gradient(135deg, rgba(255, 255, 255, 0.1) 0%, rgba(255, 255, 255, 0.05) 100%);
    }
    
    .card-title {
        font-size: 20px;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 10px;
        position: relative;
        z-index: 1;
    }
    
    .card-actions {
        display: flex;
        gap: 10px;
        position: relative;
        z-index: 1;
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
        transition: var(--transition);
        font-size: 14px;
        position: relative;
        overflow: hidden;
    }
    
    .btn::before {
        content: "";
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
        transition: left 0.5s;
    }
    
    .btn:hover::before {
        left: 100%;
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
        position: sticky;
        top: 0;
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
        transition: var(--transition);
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
        transition: var(--transition);
    }
    
    .status-requested {
        background-color: rgba(243, 156, 18, 0.15);
        color: var(--warning);
        border: 1px solid rgba(243, 156, 18, 0.3);
    }
    
    .status-requested:hover {
        background-color: rgba(243, 156, 18, 0.25);
        transform: scale(1.05);
    }
    
    .license-image {
        width: 120px;
        height: 80px;
        object-fit: cover;
        border-radius: 6px;
        box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        transition: var(--transition);
        cursor: pointer;
    }
    
    .license-image:hover {
        transform: scale(1.8);
        z-index: 10;
        position: relative;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
    }
    
    .action-btn {
        padding: 8px 16px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 13px;
        transition: var(--transition);
        display: inline-flex;
        align-items: center;
        gap: 5px;
        text-decoration: none;
        font-weight: 600;
    }
    
    .accept-btn {
        background: var(--success);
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
        transition: var(--transition);
        position: relative;
    }
    
    .footer-links a::after {
        content: "";
        position: absolute;
        bottom: -2px;
        left: 0;
        width: 0;
        height: 2px;
        background: var(--primary-green);
        transition: width 0.3s;
    }
    
    .footer-links a:hover {
        color: var(--dark-green);
    }
    
    .footer-links a:hover::after {
        width: 100%;
    }
    
    /* Modal for image preview */
    .modal {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.8);
        z-index: 1000;
        justify-content: center;
        align-items: center;
        opacity: 0;
        transition: opacity 0.3s;
    }
    
    .modal.show {
        display: flex;
        opacity: 1;
    }
    
    .modal-content {
        max-width: 90%;
        max-height: 90%;
        border-radius: 10px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        transform: scale(0.9);
        transition: transform 0.3s;
    }
    
    .modal.show .modal-content {
        transform: scale(1);
    }
    
    .close-modal {
        position: absolute;
        top: 20px;
        right: 30px;
        color: white;
        font-size: 40px;
        cursor: pointer;
        transition: var(--transition);
    }
    
    .close-modal:hover {
        color: var(--primary-green);
        transform: rotate(90deg);
    }
    
    /* Filter section */
    .filter-section {
        background: var(--light-gray);
        padding: 15px 30px;
        border-bottom: 1px solid var(--medium-gray);
        display: flex;
        gap: 15px;
        align-items: center;
        flex-wrap: wrap;
    }
    
    .filter-label {
        font-weight: 600;
        color: var(--dark-gray);
    }
    
    .filter-select {
        padding: 8px 12px;
        border-radius: 6px;
        border: 1px solid var(--medium-gray);
        background: var(--white);
        color: var(--dark-gray);
        font-size: 14px;
        cursor: pointer;
        transition: var(--transition);
    }
    
    .filter-select:focus {
        outline: none;
        border-color: var(--primary-green);
        box-shadow: 0 0 0 2px rgba(39, 174, 96, 0.2);
    }
    
    /* Loading animation */
    .loading {
        display: inline-block;
        width: 20px;
        height: 20px;
        border: 3px solid rgba(255, 255, 255, 0.3);
        border-radius: 50%;
        border-top-color: white;
        animation: spin 1s ease-in-out infinite;
    }
    
    @keyframes spin {
        to { transform: rotate(360deg); }
    }
    
    /* Enhanced animations */
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
    
    .fade-in {
        animation: fadeIn 0.5s ease forwards;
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
        
        .stat-card {
            min-width: calc(50% - 10px);
        }
        
        th, td {
            padding: 12px 10px;
        }
    }
</style>
</head>
<body>
    <div class="container">
        <header class="fade-in">
            <div class="logo">
                <div class="logo-icon">
                    <i class="fas fa-recycle"></i>
                </div>
                <div class="logo-text">
                    <h1>EcoCycle</h1>
                    <p>Recycle Center Approval System</p>
                </div>
            </div>
            <div class="user-info">
                <i class="fas fa-user-shield"></i>
                <span>Administrator</span>
            </div>
        </header>
        
        <div class="stats-container">
            <div class="stat-card fade-in">
                <div class="stat-value" id="totalRequests">0</div>
                <div class="stat-label">Total Requests</div>
            </div>
            <div class="stat-card fade-in">
                <div class="stat-value" id="pendingRequests">0</div>
                <div class="stat-label">Pending Approval</div>
            </div>
            <div class="stat-card fade-in">
                <div class="stat-value" id="approvedCenters">0</div>
                <div class="stat-label">Approved Centers</div>
            </div>
        </div>
        
        <div class="main-card fade-in">
            <div class="card-header">
                <div class="card-title">
                    <i class="fas fa-building"></i> Recycle Center Approval Requests
                </div>
                <div class="card-actions">
                    <button class="btn btn-light" id="refreshBtn">
                        <i class="fas fa-sync-alt"></i> Refresh
                    </button>
                </div>
            </div>
            
            <div class="filter-section">
                <span class="filter-label">Filter by:</span>
                <select class="filter-select" id="statusFilter">
                    <option value="all">All Statuses</option>
                    <option value="requested">Requested</option>
                </select>
            </div>
            
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Center Name</th>
                            <th>Location</th>
                            <th>Contact</th>
                            <th>License</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        Connection con = null;
                        int totalRequests = 0;
                        int pendingRequests = 0;

                        try {
                            con = Database.create();
                            String sql = "SELECT * FROM plastic_driven.recyclecenter WHERE admin_status='requested'";

                            PreparedStatement pstmt = con.prepareStatement(sql);
                            ResultSet rs = pstmt.executeQuery();

                            while (rs.next()) {
                                totalRequests++;
                                pendingRequests++;
                    %>
                        <tr class="fade-in">
                            <td><strong><%= rs.getString("id") %></strong></td>
                            <td><%= rs.getString("center_name") %></td>
                            <td><i class="fas fa-map-marker-alt" style="color: var(--accent-blue); margin-right: 5px;"></i> <%= rs.getString("center_location") %></td>
                            <td><%= rs.getString("contact_number") %></td>
                            <td>
                                <img src="asserts/<%= rs.getString("center_license") %>" 
                                     class="license-image" 
                                     data-src="asserts/<%= rs.getString("center_license") %>"
                                     alt="Center License">
                            </td>
                            <td><span class="status status-requested"><%= rs.getString("admin_status") %></span></td>
                            <td>
                                <a href="ApproveRecycleCenter.jsp?id=<%= rs.getString("id") %>" class="action-btn accept-btn">
                                    <i class="fas fa-check"></i> Accept
                                </a>
                            </td>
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
        
        <footer class="fade-in">
            <p>EcoCycle Waste Management System &copy; 2025 | Promoting a Sustainable Future</p>
            <div class="footer-links">
                <a href="#"><i class="fas fa-info-circle"></i> About EcoCycle</a>
                <a href="#"><i class="fas fa-envelope"></i> Contact Support</a>
                <a href="#"><i class="fas fa-shield-alt"></i> Privacy Policy</a>
            </div>
        </footer>
    </div>
    
    <!-- Modal for image preview -->
    <div class="modal" id="imageModal">
        <span class="close-modal">&times;</span>
        <img class="modal-content" id="modalImage" />
    </div>
    
    <script>
        // Update statistics
        document.getElementById('totalRequests').textContent = '<%= totalRequests %>';
        document.getElementById('pendingRequests').textContent = '<%= pendingRequests %>';
        document.getElementById('approvedCenters').textContent = '0'; // You can update this if you have approved centers count
        
        // Refresh button functionality
        document.getElementById('refreshBtn').addEventListener('click', function() {
            this.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Refreshing...';
            setTimeout(() => {
                location.reload();
            }, 1000);
        });
        
        // Image modal functionality
        const modal = document.getElementById('imageModal');
        const modalImg = document.getElementById('modalImage');
        const closeModal = document.querySelector('.close-modal');
        
        document.querySelectorAll('.license-image').forEach(img => {
            img.addEventListener('click', function() {
                modal.classList.add('show');
                modalImg.src = this.getAttribute('data-src');
            });
        });
        
        closeModal.addEventListener('click', function() {
            modal.classList.remove('show');
        });
        
        modal.addEventListener('click', function(e) {
            if (e.target === modal) {
                modal.classList.remove('show');
            }
        });
        
        // Filter functionality
        document.getElementById('statusFilter').addEventListener('change', function() {
            const filterValue = this.value.toLowerCase();
            const rows = document.querySelectorAll('tbody tr');
            
            rows.forEach(row => {
                const statusCell = row.cells[5];
                if (statusCell) {
                    const status = statusCell.textContent.trim().toLowerCase();
                    
                    if (filterValue === 'all' || status === filterValue) {
                        row.style.display = '';
                    } else {
                        row.style.display = 'none';
                    }
                }
            });
        });
        
        // Add subtle animation to stats cards on load
        document.addEventListener('DOMContentLoaded', function() {
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach((card, index) => {
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                
                setTimeout(() => {
                    card.style.transition = 'opacity 0.5s, transform 0.5s';
                    card.style.opacity = '1';
                    card.style.transform = 'translateY(0)';
                }, index * 200);
            });
        });
    </script>
</body>
</html>