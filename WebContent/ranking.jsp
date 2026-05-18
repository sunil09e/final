<%@ page import="java.sql.*" %>
<%@ page import="pastic.dbcon.Database" %>

<!DOCTYPE html>
<html>
<head>
    <title>Recycle Center Ranking</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #0a8f66;
            --primary-light: #0bc18a;
            --secondary: #2c3e50;
            --accent: #f1c40f;
            --light-bg: #f8f9fa;
            --card-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4efe9 100%);
            min-height: 100vh;
            padding: 20px;
            color: #333;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .header {
            text-align: center;
            margin-bottom: 40px;
            padding: 30px 20px;
            background: white;
            border-radius: 20px;
            box-shadow: var(--card-shadow);
            position: relative;
            overflow: hidden;
        }
        
        .header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--primary-light));
        }
        
        .header h1 {
            color: var(--secondary);
            font-size: 2.8rem;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }
        
        .header h1 i {
            color: var(--primary);
        }
        
        .header p {
            color: #666;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }
        
        .stats-summary {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 40px;
        }
        
        .stat-card {
            flex: 1;
            min-width: 200px;
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: var(--card-shadow);
            text-align: center;
            transition: transform 0.3s ease;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .stat-card i {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 15px;
        }
        
        .stat-card h3 {
            font-size: 2.2rem;
            color: var(--secondary);
            margin-bottom: 5px;
        }
        
        .stat-card p {
            color: #666;
            font-size: 1rem;
        }
        
        .ranking-section {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: var(--card-shadow);
            margin-bottom: 40px;
        }
        
        .ranking-title {
            font-size: 1.8rem;
            color: var(--secondary);
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 2px solid #eee;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .ranking-title i {
            color: var(--primary);
        }
        
        .ranking-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .table-header {
            background: linear-gradient(90deg, var(--primary), var(--primary-light));
            color: white;
            border-radius: 10px;
            overflow: hidden;
        }
        
        .table-header th {
            padding: 20px 15px;
            text-align: left;
            font-weight: 600;
            font-size: 1.1rem;
        }
        
        .ranking-row {
            border-bottom: 1px solid #eee;
            transition: background-color 0.2s;
        }
        
        .ranking-row:hover {
            background-color: #f9f9f9;
        }
        
        .ranking-row td {
            padding: 20px 15px;
            vertical-align: middle;
        }
        
        .rank-cell {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .rank-badge {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 1.2rem;
            color: white;
        }
        
        .rank1 .rank-badge {
            background: linear-gradient(135deg, #FFD700, #FFA500);
            box-shadow: 0 4px 15px rgba(255, 165, 0, 0.3);
        }
        
        .rank2 .rank-badge {
            background: linear-gradient(135deg, #C0C0C0, #A0A0A0);
            box-shadow: 0 4px 15px rgba(160, 160, 160, 0.3);
        }
        
        .rank3 .rank-badge {
            background: linear-gradient(135deg, #CD7F32, #A6692E);
            box-shadow: 0 4px 15px rgba(205, 127, 50, 0.3);
        }
        
        .rank-other .rank-badge {
            background: linear-gradient(135deg, var(--primary-light), var(--primary));
            box-shadow: 0 4px 15px rgba(10, 143, 102, 0.2);
        }
        
        .center-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .center-icon {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, #e8f5e9, #c8e6c9);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: var(--primary);
        }
        
        .center-details h3 {
            color: var(--secondary);
            margin-bottom: 5px;
        }
        
        .center-details p {
            color: #666;
            font-size: 0.9rem;
        }
        
        .center-details p i {
            margin-right: 5px;
            color: var(--primary);
        }
        
        .progress-container {
            width: 100%;
            background: #f0f0f0;
            border-radius: 10px;
            overflow: hidden;
            height: 20px;
        }
        
        .progress-bar {
            height: 100%;
            border-radius: 10px;
            background: linear-gradient(90deg, var(--primary-light), var(--primary));
            transition: width 0.5s ease;
        }
        
        .collection-count {
            font-weight: bold;
            font-size: 1.3rem;
            color: var(--secondary);
        }
        
        .collection-count i {
            color: var(--primary);
            margin-right: 5px;
        }
        
        .legend {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #eee;
            flex-wrap: wrap;
        }
        
        .legend-item {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .legend-color {
            width: 20px;
            height: 20px;
            border-radius: 4px;
        }
        /* Back Button Styles */
.back-btn-container {
    margin-bottom: 30px;
    text-align: left;
}

.back-btn {
    display: inline-flex;
    align-items: center;
    gap: 12px;
    background: linear-gradient(135deg, var(--primary), var(--primary-light));
    color: white;
    border: none;
    padding: 12px 28px;
    border-radius: 50px;
    font-size: 1rem;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 12px rgba(10, 143, 102, 0.3);
    font-family: inherit;
}

.back-btn:hover {
    transform: translateX(-5px);
    background: linear-gradient(135deg, #087a55, #0a8f66);
    box-shadow: 0 6px 20px rgba(10, 143, 102, 0.4);
}

.back-btn i {
    font-size: 1.1rem;
    transition: transform 0.2s;
}

.back-btn:hover i {
    transform: translateX(-3px);
}

/* Alternative simple back button (if you want simpler style) */
.back-btn-simple {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: white;
    color: var(--primary);
    border: 2px solid var(--primary);
    padding: 10px 22px;
    border-radius: 50px;
    font-size: 0.95rem;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
}

.back-btn-simple:hover {
    background: var(--primary);
    color: white;
    transform: translateX(-3px);
}
        .footer {
            text-align: center;
            color: #666;
            padding: 20px;
            font-size: 0.9rem;
        }
        
        @media (max-width: 768px) {
            .header h1 {
                font-size: 2rem;
            }
            
            .table-header th {
                padding: 15px 10px;
                font-size: 1rem;
            }
            
            .ranking-row td {
                padding: 15px 10px;
            }
            
            .rank-cell {
                flex-direction: column;
                gap: 5px;
                text-align: center;
            }
            
            .center-info {
                flex-direction: column;
                text-align: center;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-leaf"></i> Recycle Center Performance Ranking</h1>
            <p>Real-time ranking based on collection efficiency and contribution to environmental sustainability</p>
        </div>
        <!-- Back Button -->
<div class="back-btn-container">
    <button onclick="goBack()" class="back-btn">
        <i class="fas fa-arrow-left"></i>
        Back to Dashboard
    </button>
</div>
        <%
        Connection con = null;
        int totalCenters = 0;
        int totalCollections = 0;
        int maxCollections = 0;
        
        try {
            con = Database.create();
            
            // Get data for statistics
            String statsSql = "SELECT COUNT(DISTINCT CONCAT(location, center_name)) as centers, COUNT(*) as total FROM upload_request WHERE center_actions = 'collect'";
            PreparedStatement statsStmt = con.prepareStatement(statsSql);
            ResultSet statsRs = statsStmt.executeQuery();
            
            if (statsRs.next()) {
                totalCenters = statsRs.getInt("centers");
                totalCollections = statsRs.getInt("total");
            }
            
            // Get max collections for progress bar scaling
            String maxSql = "SELECT COUNT(*) as cnt FROM upload_request WHERE center_actions = 'collect' GROUP BY location, center_name ORDER BY cnt DESC LIMIT 1";
            PreparedStatement maxStmt = con.prepareStatement(maxSql);
            ResultSet maxRs = maxStmt.executeQuery();
            
            if (maxRs.next()) {
                maxCollections = maxRs.getInt("cnt");
            }
            
            // Close the stats result sets
            statsRs.close();
            statsStmt.close();
            if (maxRs != null) {
                maxRs.close();
                maxStmt.close();
            }
        %>
        
        <div class="stats-summary">
            <div class="stat-card">
                <i class="fas fa-recycle"></i>
                <h3><%= totalCollections %></h3>
                <p>Total Collections</p>
            </div>
            
            <div class="stat-card">
                <i class="fas fa-building"></i>
                <h3><%= totalCenters %></h3>
                <p>Active Centers</p>
            </div>
            
            <div class="stat-card">
                <i class="fas fa-chart-line"></i>
                <h3><%= maxCollections %></h3>
                <p>Highest Record</p>
            </div>
        </div>
        
        <div class="ranking-section">
            <h2 class="ranking-title"><i class="fas fa-trophy"></i> Top Performing Recycling Centers</h2>
            
            <table class="ranking-table">
                <thead class="table-header">
                    <tr>
                        <th width="15%">Rank</th>
                        <th width="35%">Center Details</th>
                        <th width="30%">Performance</th>
                        <th width="20%">Collections</th>
                    </tr>
                </thead>
                <tbody>
                <%
                // Main ranking query (unchanged from your original code)
                String sql = 
                    "SELECT location, center_name, COUNT(*) AS total " +
                    "FROM upload_request " +
                    "WHERE center_actions = 'collect' " +
                    "GROUP BY location, center_name " +
                    "ORDER BY total DESC";
                
                PreparedStatement pstmt = con.prepareStatement(sql);
                ResultSet rs = pstmt.executeQuery();
                
                int rank = 1;
                
                while (rs.next()) {
                    String center = rs.getString("center_name");
                    String location = rs.getString("location");
                    int total = rs.getInt("total");
                    
                    // Calculate percentage for progress bar
                    int percentage = maxCollections > 0 ? (total * 100 / maxCollections) : 0;
                    
                    String rowClass = "rank-other";
                    if (rank == 1) rowClass = "rank1";
                    else if (rank == 2) rowClass = "rank2";
                    else if (rank == 3) rowClass = "rank3";
                %>
                
                <tr class="ranking-row <%= rowClass %>">
                    <td>
                        <div class="rank-cell">
                            <div class="rank-badge">#<%= rank %></div>
                        </div>
                    </td>
                    <td>
                        <div class="center-info">
                            <div class="center-icon">
                                <i class="fas fa-recycle"></i>
                            </div>
                            <div class="center-details">
                                <h3><%= center %></h3>
                                <p><i class="fas fa-map-marker-alt"></i> <%= location %></p>
                            </div>
                        </div>
                    </td>
                    <td>
                        <div class="progress-container">
                            <div class="progress-bar" style="width: <%= percentage %>%"></div>
                        </div>
                        <div style="margin-top: 5px; font-size: 0.9rem; color: #666;">
                            Performance: <%= percentage %>%
                        </div>
                    </td>
                    <td>
                        <div class="collection-count">
                            <i class="fas fa-chart-bar"></i> <%= total %>
                        </div>
                    </td>
                </tr>
                
                <%
                    rank++;
                }
                
                } catch(Exception e) {
                %>
                <tr>
                    <td colspan="4" style="text-align: center; padding: 40px; color: #d32f2f;">
                        <i class="fas fa-exclamation-triangle" style="font-size: 2rem; margin-bottom: 15px;"></i>
                        <h3>Error Loading Data</h3>
                        <p><%= e.getMessage() %></p>
                    </td>
                </tr>
                <%
                } finally {
                    if (con != null) try { con.close(); } catch(Exception ex) {}
                }
                %>
                </tbody>
            </table>
            
            <div class="legend">
                <div class="legend-item">
                    <div class="legend-color" style="background: linear-gradient(135deg, #FFD700, #FFA500);"></div>
                    <span>Top Performer</span>
                </div>
                <div class="legend-item">
                    <div class="legend-color" style="background: linear-gradient(135deg, #C0C0C0, #A0A0A0);"></div>
                    <span>Second Place</span>
                </div>
                <div class="legend-item">
                    <div class="legend-color" style="background: linear-gradient(135deg, #CD7F32, #A6692E);"></div>
                    <span>Third Place</span>
                </div>
                <div class="legend-item">
                    <div class="legend-color" style="background: linear-gradient(135deg, var(--primary-light), var(--primary));"></div>
                    <span>Other Centers</span>
                </div>
            </div>
        </div>
        
        <div class="footer">
            <p><i class="fas fa-leaf"></i> EcoCycle Realtime Ranking System | Data updates automatically | Last updated: <%= new java.util.Date() %></p>
        </div>
    </div>
    
    <script>
        // Simple animation for progress bars
        document.addEventListener('DOMContentLoaded', function() {
            const progressBars = document.querySelectorAll('.progress-bar');
            progressBars.forEach(bar => {
                const width = bar.style.width;
                bar.style.width = '0';
                setTimeout(() => {
                    bar.style.width = width;
                }, 300);
            });
         // Go back function
       
            // Add subtle animation to ranking rows
            const rows = document.querySelectorAll('.ranking-row');
            rows.forEach((row, index) => {
                row.style.opacity = '0';
                row.style.transform = 'translateY(20px)';
                setTimeout(() => {
                    row.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                    row.style.opacity = '1';
                    row.style.transform = 'translateY(0)';
                }, index * 100);
            });
        });
        function goBack() {
            window.history.back();
        }
    </script>
</body>
</html>