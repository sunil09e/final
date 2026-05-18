<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="pastic.dbcon.Database"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EcoCycle | Center Status Dashboard</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    :root {
        --primary: #4CAF50;
        --primary-light: #81C784;
        --primary-dark: #388E3C;
        --secondary: #8BC34A;
        --accent: #AED581;
        --light-bg: #F1F8E9;
        --card-bg: #ffffff;
        --text-dark: #2E7D32;
        --text-light: #689F38;
        --pending: #FFB74D;
        --approved: #66BB6A;
        --rejected: #EF5350;
        --processing: #42A5F5;
        --border-light: #C8E6C9;
    }
    
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    body {
        background-color: var(--light-bg);
        color: var(--text-dark);
        line-height: 1.6;
    }
    
    .container {
        max-width: 1400px;
        margin: 0 auto;
        padding: 20px;
    }
    
    header {
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        padding: 20px 0;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        margin-bottom: 30px;
        border-bottom: 3px solid var(--accent);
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
    }
    
    .logo h1 {
        font-size: 1.8rem;
        font-weight: 600;
    }
    
    .logo span {
        color: var(--accent);
    }
    
    .user-info {
        display: flex;
        align-items: center;
        gap: 10px;
        background: rgba(255, 255, 255, 0.3);
        padding: 8px 15px;
        border-radius: 20px;
        backdrop-filter: blur(5px);
    }
    
    .user-info i {
        font-size: 1.2rem;
    }
    
    .dashboard-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 25px;
        padding: 20px;
        background: white;
        border-radius: 12px;
        box-shadow: 0 4px 6px rgba(76, 175, 80, 0.1);
        border: 1px solid var(--border-light);
    }
    
    .dashboard-header h2 {
        color: var(--text-dark);
        font-weight: 600;
        font-size: 1.8rem;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .dashboard-header h2 i {
        color: var(--primary);
    }
    
    .controls {
        display: flex;
        gap: 15px;
    }
    
    .btn {
        padding: 10px 20px;
        border: none;
        border-radius: 6px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .btn-primary {
        background: var(--primary);
        color: white;
    }
    
    .btn-primary:hover {
        background: var(--primary-dark);
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(76, 175, 80, 0.3);
    }
    
    .btn-outline {
        background: transparent;
        color: var(--text-dark);
        border: 1px solid var(--primary-light);
    }
    
    .btn-outline:hover {
        background: var(--primary-light);
        color: white;
    }
    
    .stats-cards {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }
    
    .stat-card {
        background: white;
        border-radius: 12px;
        box-shadow: 0 4px 6px rgba(76, 175, 80, 0.1);
        padding: 25px 20px;
        text-align: center;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        border-top: 4px solid var(--primary);
        position: relative;
        overflow: hidden;
    }
    
    .stat-card::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 4px;
        background: linear-gradient(to right, var(--primary), var(--accent));
    }
    
    .stat-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 15px rgba(76, 175, 80, 0.2);
    }
    
    .stat-card i {
        font-size: 2.8rem;
        margin-bottom: 15px;
        opacity: 0.9;
    }
    
    .stat-card.total i { color: var(--primary); }
    .stat-card.pending i { color: var(--pending); }
    .stat-card.approved i { color: var(--approved); }
    .stat-card.rejected i { color: var(--rejected); }
    
    .stat-card h3 {
        font-size: 2.2rem;
        margin-bottom: 8px;
        color: var(--text-dark);
        font-weight: 700;
    }
    
    .stat-card p {
        color: var(--text-light);
        font-weight: 500;
        font-size: 1rem;
    }
    
    .table-container {
        background: white;
        border-radius: 12px;
        box-shadow: 0 4px 6px rgba(76, 175, 80, 0.1);
        padding: 25px;
        overflow-x: auto;
        margin-bottom: 30px;
        border: 1px solid var(--border-light);
    }
    
    table {
        width: 100%;
        border-collapse: collapse;
        min-width: 1000px;
    }
    
    thead {
        background: linear-gradient(135deg, var(--primary-light), var(--primary));
        color: white;
    }
    
    th {
        padding: 18px 15px;
        text-align: left;
        font-weight: 600;
        border: none;
    }
    
    td {
        padding: 15px;
        text-align: left;
        border-bottom: 1px solid var(--border-light);
    }
    
    tbody tr {
        transition: all 0.3s ease;
    }
    
    tbody tr:hover {
        background-color: rgba(129, 199, 132, 0.1);
        transform: scale(1.01);
    }
    
    .plastic-img {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(76, 175, 80, 0.2);
        border: 2px solid var(--border-light);
        transition: transform 0.3s ease;
    }
    
    .plastic-img:hover {
        transform: scale(1.05);
    }
    
    .status {
        padding: 8px 16px;
        border-radius: 20px;
        font-size: 0.85rem;
        font-weight: 600;
        text-transform: capitalize;
        display: inline-block;
        text-align: center;
        min-width: 100px;
        letter-spacing: 0.5px;
    }
    
    .status-pending {
        background-color: #FFF3E0;
        color: #EF6C00;
        border: 1px solid #FFCC80;
    }
    
    .status-approved {
        background-color: #E8F5E9;
        color: var(--approved);
        border: 1px solid #A5D6A7;
    }
    
    .status-rejected {
        background-color: #FFEBEE;
        color: var(--rejected);
        border: 1px solid #EF9A9A;
    }
    
    .status-processing {
        background-color: #E3F2FD;
        color: var(--processing);
        border: 1px solid #90CAF9;
    }
    
    .center-name {
        font-weight: 600;
        color: var(--text-dark);
        padding: 6px 12px;
        background: rgba(129, 199, 132, 0.1);
        border-radius: 6px;
        display: inline-block;
    }
    
    .center-action {
        padding: 8px 16px;
        border-radius: 6px;
        font-size: 0.85rem;
        font-weight: 600;
        display: inline-block;
        text-align: center;
    }
    
    .action-scheduled {
        background-color: #E8F5E9;
        color: var(--approved);
        border: 1px solid #A5D6A7;
    }
    
    .action-pending {
        background-color: #FFF3E0;
        color: var(--pending);
        border: 1px solid #FFCC80;
    }
    
    .action-completed {
        background-color: #E3F2FD;
        color: var(--processing);
        border: 1px solid #90CAF9;
    }
    
    footer {
        text-align: center;
        margin-top: 40px;
        padding: 25px;
        color: var(--text-light);
        font-size: 0.9rem;
        border-top: 2px solid var(--border-light);
        background: white;
        border-radius: 12px;
        box-shadow: 0 4px 6px rgba(76, 175, 80, 0.1);
    }
    
    .no-data {
        text-align: center;
        padding: 60px 40px;
        color: var(--text-light);
    }
    
    .no-data i {
        font-size: 4rem;
        margin-bottom: 20px;
        color: var(--primary-light);
        opacity: 0.7;
    }
    
    .no-data h3 {
        font-size: 1.5rem;
        margin-bottom: 10px;
        color: var(--text-dark);
    }
    
    @media (max-width: 768px) {
        .stats-cards {
            grid-template-columns: repeat(2, 1fr);
        }
        
        .header-content {
            flex-direction: column;
            gap: 15px;
            text-align: center;
        }
        
        .controls {
            flex-wrap: wrap;
            justify-content: center;
        }
        
        .dashboard-header {
            flex-direction: column;
            gap: 15px;
            text-align: center;
        }
    }
