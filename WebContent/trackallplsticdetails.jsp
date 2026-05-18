<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="pastic.dbcon.Database" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Track All Public Request Details</title>
</head>
<body>

<h2>Track All Public Request Details</h2>

<table border="1" cellpadding="8">
<thead>
   <tr>
       <th>Id</th>
       <th>Contributor Name</th>
       <th>Contact Number</th>
       <th>Location</th>
       <th>Plastic Image</th>
       <th>Status</th>
       <th>Center Name</th>
       <th>Center Actions</th>
   </tr>
</thead>

<tbody>
<%
Connection con = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    con = Database.create();
    String sql = "SELECT * FROM plastic_driven.upload_request";
    pstmt = con.prepareStatement(sql);
    rs = pstmt.executeQuery();

    while (rs.next()) { 
%>

<tr>
    <td><%= rs.getString(1) %></td>
    <td><%= rs.getString(2) %></td>
    <td><%= rs.getString(3) %></td>
    <td><%= rs.getString(4) %></td>

         <td>
                            <img src="asserts/<%= rs.getString(5) %>" class="plastic-img" alt="Plastic Waste"  width="100" height="100"/>
                        </td>

    <td><%= rs.getString(6) %></td>
    <td><%= rs.getString(7) %></td>
    <td><%= rs.getString(8) %></td>
</tr>

<%
    }
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>
</tbody>
</table>

</body>
</html>
 --%>
 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="pastic.dbcon.Database" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Track Public Requests | Plastic Driven</title>
