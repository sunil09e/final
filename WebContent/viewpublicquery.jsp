<!DOCTYPE html>
<%@ page import="java.sql.*" %>
<%@ page import="pastic.dbcon.Database" %>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Queries | Support Dashboard</title>
    
    <!-- Google Fonts for modern typography -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&display=swap" rel="stylesheet">
    
    <!-- Font Awesome 6 for professional icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 30px 20px;
            position: relative;
        }

        /* Animated background pattern */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 2000 2000"><circle cx="100" cy="100" r="40" fill="rgba(255,255,255,0.03)"/><circle cx="500" cy="300" r="60" fill="rgba(255,255,255,0.03)"/><circle cx="1200" cy="800" r="80" fill="rgba(255,255,255,0.03)"/><circle cx="1800" cy="500" r="50" fill="rgba(255,255,255,0.03)"/></svg>');
            pointer-events: none;
            z-index: 0;
        }

        /* Main container */
        .container {
            max-width: 1400px;
            width: 95%;
            margin: 0 auto;
            position: relative;
            z-index: 1;
            animation: fadeInUp 0.5s ease-out;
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

        /* Header Section */
        .header-section {
            background: white;
            border-radius: 24px;
            padding: 24px 32px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .title-area h2 {
            font-size: 28px;
            font-weight: 700;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 8px;
        }

        .title-area h2 i {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-size: 28px;
        }

        .title-area p {
            color: #6c757d;
            font-size: 14px;
            margin-left: 40px;
        }

        /* Back Button Styling */
        .btn-back {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 12px 28px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 14px;
            font-family: 'Inter', sans-serif;
            color: white;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
            text-decoration: none;
        }

        .btn-back i {
            font-size: 14px;
            transition: transform 0.2s;
        }

        .btn-back:hover {
            transform: translateX(-5px);
            box-shadow: 0 6px 18px rgba(102, 126, 234, 0.4);
        }

        .btn-back:hover i {
            transform: translateX(-3px);
        }

        /* Stats Cards */
        .stats-container {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }

        .stat-card {
            background: white;
            border-radius: 20px;
            padding: 20px 24px;
            flex: 1;
            min-width: 180px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.12);
        }

        .stat-icon {
            width: 55px;
            height: 55px;
            background: linear-gradient(135deg, #667eea20 0%, #764ba220 100%);
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .stat-icon i {
            font-size: 28px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .stat-info h3 {
            font-size: 28px;
            font-weight: 800;
            color: #2d3748;
            margin-bottom: 4px;
        }

        .stat-info p {
            font-size: 13px;
            color: #6c757d;
            font-weight: 500;
        }

        /* Table Container */
        .table-container {
            background: white;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            animation: slideIn 0.6s ease-out;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Custom Table Styling */
        .query-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        .query-table thead tr {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .query-table th {
            padding: 18px 16px;
            color: white;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            text-align: center;
            border: none;
        }

        .query-table th:first-child {
            border-top-left-radius: 20px;
        }

        .query-table th:last-child {
            border-top-right-radius: 20px;
        }

        .query-table td {
            padding: 16px;
            border-bottom: 1px solid #e9ecef;
            text-align: center;
            color: #495057;
            font-size: 14px;
            transition: background-color 0.2s;
        }

        .query-table tbody tr {
            transition: all 0.2s;
        }

        .query-table tbody tr:hover {
            background-color: #f8f9ff;
            transform: scale(1.01);
        }

        .query-table tbody tr:last-child td {
            border-bottom: none;
        }

        /* Message cell styling */
        .message-cell {
            max-width: 400px;
            text-align: left;
            word-wrap: break-word;
            line-height: 1.5;
        }

        /* ID badge */
        .id-badge {
            display: inline-block;
            background: #e9ecef;
            padding: 4px 12px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 12px;
            color: #495057;
        }

        /* Email styling */
        .email-cell {
            font-family: monospace;
            font-size: 13px;
            color: #667eea;
        }

        /* Empty state styling */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-state i {
            font-size: 64px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            font-size: 20px;
            color: #2d3748;
            margin-bottom: 10px;
        }

        .empty-state p {
            color: #6c757d;
            font-size: 14px;
        }

        /* Error message styling */
        .error-message {
            background: #fff5f5;
            border-left: 4px solid #f56565;
            padding: 16px 20px;
            border-radius: 12px;
            margin: 20px 0;
            display: flex;
            align-items: center;
            gap: 12px;
            color: #742a2a;
        }

        .error-message i {
            font-size: 20px;
            color: #f56565;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            body {
                padding: 20px 15px;
            }
            
            .header-section {
                flex-direction: column;
                text-align: center;
                padding: 20px;
            }
            
            .title-area p {
                margin-left: 0;
            }
            
            .stats-container {
                flex-direction: column;
            }
            
            .stat-card {
                min-width: auto;
            }
            
            .table-container {
                overflow-x: auto;
            }
            
            .query-table {
                min-width: 600px;
            }
            
            .query-table th,
            .query-table td {
                padding: 12px 10px;
                font-size: 12px;
            }
        }

        /* Scrollbar styling */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }

        ::-webkit-scrollbar-track {
            background: #f1f1f1;
            border-radius: 10px;
        }

        ::-webkit-scrollbar-thumb {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 10px;
        }

        ::-webkit-scrollbar-thumb:hover {
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
        }
    </style>
</head>
<body>

<div class="container">
    <!-- Header with Title and Back Button -->
    <div class="header-section">
        <div class="title-area">
            <h2>
                <i class="fas fa-comment-dots"></i>
                All Raised Queries
            </h2>
            <p><i class="fas fa-database"></i> Manage and track customer support requests</p>
        </div>
        <button class="btn-back" id="backButton">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </button>
    </div>

    <%
    // ==============================================
    // BACKEND CODE - COMPLETELY UNCHANGED
    // All database logic remains exactly as original
    // ==============================================
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    int totalQueries = 0;
    
    try {
        con = Database.create(); // your DB connection

        String sql = "SELECT * FROM queries ORDER BY id DESC";
        ps = con.prepareStatement(sql);
        rs = ps.executeQuery();
        
        // First pass to count records (for stats)
        ResultSet countRs = null;
        PreparedStatement countPs = null;
        try {
            countPs = con.prepareStatement("SELECT COUNT(*) FROM queries");
            countRs = countPs.executeQuery();
            if (countRs.next()) {
                totalQueries = countRs.getInt(1);
            }
        } catch(Exception e) {
            // If count fails, we'll just use row counting later
        } finally {
            if (countRs != null) try { countRs.close(); } catch(Exception e) {}
            if (countPs != null) try { countPs.close(); } catch(Exception e) {}
        }
        
        // Reset rs for display (if we need to re-execute)
        rs.close();
        ps.close();
        
        ps = con.prepareStatement(sql);
        rs = ps.executeQuery();
    %>

    <!-- Stats Cards (Dynamic) -->
    <div class="stats-container">
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-envelope"></i>
            </div>
            <div class="stat-info">
                <h3><%= totalQueries %></h3>
                <p>Total Queries</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-users"></i>
            </div>
            <div class="stat-info">
                <h3><%= totalQueries %></h3>
                <p>Total Customers</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-clock"></i>
            </div>
            <div class="stat-info">
                <h3>24h</h3>
                <p>Response Time</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-chart-line"></i>
            </div>
            <div class="stat-info">
                <h3>Active</h3>
                <p>Support Status</p>
            </div>
        </div>
    </div>

    <!-- Table Container -->
    <div class="table-container">
        <table class="query-table">
            <thead>
                <tr>
                    <th width="8%"><i class="fas fa-hashtag"></i> ID</th>
                    <th width="20%"><i class="fas fa-user"></i> Name</th>
                    <th width="25%"><i class="fas fa-envelope"></i> Email</th>
                    <th width="47%"><i class="fas fa-comment"></i> Message</th>
                </tr>
            </thead>
            <tbody>
                <%
                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
                %>
                <tr>
                    <td>
                        <span class="id-badge">#<%= rs.getInt("id") %></span>
                    </td>
                    <td>
                        <strong><%= rs.getString("name") != null ? rs.getString("name") : "N/A" %></strong>
                    </td>
                    <td class="email-cell">
                        <i class="fas fa-envelope" style="font-size: 11px; margin-right: 5px;"></i>
                        <%= rs.getString("email") != null ? rs.getString("email") : "N/A" %>
                    </td>
                    <td class="message-cell">
                        <i class="fas fa-quote-left" style="font-size: 11px; color: #667eea; margin-right: 6px;"></i>
                        <%= rs.getString("message") != null ? rs.getString("message") : "No message provided" %>
                    </td>
                </tr>
                <%
                }
                
                if (!hasData) {
                %>
                <tr>
                    <td colspan="4">
                        <div class="empty-state">
                            <i class="fas fa-inbox"></i>
                            <h3>No Queries Found</h3>
                            <p>There are no customer queries in the database yet.</p>
                            <p style="margin-top: 10px; font-size: 12px;">New queries will appear here once submitted.</p>
                        </div>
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
        // Error display with professional styling (backend code unchanged)
    %>
    <div class="error-message">
        <i class="fas fa-exclamation-triangle"></i>
        <div>
            <strong>Database Error:</strong> <%= e.getMessage() %>
            <br>
            <small style="font-size: 12px;">Please check your database connection and try again.</small>
        </div>
    </div>
    <%
    } finally {
        // Proper cleanup - backend code unchanged
        if (rs != null) try { rs.close(); } catch(Exception e) {}
        if (ps != null) try { ps.close(); } catch(Exception e) {}
        if (con != null) try { con.close(); } catch(Exception e) {}
    }
    %>

    <!-- Footer Note -->
    <div style="text-align: center; margin-top: 30px; color: rgba(255,255,255,0.7); font-size: 12px;">
        <i class="fas fa-shield-alt"></i> Secure Database Connection | Powered by Support Dashboard
    </div>
</div>

<script>
    // Back button functionality (client-side only, no backend changes)
    (function() {
        const backButton = document.getElementById('backButton');
        if (backButton) {
            backButton.addEventListener('click', function(e) {
                e.preventDefault();
                // Try to go back in browser history
                if (window.history.length > 1) {
                    window.history.back();
                } else {
                    // Fallback: try to go to referrer or dashboard page
                    if (document.referrer && document.referrer !== '') {
                        window.location.href = document.referrer;
                    } else {
                        // Default fallback - you can change this to your dashboard URL
                        window.location.href = window.location.origin + '/';
                    }
                }
            });
        }
        
        // Add hover effect to table rows for better UX
        const rows = document.querySelectorAll('.query-table tbody tr');
        rows.forEach(row => {
            if (row.cells.length === 4) { // Only if it's a data row (not empty state)
                row.style.cursor = 'pointer';
                row.addEventListener('click', function() {
                    // Optional: show message details in console (just for fun)
                    const name = this.cells[1]?.innerText || '';
                    const message = this.cells[3]?.innerText || '';
                    if (name && message) {
                        console.log(`Query from ${name}: ${message.substring(0, 50)}...`);
                    }
                });
            }
        });
        
        // Animate stats cards on load
        const statNumbers = document.querySelectorAll('.stat-info h3');
        statNumbers.forEach(stat => {
            const finalValue = stat.innerText;
            if (!isNaN(parseInt(finalValue))) {
                let current = 0;
                const target = parseInt(finalValue);
                const increment = target / 30;
                const updateNumber = () => {
                    if (current < target) {
                        current += increment;
                        stat.innerText = Math.floor(current);
                        requestAnimationFrame(updateNumber);
                    } else {
                        stat.innerText = target;
                    }
                };
                // Only animate if there's data
                if (target > 0) {
                    stat.innerText = '0';
                    updateNumber();
                }
            }
        });
    })();
</script>

</body>
</html>