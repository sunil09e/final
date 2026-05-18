<%@ page import="java.sql.*" %>
<%@ page import="pastic.dbcon.Database" %>

<%
    double totalCollected = 0;
    double totalRecovered = 0;
    int totalEntries = 0;
    double averageKgPerEntry = 0;

    Connection con = null;
    try {
        con = Database.create();

        // Total collected
        String sqlCollected = "SELECT SUM(kg) AS total FROM points_table";
        PreparedStatement psCollected = con.prepareStatement(sqlCollected);
        ResultSet rs1 = psCollected.executeQuery();
        if (rs1.next()) {
            totalCollected = rs1.getDouble("total");
        }

        // Total recovered
        String sqlRecovered = "SELECT SUM(kg) AS total FROM points_table";
        PreparedStatement psRecovered = con.prepareStatement(sqlRecovered);
        ResultSet rs2 = psRecovered.executeQuery();
        if (rs2.next()) {
            totalRecovered = rs2.getDouble("total");
        }

        // Count entries for average
        String sqlCount = "SELECT COUNT(*) as count FROM points_table";
        PreparedStatement psCount = con.prepareStatement(sqlCount);
        ResultSet rsCount = psCount.executeQuery();
        if (rsCount.next()) {
            totalEntries = rsCount.getInt("count");
            if (totalEntries > 0) {
                averageKgPerEntry = totalCollected / totalEntries;
            }
        }

        double remaining = totalCollected - totalRecovered;
        double recoveryRate = totalCollected > 0 ? (totalRecovered / totalCollected) * 100 : 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plastic Waste Dashboard | EcoCycle</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Montserrat:wght@700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #0a8f66;
            --primary-light: #0bc18a;
            --primary-dark: #087a55;
            --secondary: #2c3e50;
            --accent: #f39c12;
            --warning: #e74c3c;
            --light: #f8f9fa;
            --gray: #95a5a6;
            --card-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4efe9 100%);
            color: var(--secondary);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        /* Header */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
            padding: 25px 40px;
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
            background: linear-gradient(90deg, var(--primary), var(--primary-light), var(--accent));
        }

        .logo-section {
            display: flex;
            align-items: center;
            gap: 15px;
        }
/* Back Button Styles */
.back-btn-container {
    margin-bottom: 25px;
}

.back-btn {
    display: inline-flex;
    align-items: center;
    gap: 12px;
    background: linear-gradient(135deg, var(--primary), var(--primary-dark));
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 50px;
    font-size: 1rem;
    font-weight: 600;
    cursor: pointer;
    transition: var(--transition);
    box-shadow: 0 4px 12px rgba(10, 143, 102, 0.3);
    font-family: 'Poppins', sans-serif;
}

.back-btn:hover {
    transform: translateX(-5px);
    background: linear-gradient(135deg, var(--primary-dark), var(--primary));
    box-shadow: 0 6px 20px rgba(10, 143, 102, 0.4);
}

.back-btn i {
    font-size: 1.1rem;
    transition: transform 0.2s;
}

.back-btn:hover i {
    transform: translateX(-3px);
}

/* Alternative simple back button (if you want simpler) */
.back-btn-simple {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: white;
    color: var(--primary);
    border: 2px solid var(--primary);
    padding: 10px 20px;
    border-radius: 50px;
    font-size: 0.95rem;
    font-weight: 500;
    cursor: pointer;
    transition: var(--transition);
    font-family: 'Poppins', sans-serif;
}