<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Inter', sans-serif;
        background: linear-gradient(135deg, #43a047 0%, #2e7d32 100%);
        min-height: 100vh;
        padding: 40px 20px;
        position: relative;
    }

    .back-button-container {
        max-width: 1400px;
        margin: 0 auto 20px auto;
    }

    .back-btn {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        padding: 12px 24px;
        background: white;
        color: #2e7d32;
        text-decoration: none;
        border-radius: 50px;
        font-weight: 600;
        font-size: 14px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        transition: all 0.3s ease;
        border: 2px solid transparent;
    }

    .back-btn i {
        font-size: 16px;
        transition: transform 0.3s ease;
    }

    .back-btn:hover {
        background: #2e7d32;
        color: white;
        transform: translateX(-5px);
        box-shadow: 0 6px 20px rgba(46, 125, 50, 0.3);
        border-color: white;
    }

    .back-btn:hover i {
        transform: translateX(-3px);
    }

    .container {
        max-width: 1400px;
        margin: 0 auto;
        background: rgba(255, 255, 255, 0.95);
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        backdrop-filter: blur(10px);
        overflow: hidden;
        border: 1px solid rgba(255, 255, 255, 0.2);
    }

    .header {
        background: linear-gradient(135deg, #43a047 0%, #2e7d32 100%);
        color: white;
        padding: 30px 40px;
    }

    .header h2 {
        font-size: 28px;
        font-weight: 600;
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .header h2 i {
        font-size: 32px;
    }

    .header p {
        font-size: 16px;
        opacity: 0.9;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .header p i {
        font-size: 18px;
    }

    .table-wrapper {
        padding: 30px;
        overflow-x: auto;
    }

    .status-badge {
        padding: 6px 12px;
        border-radius: 50px;
        font-size: 12px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        display: inline-block;
    }

    .status-pending {
        background: #fff3e0;
        color: #e65100;
    }

    .status-approved {
        background: #e8f5e8;
        color: #2e7d32;
    }

    .status-rejected {
        background: #ffebee;
        color: #c62828;
    }

    .status-completed {
        background: #e8f5e9;
        color: #1b5e20;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        border-radius: 16px;
        overflow: hidden;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
    }

    thead tr {
        background: linear-gradient(135deg, #f1f8e9 0%, #dcedc8 100%);
    }

    th {
        padding: 18px 16px;
        text-align: left;
        font-weight: 600;
        font-size: 14px;
        color: #1b5e20;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        border-bottom: 2px solid #a5d6a7;
    }

    td {
        padding: 16px;
        border-bottom: 1px solid #c8e6c9;
        color: #2e3b4e;
        font-size: 14px;
    }

    tbody tr {
        transition: all 0.3s ease;
    }

    tbody tr:hover {
        background-color: #f1f8e9;
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(46, 125, 50, 0.1);
    }

    .plastic-img {
        width: 80px;
        height: 80px;
        border-radius: 12px;
        object-fit: cover;
        border: 3px solid #fff;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        transition: all 0.3s ease;
    }

    .plastic-img:hover {
        transform: scale(1.5);
        box-shadow: 0 8px 20px rgba(46, 125, 50, 0.3);
        z-index: 100;
        cursor: zoom-in;
    }

    .action-badge {
        padding: 8px 12px;
        background: linear-gradient(135deg, #43a047 0%, #2e7d32 100%);
        color: white;
        border-radius: 8px;
        font-size: 12px;
        font-weight: 500;
        display: inline-flex;
        align-items: center;
        gap: 5px;
        box-shadow: 0 2px 5px rgba(46, 125, 50, 0.2);
    }

    .action-badge i {
        font-size: 12px;
    }

    .contact-info {
        display: flex;
        align-items: center;
        gap: 5px;
        color: #2e3b4e;
    }

    .contact-info i {
        color: #43a047;
        font-size: 14px;
    }

    .location-info {
        display: flex;
        align-items: center;
        gap: 5px;
        max-width: 200px;
    }

    .location-info i {
        color: #f57c00;
        font-size: 14px;
        flex-shrink: 0;
    }

    .location-info span {
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }

    .center-info {
        display: flex;
        align-items: center;
        gap: 5px;
    }

    .center-info i {
        color: #43a047;
    }

    .no-data {
        text-align: center;
        padding: 50px;
        color: #6c757d;
    }

    .no-data i {
        font-size: 48px;
        margin-bottom: 15px;
        color: #a5d6a7;
    }

    .no-data p {
        font-size: 16px;
    }

    .error-message {
        background: #ffebee;
        color: #c62828;
        padding: 15px 20px;
        border-radius: 10px;
        margin: 20px;
        display: flex;
        align-items: center;
        gap: 10px;
        border-left: 4px solid #c62828;
    }

    .error-message i {
        font-size: 20px;
    }

    .stats-container {
        display: flex;
        gap: 20px;
        margin-top: 15px;
    }

    .stat-item {
        background: rgba(255, 255, 255, 0.2);
        padding: 8px 16px;
        border-radius: 50px;
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 8px;
        backdrop-filter: blur(5px);
    }

    .stat-item i {
        font-size: 16px;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        body {
            padding: 20px 10px;
        }

        .header {
            padding: 20px;
        }
        
        .header h2 {
            font-size: 22px;
        }
        
        .table-wrapper {
            padding: 15px;
        }
        
        th {
            padding: 12px 10px;
            font-size: 12px;
        }
        
        td {
            padding: 12px 10px;
            font-size: 13px;
        }
        
        .plastic-img {
            width: 60px;
            height: 60px;
        }

        .stats-container {
            flex-wrap: wrap;
            gap: 10px;
        }

        .back-btn {
            padding: 10px 20px;
            font-size: 13px;
        }
    }
</style>
</head>
<body>

<div class="back-button-container">
    <a href="javascript:history.back()" class="back-btn">
        <i class="fas fa-arrow-left"></i>
        Back to Previous Page
    </a>
</div>

<div class="container">
    <div class="header">
        <h2>
            <i class="fas fa-leaf"></i>
            Track Public Requests
        </h2>
        <p>
            <i class="fas fa-recycle"></i>
            Monitor and manage all plastic waste collection requests
        </p>
        <div class="stats-container">
            <div class="stat-item">
                <i class="fas fa-clock"></i>
                <span>Pending: 
                    <%
                    // You can add logic here to count pending requests
                    %>
                </span>
            </div>
            <div class="stat-item">
                <i class="fas fa-check-circle"></i>
                <span>Completed: </span>
            </div>
            <div class="stat-item">
                <i class="fas fa-truck"></i>
                <span>Total Requests: </span>
            </div>
        </div>
    </div>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th><i class="fas fa-hashtag" style="margin-right: 5px;"></i> ID</th>
                    <th><i class="fas fa-user" style="margin-right: 5px;"></i> Contributor</th>
                    <th><i class="fas fa-phone" style="margin-right: 5px;"></i> Contact</th>
                    <th><i class="fas fa-map-marker-alt" style="margin-right: 5px;"></i> Location</th>
                    <th><i class="fas fa-image" style="margin-right: 5px;"></i> Plastic Image</th>
                    <th><i class="fas fa-clock" style="margin-right: 5px;"></i> Status</th>
                    <th><i class="fas fa-building" style="margin-right: 5px;"></i> Center Name</th>
                    <th><i class="fas fa-tasks" style="margin-right: 5px;"></i> Actions</th>
                </tr>
            </thead>

            <tbody>
            <%
            Connection con = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;

            try {
                con = Database.create();
                String sql = "SELECT * FROM plastic_driven.upload_request";
                pstmt = con.prepareStatement(sql);
                rs = pstmt.executeQuery();

                boolean hasData = false;
                while (rs.next()) { 
                    hasData = true;
                    String status = rs.getString(6);
                    String statusClass = "";
                    String statusIcon = "";
                    
                    if (status != null) {
                        switch(status.toLowerCase()) {
                            case "pending":
                                statusClass = "status-pending";
                                statusIcon = "fa-clock";
                                break;
                            case "approved":
                                statusClass = "status-approved";
                                statusIcon = "fa-check-circle";
                                break;
                            case "rejected":
                                statusClass = "status-rejected";
                                statusIcon = "fa-times-circle";
                                break;
                            case "completed":
                                statusClass = "status-completed";
                                statusIcon = "fa-check-double";
                                break;
                            default:
                                statusClass = "status-pending";
                                statusIcon = "fa-clock";
                        }
                    }
            %>

            <tr>
                <td><strong>#<%= rs.getString(1) %></strong></td>
                <td>
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <div style="width: 32px; height: 32px; background: linear-gradient(135deg, #43a047 0%, #2e7d32 100%); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: white; font-weight: 600;">
                            <%= rs.getString(2) != null && rs.getString(2).length() > 0 ? rs.getString(2).substring(0, 1).toUpperCase() : "U" %>
                        </div>
                        <span><%= rs.getString(2) %></span>
                    </div>
                </td>
                <td>
                    <div class="contact-info">
                        <i class="fas fa-phone-alt"></i>
                        <span><%= rs.getString(3) %></span>
                    </div>
                </td>
                <td>
                    <div class="location-info" title="<%= rs.getString(4) %>">
                        <i class="fas fa-map-pin"></i>
                        <span><%= rs.getString(4) %></span>
                    </div>
                </td>
                <td>
                    <img src="asserts/<%= rs.getString(5) %>" class="plastic-img" alt="Plastic Waste" onerror="this.src='https://via.placeholder.com/80x80?text=No+Image'"/>
                </td>
                <td>
                    <span class="status-badge <%= statusClass %>">
                        <i class="fas <%= statusIcon %>" style="margin-right: 5px;"></i>
                        <%= rs.getString(6) %>
                    </span>
                </td>
                <td>
                    <div class="center-info">
                        <i class="fas fa-industry"></i>
                        <span><%= rs.getString(7) != null ? rs.getString(7) : "Not Assigned" %></span>
                    </div>
                </td>
                <td>
                    <span class="action-badge">
                        <i class="fas fa-cog"></i>
                        <%= rs.getString(8) != null ? rs.getString(8) : "View Details" %>
                    </span>
                </td>
            </tr>

            <%
                }
                if (!hasData) {
            %>
                <tr>
                    <td colspan="8">
                        <div class="no-data">
                            <i class="fas fa-seedling"></i>
                            <p>No requests found. Be the first to contribute!</p>
                        </div>
                    </td>
                </tr>
            <%
                }
            } catch (Exception e) {
            %>
                <tr>
                    <td colspan="8">
                        <div class="error-message">
                            <i class="fas fa-exclamation-circle"></i>
                            Error: <%= e.getMessage() %>
                        </div>
                    </td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>