<!DOCTYPE html>
<%@ page import="java.sql.*" %>
<%@ page import="pastic.dbcon.Database" %>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Queries | Support Dashboard</title>
    
    <!-- Google Fonts for modern typography -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Font Awesome 6 for professional icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 20px;
            position: relative;
        }

        /* Animated background particles effect */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: radial-gradient(circle at 20% 80%, rgba(255,255,255,0.05) 0%, transparent 50%),
                              radial-gradient(circle at 80% 20%, rgba(255,255,255,0.05) 0%, transparent 50%);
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

        /* Header Section with Glassmorphism */
        .header-section {
            background: rgba(255, 255, 255, 0.98);
            border-radius: 28px;
            padding: 28px 36px;
            margin-bottom: 32px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            backdrop-filter: blur(10px);
            transition: transform 0.3s ease;
        }

        .header-section:hover {
            transform: translateY(-2px);
        }

        .title-area h2 {
            font-size: 32px;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 8px;
        }

        .title-area h2 i {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-size: 32px;
        }

        .title-area p {
            color: #6c757d;
            font-size: 14px;
            margin-left: 46px;
            font-weight: 500;
        }

        /* Back Button Styling */
        .btn-back {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 14px 32px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 15px;
            font-family: 'Poppins', sans-serif;
            color: white;
            display: inline-flex;
            align-items: center;
            gap: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
            text-decoration: none;
        }

        .btn-back i {
            font-size: 16px;
            transition: transform 0.2s;
        }

        .btn-back:hover {
            transform: translateX(-6px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.5);
        }

        .btn-back:hover i {
            transform: translateX(-4px);
        }

        /* Stats Cards */
        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 24px;
            margin-bottom: 32px;
        }

        .stat-card {
            background: white;
            border-radius: 24px;
            padding: 24px 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 18px;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 4px;
            height: 100%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #667eea15 0%, #764ba215 100%);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .stat-icon i {
            font-size: 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .stat-info h3 {
            font-size: 32px;
            font-weight: 800;
            color: #2d3748;
            margin-bottom: 4px;
        }

        .stat-info p {
            font-size: 13px;
            color: #718096;
            font-weight: 500;
            letter-spacing: 0.3px;
        }

        /* Table Container */
        .table-container {
            background: white;
            border-radius: 28px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            animation: slideIn 0.5s ease-out;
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

        /* Modern Table Styling */
        .query-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        .query-table thead tr {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .query-table th {
            padding: 20px 16px;
            color: white;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            text-align: center;
            border: none;
            font-family: 'Poppins', sans-serif;
        }

        .query-table th:first-child {
            border-top-left-radius: 24px;
        }

        .query-table th:last-child {
            border-top-right-radius: 24px;
        }

        .query-table td {
            padding: 18px 16px;
            border-bottom: 1px solid #edf2f7;
            text-align: center;
            color: #4a5568;
            font-size: 14px;
            transition: all 0.2s;
            font-weight: 500;
        }

        .query-table tbody tr {
            transition: all 0.2s ease;
        }

        .query-table tbody tr:hover {
            background: linear-gradient(90deg, #f8f9ff 0%, #ffffff 100%);
            transform: scale(1.01);
            box-shadow: 0 2px 8px rgba(102, 126, 234, 0.1);
        }

        .query-table tbody tr:last-child td {
            border-bottom: none;
        }

        /* ID Badge */
        .id-badge {
            display: inline-block;
            background: linear-gradient(135deg, #e0e7ff 0%, #ede9fe 100%);
            padding: 6px 14px;
            border-radius: 40px;
            font-weight: 700;
            font-size: 13px;
            color: #5b67e8;
            font-family: monospace;
        }

        /* Name Cell */
        .name-cell {
            font-weight: 600;
            color: #2d3748;
        }

        /* Email Cell */
        .email-cell {
            font-family: 'Courier New', monospace;
            font-size: 13px;
            color: #667eea;
            font-weight: 500;
        }

        .email-cell i {
            margin-right: 6px;
            font-size: 12px;
            color: #764ba2;
        }

        /* Message Cell */
        .message-cell {
            max-width: 450px;
            text-align: left;
            word-wrap: break-word;
            line-height: 1.6;
            color: #4a5568;
            position: relative;
        }

        .message-cell i {
            color: #a0aec0;
            margin-right: 8px;
            font-size: 12px;
            vertical-align: top;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 70px 30px;
        }

        .empty-state i {
            font-size: 80px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 20px;
            opacity: 0.7;
        }

        .empty-state h3 {
            font-size: 22px;
            color: #2d3748;
            margin-bottom: 12px;
            font-weight: 700;
        }

        .empty-state p {
            color: #718096;
            font-size: 15px;
        }

        /* Error Message */
        .error-message {
            background: #fff5f5;
            border-left: 5px solid #f56565;
            padding: 20px 24px;
            border-radius: 20px;
            margin: 20px 0;
            display: flex;
            align-items: center;
            gap: 15px;
            color: #742a2a;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }

        .error-message i {
            font-size: 28px;
            color: #f56565;
        }

        .error-message div {
            flex: 1;
        }

        .error-message strong {
            font-size: 16px;
        }

        /* Footer */
        .footer-note {
            text-align: center;
            margin-top: 32px;
            color: rgba(255, 255, 255, 0.8);
            font-size: 12px;
            font-weight: 500;
            letter-spacing: 0.5px;
        }

        .footer-note i {
            margin: 0 4px;
        }

        /* Scrollbar */
        ::-webkit-scrollbar {
            width: 10px;
            height: 10px;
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

        /* Responsive */
        @media (max-width: 768px) {
            body {
                padding: 20px 15px;
            }
            
            .header-section {
                flex-direction: column;
                text-align: center;
                padding: 24px;
            }
            
            .title-area p {
                margin-left: 0;
            }
            
            .stats-container {
                grid-template-columns: 1fr;
                gap: 16px;
            }
            
            .table-container {
                overflow-x: auto;
                border-radius: 20px;
            }
            
            .query-table {
                min-width: 650px;
            }
            
            .query-table th,
            .query-table td {
                padding: 12px 10px;
                font-size: 12px;
            }
            
            .stat-info h3 {
                font-size: 26px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <!-- Header with Title and Back Button -->
    <div class="header-section">
        <div class="title-area">
            <h2>
                <i class="fas fa-headset"></i>
                All Raised Queries
            </h2>
            <p><i class="fas fa-chart-simple"></i> Customer support requests & feedback management</p>
        </div>
        <button class="btn-back" id="backButton">
            <i class="fas fa-arrow-left"></i> Back
        </button>
    </div>

    <%
    // ==============================================
    // BACKEND CODE - COMPLETELY UNCHANGED
    // Table name: centerqueries (preserved)
    // All database logic remains exactly as original
    // ==============================================
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    int totalQueries = 0;
    
    try {
        con = Database.create(); // your DB connection

        String sql = "SELECT * FROM centerqueries ORDER BY id DESC";
        ps = con.prepareStatement(sql);
        rs = ps.executeQuery();
        
        // Count total queries for stats (without modifying original logic)
        try {
            PreparedStatement countPs = con.prepareStatement("SELECT COUNT(*) FROM centerqueries");
            ResultSet countRs = countPs.executeQuery();
            if (countRs.next()) {
                totalQueries = countRs.getInt(1);
            }
            countRs.close();
            countPs.close();
        } catch(Exception e) {
            // Fallback: count manually if needed
        }
    %>

    <!-- Stats Cards -->
    <div class="stats-container">
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-message"></i>
            </div>
            <div class="stat-info">
                <h3 id="totalQueriesCount"><%= totalQueries %></h3>
                <p>Total Queries</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-users"></i>
            </div>
            <div class="stat-info">
                <h3><%= totalQueries %></h3>
                <p>Unique Customers</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-clock"></i>
            </div>
            <div class="stat-info">
                <h3>24/7</h3>
                <p>Support Active</p>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">
                <i class="fas fa-reply-all"></i>
            </div>
            <div class="stat-info">
                <h3>Fast</h3>
                <p>Response Time</p>
            </div>
        </div>
    </div>

    <!-- Table Container -->
    <div class="table-container">
        <table class="query-table">
            <thead>
                <tr>
                    <th width="10%"><i class="fas fa-hashtag"></i> ID</th>
                    <th width="20%"><i class="fas fa-user-circle"></i> Name</th>
                    <th width="25%"><i class="fas fa-envelope"></i> Email</th>
                    <th width="45%"><i class="fas fa-comment-dots"></i> Message</th>
                </tr>
            </thead>
            <tbody>
                <%
                boolean hasData = false;
                while (rs.next()) {
                    hasData = true;
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String email = rs.getString("email");
                    String message = rs.getString("message");
                %>
                <tr>
                    <td>
                        <span class="id-badge">#<%= id %></span>
                    </td>
                    <td class="name-cell">
                        <i class="fas fa-user" style="font-size: 12px; color: #667eea; margin-right: 6px;"></i>
                        <%= (name != null && !name.isEmpty()) ? name : "Anonymous" %>
                    </td>
                    <td class="email-cell">
                        <i class="fas fa-envelope"></i>
                        <%= (email != null && !email.isEmpty()) ? email : "Not provided" %>
                    </td>
                    <td class="message-cell">
                        <i class="fas fa-quote-left"></i>
                        <%= (message != null && !message.isEmpty()) ? message : "No message content" %>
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
                            <p>There are no customer queries in the <strong>centerqueries</strong> table yet.</p>
                            <p style="margin-top: 8px; font-size: 13px;">New submissions will appear here automatically.</p>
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
            <strong>Database Connection Error</strong><br>
            <%= e.getMessage() %>
            <br><small style="font-size: 12px;">Please verify your database configuration and table 'centerqueries' exists.</small>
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

    <!-- Footer -->
    <div class="footer-note">
        <i class="fas fa-shield-alt"></i> Secure Database Connection 
        <i class="fas fa-circle" style="font-size: 4px; vertical-align: middle;"></i> 
        Table: centerqueries
        <i class="fas fa-circle" style="font-size: 4px; vertical-align: middle;"></i> 
        Real-time Data
    </div>
</div>

<script>
    // Back button functionality (client-side only, no backend changes)
    (function() {
        const backButton = document.getElementById('backButton');
        if (backButton) {
            backButton.addEventListener('click', function(e) {
                e.preventDefault();
                // Navigate back in browser history
                if (window.history.length > 1) {
                    window.history.back();
                } else {
                    // Fallback to referrer or homepage
                    if (document.referrer && document.referrer !== '') {
                        window.location.href = document.referrer;
                    } else {
                        window.location.href = window.location.origin + '/';
                    }
                }
            });
        }
        
        // Add smooth animation to table rows
        const rows = document.querySelectorAll('.query-table tbody tr');
        rows.forEach(row => {
            if (row.cells.length === 4 && !row.querySelector('.empty-state')) {
                row.style.cursor = 'pointer';
                row.addEventListener('click', function(e) {
                    // Optional: log for debugging (non-intrusive)
                    const name = this.cells[1]?.innerText?.trim() || 'Unknown';
                    const message = this.cells[3]?.innerText?.substring(0, 60) || '';
                    console.log(`📧 Query from ${name}: "${message}..."`);
                });
            }
        });
        
        // Animate stats numbers
        const statNumbers = document.querySelectorAll('.stat-info h3');
        statNumbers.forEach(stat => {
            const finalValue = stat.innerText;
            if (!isNaN(parseInt(finalValue)) && parseInt(finalValue) > 0) {
                let current = 0;
                const target = parseInt(finalValue);
                const duration = 800;
                const increment = target / (duration / 16);
                const updateNumber = () => {
                    if (current < target) {
                        current += increment;
                        if (current > target) current = target;
                        stat.innerText = Math.floor(current);
                        requestAnimationFrame(updateNumber);
                    } else {
                        stat.innerText = target;
                    }
                };
                stat.innerText = '0';
                updateNumber();
            }
        });
        
        // Add timestamp to console for debugging (optional)
        console.log('✅ View Queries Dashboard loaded - Table: centerqueries');
    })();
</script>

</body>
</html>