.back-btn-simple:hover {
    background: var(--primary);
    color: white;
    transform: translateX(-3px);
}
        .logo {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 28px;
        }

        .title h1 {
            font-family: 'Montserrat', sans-serif;
            font-size: 2.2rem;
            background: linear-gradient(90deg, var(--primary), var(--primary-dark));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .title p {
            color: var(--gray);
            font-size: 1rem;
        }

        .date-display {
            text-align: right;
        }

        .date-display .date {
            font-size: 1.1rem;
            color: var(--secondary);
            font-weight: 500;
        }

        .date-display .time {
            font-size: 0.9rem;
            color: var(--gray);
        }

        /* Main Stats */
        .main-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: var(--card-shadow);
            transition: var(--transition);
            position: relative;
            overflow: hidden;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.12);
        }

        .stat-card.gradient-bg::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--primary-light));
        }

        .stat-card.warning-bg::before {
            background: linear-gradient(90deg, var(--warning), #ff7675);
        }

        .stat-card.accent-bg::before {
            background: linear-gradient(90deg, var(--accent), #fdcb6e);
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .stat-icon {
            width: 70px;
            height: 70px;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            color: white;
        }

        .collected .stat-icon {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
        }

        .recovered .stat-icon {
            background: linear-gradient(135deg, #27ae60, #2ecc71);
        }

        .remaining .stat-icon {
            background: linear-gradient(135deg, var(--warning), #ff7675);
        }

        .rate .stat-icon {
            background: linear-gradient(135deg, var(--accent), #fdcb6e);
        }

        .stat-value {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 5px;
            line-height: 1;
        }

        .collected .stat-value {
            color: var(--primary);
        }

        .recovered .stat-value {
            color: #27ae60;
        }

        .remaining .stat-value {
            color: var(--warning);
        }

        .rate .stat-value {
            color: var(--accent);
        }

        .stat-label {
            font-size: 1.1rem;
            color: var(--gray);
            margin-bottom: 15px;
        }

        .stat-subtext {
            font-size: 0.9rem;
            color: var(--gray);
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .stat-subtext i {
            font-size: 0.8rem;
        }

        /* Progress Bar */
        .progress-container {
            margin-top: 20px;
        }

        .progress-label {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: 0.9rem;
        }

        .progress-bar-bg {
            height: 12px;
            background: #ecf0f1;
            border-radius: 10px;
            overflow: hidden;
        }

        .progress-bar-fill {
            height: 100%;
            border-radius: 10px;
            transition: width 1.5s ease-in-out;
        }

        .collected .progress-bar-fill {
            background: linear-gradient(90deg, var(--primary), var(--primary-light));
            width: <%= recoveryRate %>%;
        }

        .recovery-progress {
            width: 100%;
        }

        /* Collection Records */
        .records-section {
            background: white;
            border-radius: 20px;
            padding: 35px;
            box-shadow: var(--card-shadow);
            margin-bottom: 40px;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f1f2f6;
        }

        .section-title {
            font-size: 1.8rem;
            font-weight: 600;
            color: var(--secondary);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .section-title i {
            color: var(--primary);
        }

        .stats-summary {
            display: flex;
            gap: 20px;
        }

        .summary-item {
            text-align: center;
            padding: 10px 20px;
            background: #f8f9fa;
            border-radius: 10px;
        }

        .summary-value {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
        }

        .summary-label {
            font-size: 0.9rem;
            color: var(--gray);
        }

        /* Records Grid */
        .records-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
        }

        .record-card {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 25px;
            transition: var(--transition);
            border-left: 5px solid var(--primary);
        }

        .record-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            background: white;
        }

        .record-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }

        .record-kg {
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--primary);
            line-height: 1;
        }

        .record-unit {
            font-size: 1rem;
            color: var(--gray);
            font-weight: 400;
        }

        .record-center {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--secondary);
            margin-bottom: 5px;
        }

        .record-location {
            font-size: 0.9rem;
            color: var(--gray);
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .record-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid #e9ecef;
        }

        .record-id {
            font-size: 0.85rem;
            color: var(--gray);
            background: white;
            padding: 5px 12px;
            border-radius: 20px;
        }

        .record-status {
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 0.85rem;
            font-weight: 500;
            color: var(--primary);
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 25px;
            color: var(--gray);
            font-size: 0.9rem;
            background: white;
            border-radius: 15px;
            box-shadow: var(--card-shadow);
        }

        .footer-icons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 15px;
            font-size: 1.2rem;
        }

        .footer-icons a {
            color: var(--primary);
            transition: var(--transition);
        }

        .footer-icons a:hover {
            color: var(--primary-dark);
            transform: translateY(-2px);
        }

        /* Responsive */
        @media (max-width: 1200px) {
            .main-stats {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                text-align: center;
                gap: 20px;
            }
            
            .main-stats {
                grid-template-columns: 1fr;
            }
            
            .section-header {
                flex-direction: column;
                gap: 20px;
                text-align: center;
            }
            
            .stat-value {
                font-size: 2.5rem;
            }
        }

        /* Animation */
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

        .fade-in {
            animation: fadeInUp 0.6s ease-out forwards;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header fade-in">
            <div class="logo-section">
                <div class="logo">
                    <i class="fas fa-recycle"></i>
                </div>
                <div class="title">
                    <h1>Plastic Waste Dashboard</h1>
                    <p>Real-time monitoring & analytics for plastic recovery</p>
                </div>
            </div>
            <div class="date-display">
                <div class="date"><%= new java.text.SimpleDateFormat("EEEE, MMMM dd, yyyy").format(new java.util.Date()) %></div>
                <div class="time"><%= new java.text.SimpleDateFormat("hh:mm:ss a").format(new java.util.Date()) %> • Live Updates</div>
            </div>
            <!-- Back Button -->
<div class="back-btn-container fade-in" style="animation-delay: 0.05s">
    <button onclick="goBack()" class="back-btn">	
        <i class="fas fa-arrow-left"></i>
        Back to Dashboard
    </button>
</div>
        </div>

        <!-- Main Statistics -->
        <div class="main-stats">
          <%--   <div class="stat-card collected gradient-bg fade-in" style="animation-delay: 0.1s">
                <div class="stat-header">
                    <div>
                        <div class="stat-label">Total Plastic Collected</div>
                        <div class="stat-value"><%= String.format("%.1f", totalCollected) %></div>
                        <div class="stat-subtext"><i class="fas fa-arrow-up"></i> Total from all centers</div>
                    </div>
                    <div class="stat-icon">
                        <i class="fas fa-weight-hanging"></i>
                    </div>
                </div>
                <div class="progress-container">
                    <div class="progress-label">
                        <span>Collection Progress</span>
                        <span><%= totalEntries %> entries</span>
                    </div>
                    <div class="progress-bar-bg">
                        <div class="progress-bar-fill"></div>
                    </div>
                </div> --%>
            </div>

            <div class="stat-card recovered gradient-bg fade-in" style="animation-delay: 0.2s">
                <div class="stat-header">
                    <div>
                        <div class="stat-label">Total Plastic Recovered</div>
                        <div class="stat-value"><%= String.format("%.1f", totalRecovered) %></div>
                        <div class="stat-subtext"><i class="fas fa-check-circle"></i> Successfully processed</div>
                    </div>
                    <div class="stat-icon">
                        <i class="fas fa-recycle"></i>
                    </div>
                </div>
                <div class="progress-container">
                    <div class="progress-label">
                        <span>Recovery Rate</span>
                        <span><%= String.format("%.1f", recoveryRate) %>%</span>
                    </div>
                    <div class="progress-bar-bg recovery-progress">
                        <div class="progress-bar-fill"></div>
                    </div>
                </div>
            </div>

     <%--        <div class="stat-card remaining warning-bg fade-in" style="animation-delay: 0.3s">
                <div class="stat-header">
                    <div>
                        <div class="stat-label">Remaining Plastic</div>
                        <div class="stat-value"><%= String.format("%.1f", remaining) %></div>
                        <div class="stat-subtext"><i class="fas fa-clock"></i> Awaiting processing</div>
                    </div>
                    <div class="stat-icon">
                        <i class="fas fa-hourglass-half"></i>
                    </div>
                </div>
                <div class="progress-container">
                    <div class="progress-label">
                        <span>Processing Required</span>
                        <span><%= totalCollected > 0 ? String.format("%.1f", (remaining/totalCollected)*100) : "0" %>%</span>
                    </div>
                    <div class="progress-bar-bg">
                        <div class="progress-bar-fill" style="background: linear-gradient(90deg, var(--warning), #ff7675); width: <%= totalCollected > 0 ? (remaining/totalCollected)*100 : 0 %>%;"></div>
                    </div>
                </div>
            </div> --%>

            <div class="stat-card rate accent-bg fade-in" style="animation-delay: 0.4s">
                <div class="stat-header">
                    <div>
                        <div class="stat-label">Average Per Entry</div>
                        <div class="stat-value"><%= String.format("%.1f", averageKgPerEntry) %></div>
                        <div class="stat-subtext"><i class="fas fa-chart-line"></i> kg per collection</div>
                    </div>
                    <div class="stat-icon">
                        <i class="fas fa-chart-bar"></i>
                    </div>
                </div>
                <div class="progress-container">
                    <div class="progress-label">
                        <span>Collection Efficiency</span>
                        <span><%= totalEntries %> total collections</span>
                    </div>
                    <div class="progress-bar-bg">
                        <div class="progress-bar-fill" style="background: linear-gradient(90deg, var(--accent), #fdcb6e); width: <%= Math.min(100, averageKgPerEntry * 10) %>%;"></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Collection Records -->
        <div class="records-section fade-in" style="animation-delay: 0.5s">
            <div class="section-header">
                <h2 class="section-title">
                    <i class="fas fa-list-alt"></i>
                    Detailed Collection Records
                </h2>
                <div class="stats-summary">
                    <div class="summary-item">
                        <div class="summary-value"><%= totalEntries %></div>
                        <div class="summary-label">Total Records</div>
                    </div>
                    <div class="summary-item">
                        <div class="summary-value"><%= String.format("%.1f", averageKgPerEntry) %></div>
                        <div class="summary-label">Avg. KG</div>
                    </div>
                </div>
            </div>

            <div class="records-grid">
                <%
                    String sqlAll = "SELECT * FROM points_table ORDER BY kg DESC";
                    PreparedStatement psAll = con.prepareStatement(sqlAll);
                    ResultSet rs3 = psAll.executeQuery();
                    
                    int recordCount = 0;
                    while (rs3.next()) {
                        double kg = rs3.getDouble("kg");
                        String centerName = rs3.getString("center_name");
                        recordCount++;
                %>
                <div class="record-card fade-in" style="animation-delay: <%= 0.6 + (recordCount * 0.05) %>s">
                    <div class="record-header">
                        <div>
                            <div class="record-kg"><%= String.format("%.1f", kg) %><span class="record-unit">KG</span></div>
                        </div>
                        <div class="record-status">
                            <i class="fas fa-check-circle"></i>
                            Collected
                        </div>
                    </div>
                    
                    <div class="record-center">
                        <i class="fas fa-building"></i> <%= centerName %>
                    </div>
                    
                    <div class="record-footer">
                        <div class="record-id">
                            <i class="fas fa-hashtag"></i> Record #<%= recordCount %>
                        </div>
                        <div class="record-location">
                            <i class="fas fa-calendar-alt"></i>
                            <%= new java.text.SimpleDateFormat("MMM dd, yyyy").format(new java.util.Date()) %>
                        </div>
                    </div>
                </div>
                <%
                    }
                    
                    if (recordCount == 0) {
                %>
                <div class="record-card" style="grid-column: 1 / -1; text-align: center; padding: 50px;">
                    <div class="stat-icon" style="margin: 0 auto 20px; width: 80px; height: 80px;">
                        <i class="fas fa-inbox"></i>
                    </div>
                    <h3 style="color: var(--secondary); margin-bottom: 10px;">No Collection Records Found</h3>
                    <p style="color: var(--gray);">Start collecting plastic waste to see records here.</p>
                </div>
                <%
                    }
                %>
            </div>
        </div>

        <!-- Footer -->
        <div class="footer fade-in" style="animation-delay: 0.7s">
            <p><i class="fas fa-leaf"></i> EcoCycle Plastic Management System .Real-time Dashboard</p>
            <p>Data is updated automatically from connected recycling centers</p>
           
        </div>
    </div>

    <script>
        // Live time update
        function updateTime() {
            const now = new Date();
            const timeElement = document.querySelector('.time');
            if (timeElement) {
                timeElement.innerHTML = now.toLocaleTimeString('en-US', { 
                    hour: '2-digit', 
                    minute: '2-digit',
                    second: '2-digit'
                }) + ' • Live Updates';
            }
        }
        
        setInterval(updateTime, 1000);
        
        // Animate progress bars on load
        document.addEventListener('DOMContentLoaded', function() {
            const progressBars = document.querySelectorAll('.progress-bar-fill');
            progressBars.forEach(bar => {
                const computedWidth = getComputedStyle(bar).width;
                bar.style.width = '0';
                setTimeout(() => {
                    bar.style.width = computedWidth;
                }, 300);
            });
            
            // Add hover effects to cards
            const cards = document.querySelectorAll('.record-card');
            cards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-5px)';
                });
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
            
            // Auto-refresh data every 60 seconds
            setTimeout(() => {
                location.reload();
            }, 60000);
        });
        
        // Format large numbers with commas
        function formatNumber(num) {
            return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
        }
     // Go back function
        function goBack() {
            window.history.back();
        }
    </script>
</body>
</html>

<%
    } catch(Exception e) {
        out.println("<div style='background: white; padding: 40px; border-radius: 20px; text-align: center; color: #e74c3c;'>");
        out.println("<i class='fas fa-exclamation-triangle' style='font-size: 48px; margin-bottom: 20px;'></i>");
        out.println("<h2 style='margin-bottom: 15px;'>Error Loading Dashboard</h2>");
        out.println("<p>" + e.getMessage() + "</p>");
        out.println("</div>");
    } finally {
        if (con != null) try { con.close(); } catch(Exception ex) {}
    }
%>