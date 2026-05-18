<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="pastic.dbcon.Database"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EcoCycle System - Recycle Centers</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #2e7d32;
            --primary-light: #4caf50;
            --primary-dark: #1b5e20;
            --secondary: #ff9800;
            --text-dark: #333;
            --text-light: #666;
            --bg-light: #f5f5f5;
            --bg-white: #ffffff;
            --border: #e0e0e0;
            --shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            --error: #d32f2f;
            --success: #388e3c;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: var(--bg-light);
            color: var(--text-dark);
            line-height: 1.6;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        header {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            padding: 20px 0;
            box-shadow: var(--shadow);
            border-bottom: 4px solid var(--secondary);
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .logo i {
            font-size: 2.5rem;
            color: var(--secondary);
        }
        
        .logo h1 {
            font-size: 1.8rem;
            font-weight: 600;
        }
        
        .logo span {
            color: var(--secondary);
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .user-info i {
            font-size: 1.5rem;
        }
        
        .main-content {
            margin-top: 30px;
        }
        
        .card {
            background-color: var(--bg-white);
            border-radius: 10px;
            box-shadow: var(--shadow);
            overflow: hidden;
            margin-bottom: 30px;
        }
        
        .card-header {
            background-color: var(--primary);
            color: white;
            padding: 18px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .card-header h2 {
            font-size: 1.5rem;
            font-weight: 500;
        }
        
        .card-header i {
            font-size: 1.3rem;
        }
        
        .card-body {
            padding: 25px;
        }
        
        .table-container {
            overflow-x: auto;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        thead {
            background-color: var(--bg-light);
        }
        
        th {
            text-align: left;
            padding: 15px;
            font-weight: 600;
            color: var(--text-dark);
            border-bottom: 2px solid var(--border);
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid var(--border);
        }
        
        tbody tr {
            transition: background-color 0.2s;
        }
        
        tbody tr:hover {
            background-color: rgba(46, 125, 50, 0.05);
        }
        
        .plastic-img {
            width: 80px;
            height: 60px;
            object-fit: cover;
            border-radius: 5px;
            border: 1px solid var(--border);
        }
        
        .status {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
        }
        
        .status-active {
            background-color: rgba(76, 175, 80, 0.15);
            color: var(--primary-dark);
        }
        
        .status-pending {
            background-color: rgba(255, 152, 0, 0.15);
            color: #e65100;
        }
        
        .action-btn {
            background: none;
            border: none;
            color: var(--primary);
            cursor: pointer;
            font-size: 1rem;
            margin-right: 10px;
            transition: color 0.2s;
        }
        
        .action-btn:hover {
            color: var(--primary-dark);
        }
        
        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background-color: var(--bg-white);
            border-radius: 10px;
            box-shadow: var(--shadow);
            padding: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }
        
        .stat-icon.primary {
            background-color: rgba(46, 125, 50, 0.15);
            color: var(--primary);
        }
        
        .stat-icon.secondary {
            background-color: rgba(255, 152, 0, 0.15);
            color: var(--secondary);
        }
        
        .stat-info h3 {
            font-size: 1.8rem;
            font-weight: 600;
            margin-bottom: 5px;
        }
        
        .stat-info p {
            color: var(--text-light);
            font-size: 0.9rem;
        }
        
        .notification {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .notification.error {
            background-color: rgba(211, 47, 47, 0.1);
            color: var(--error);
            border-left: 4px solid var(--error);
        }
        
        .notification.success {
            background-color: rgba(56, 142, 60, 0.1);
            color: var(--success);
            border-left: 4px solid var(--success);
        }
        
        footer {
            background-color: var(--primary-dark);
            color: white;
            padding: 20px 0;
            margin-top: 50px;
            text-align: center;
        }
        
        .footer-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .footer-links {
            display: flex;
            gap: 20px;
        }
        
        .footer-links a {
            color: white;
            text-decoration: none;
            transition: color 0.2s;
        }
        
        .footer-links a:hover {
            color: var(--secondary);
        }
        
        .search-container {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .search-input {
            flex: 1;
            padding: 10px 15px;
            border: 1px solid var(--border);
            border-radius: 5px;
            font-size: 1rem;
        }
        
        .search-btn {
            background-color: var(--primary);
            color: white;
            border: none;
            border-radius: 5px;
            padding: 10px 20px;
            cursor: pointer;
            transition: background-color 0.2s;
        }
        
        .search-btn:hover {
            background-color: var(--primary-dark);
        }
        
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .stats-container {
                grid-template-columns: 1fr;
            }
            
            .footer-content {
                flex-direction: column;
                gap: 15px;
            }
            
            .search-container {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <header>
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    <i class="fas fa-recycle"></i>
                    <h1>Eco<span>Cycle</span></h1>
                </div>
                <div class="user-info">
                    <i class="fas fa-user-circle"></i>
                    <span>Admin User</span>
                </div>
            </div>
        </div>
    </header>
    
    <div class="container">
        <div class="main-content">
            <div class="stats-container">
                <div class="stat-card">
                    <div class="stat-icon primary">
                        <i class="fas fa-industry"></i>
                    </div>
                    <div class="stat-info">
                        <h3 id="totalCenters">0</h3>
                        <p>Total Centers</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon secondary">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                    <div class="stat-info">
                        <h3 id="activeLocations">0</h3>
                        <p>Active Locations</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon primary">
                        <i class="fas fa-certificate"></i>
                    </div>
                    <div class="stat-info">
                        <h3 id="licensedCenters">0</h3>
                        <p>Licensed Centers</p>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h2><i class="fas fa-industry"></i> Recycle Center List</h2>
                    <div>
                        <button id="refreshBtn" class="action-btn" style="color: white;">
                            <i class="fas fa-sync-alt"></i>
                        </button>
                    </div>
                </div>
                <div class="card-body">
                    <div class="search-container">
                        <input type="text" class="search-input" placeholder="Search centers by name or location...">
                        <button class="search-btn">
                            <i class="fas fa-search"></i> Search
                        </button>
                    </div>
                    
                    <%
                    Connection con = null;
                    int centerCount = 0;
                    try {
                        con = Database.create();
                        String sql = "SELECT * FROM `plastic_driven`.`recyclecenter`WHERE admin_status='Accept'";
                        PreparedStatement pstmt = con.prepareStatement(sql);
                        ResultSet rs = pstmt.executeQuery();
                        centerCount = 0;
                    %>
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Center Name</th>
                                    <th>Center Location</th>
                                    <th>Contact Number</th>
                                    <th>Center License</th>
                         
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                while (rs.next()) {
                                    centerCount++;
                                %>
                                <tr>
                                    <td><%=rs.getString(1)%></td>
                                    <td><%=rs.getString(2)%></td>
                                    <td><%=rs.getString(3)%></td>
                                    <td><%=rs.getString(5)%></td>
                                    <td>
                                        <img src="asserts/<%= rs.getString(9) %>" 
                                             class="plastic-img" 
                                             alt="Center License" 
                                             title="License Image" />
                                    </td>
                                   
                                </tr>
                                <%
                                }
                                %>
                            </tbody>
                        </table>
                    </div>
                    <%
                    } catch (Exception e) {
                    %>
                    <div class="notification error">
                        <i class="fas fa-exclamation-circle"></i>
                        <span>Error loading data: <%=e.getMessage()%></span>
                    </div>
                    <%
                    } finally {
                        if (con != null) {
                            try {
                                con.close();
                            } catch (SQLException e) {
                                e.printStackTrace();
                            }
                        }
                    }
                    %>
                </div>
            </div>
        </div>
    </div>
    
    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="copyright">
                    <p>&copy; 2025 EcoCycle System. All rights reserved.</p>
                </div>
                <div class="footer-links">
                    <a href="#">Privacy Policy</a>
                    <a href="#">Terms of Service</a>
                    <a href="#">Contact Us</a>
                </div>
            </div>
        </div>
    </footer>
    
    <script>

        document.addEventListener('DOMContentLoaded', function() {
            const centerCount = <%=centerCount%>;
            document.getElementById('totalCenters').textContent = centerCount;

            document.getElementById('activeLocations').textContent = Math.min(centerCount, 12);
            document.getElementById('licensedCenters').textContent = centerCount;
            

            document.getElementById('refreshBtn').addEventListener('click', function() {
                location.reload();
            });
            

            const searchInput = document.querySelector('.search-input');
            const searchBtn = document.querySelector('.search-btn');
            
            searchBtn.addEventListener('click', function() {
                const searchTerm = searchInput.value.toLowerCase();
                const rows = document.querySelectorAll('tbody tr');
                
                rows.forEach(row => {
                    const centerName = row.cells[1].textContent.toLowerCase();
                    const centerLocation = row.cells[2].textContent.toLowerCase();
                    
                    if (centerName.includes(searchTerm) || centerLocation.includes(searchTerm)) {
                        row.style.display = '';
                    } else {
                        row.style.display = 'none';
                    }
                });
            });
            

            document.querySelectorAll('.view-center').forEach(button => {
                button.addEventListener('click', function() {
                    const centerId = this.getAttribute('data-id');
                    alert('View details for center ID: ' + centerId);
                   
                });
            });
        });
    </script>
</body>
</html>