</style>
</head>
<body>
    <header>
    <%
    String usermail = session.getAttribute("useremail").toString();
    String username=session.getAttribute("username").toString();
    %>
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    <i class="fas fa-recycle"></i>
                    <h1>Eco<span>Cycle</span></h1>
                </div>
                <div class="user-info">
                    <i class="fas fa-user-circle"></i>
                    <span><%= usermail%></span>
                </div>
            </div>
        </div>
    </header>
    
    <div class="container">
        <div class="dashboard-header">
            <h2><i class="fas fa-industry"></i> Recycling Center Status Dashboard</h2>
        </div>        
        <div class="table-container">
            <table>
                <thead>
                   <tr>
                       <th>ID</th>
                       <th>Name</th>
                       <th>Contact</th>
                       <th>Location</th>
                       <th>Plastic Image</th>
                       <th>Status</th>
                       <th>Center Name</th>
                       <th>Center Action</th>
                   </tr>
                </thead>
                <tbody>
                <%
                Connection con=null;
                int totalCount = 0;
                int pendingCount = 0;
                int approvedCount = 0;
                int rejectedCount = 0;
                
                try {
                    con=Database.create();
                    String sql="SELECT * FROM `plastic_driven`.`upload_request` where name=?";
                    PreparedStatement pstmt=con.prepareStatement(sql);  
                    pstmt.setString(1, username);
                    ResultSet rs=pstmt.executeQuery();
                    
                    while(rs.next()) {
                        totalCount++;
                        String status = rs.getString(6);
                        
                        if ("pending".equals(status)) {
                            pendingCount++;
                        } else if ("approved".equals(status)) {
                            approvedCount++;
                        } else if ("rejected".equals(status)) {
                            rejectedCount++;
                        }
                %>
                    <tr>
                        <td><strong><%=rs.getString(1) %></strong></td>
                        <td><%=rs.getString(2) %></td>
                        <td><%=rs.getString(3) %></td>
                        <td><%=rs.getString(4) %></td>
                        <td>
                            <img src="asserts/<%= rs.getString(5) %>" class="plastic-img" alt="Plastic Waste" />
                        </td>
                        <td>
                            <span class="status status-<%=rs.getString(6) %>"><%=rs.getString(6) %></span>
                        </td>
                        <td>
                            <span class="center-name"><%=rs.getString(7) != null ? rs.getString(7) : "Not Assigned" %></span>
                        </td>
                        <td>
                            <span class="center-action action-<%=rs.getString(8) != null ? rs.getString(8) : "pending" %>">
                                <%=rs.getString(8) != null ? rs.getString(8) : "Pending Assignment" %>
                            </span>
                        </td>
                    </tr>
                <%  
                    }
                } catch(Exception e) {
                %>
                    <tr>
                        <td colspan="8" class="no-data">
                            <i class="fas fa-exclamation-triangle"></i>
                            <h3>Error Loading Data</h3>
                            <p><%= e.getMessage() %></p>
                        </td>
                    </tr>
                <%
                }
                %>
                
                <% if (totalCount == 0) { %>
                    <tr>
                        <td colspan="8" class="no-data">
                            <i class="fas fa-inbox"></i>
                            <h3>No Data Available</h3>
                            <p>There are currently no recycling center requests to display.</p>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
        
        <footer>
            <p>EcoCycle Waste Management System &copy; 2025 | Sustainable Recycling Solutions</p>
        </footer>
    </div>
    
    <script>
        // Update statistics cards with actual counts
        document.getElementById('totalCount').textContent = '<%= totalCount %>';
        document.getElementById('pendingCount').textContent = '<%= pendingCount %>';
        document.getElementById('approvedCount').textContent = '<%= approvedCount %>';
        document.getElementById('rejectedCount').textContent = '<%= rejectedCount %>';
        
        // Add interactive functionality
        document.addEventListener('DOMContentLoaded', function() {
            // Add row click functionality for potential detail views
            const tableRows = document.querySelectorAll('tbody tr');
            tableRows.forEach(row => {
                row.addEventListener('click', function() {
                    // This could open a modal with detailed information
                    console.log('Row clicked:', this);
                });
            });
            // Add animation to stat cards on load
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach((card, index) => {
                card.style.animation = `fadeInUp 0.6s ease ${index * 0.1}s both`;
            });
        });
    </script>
</body>
</html>