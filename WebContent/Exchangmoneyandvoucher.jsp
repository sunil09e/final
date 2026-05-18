<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="pastic.dbcon.Database" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Exchange</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Montserrat:wght@700;800;900&display=swap" rel="stylesheet">
<style>
    :root {
        --primary-green: #00b894;
        --secondary-green: #00a085;
        --light-green: #55efc4;
        --dark-green: #00876e;
        --accent-blue: #0984e3;
        --accent-yellow: #fdcb6e;
        --accent-orange: #e17055;
        --text-dark: #2d3436;
        --text-light: #636e72;
        --bg-light: #f9fbfc;
        --card-bg: #ffffff;
        --shadow: 0 10px 30px rgba(0, 184, 148, 0.08);
        --shadow-hover: 0 20px 40px rgba(0, 184, 148, 0.15);
    }

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #f9fbfc 0%, #e8f4f2 100%);
        color: var(--text-dark);
        min-height: 100vh;
        padding: 20px;
    }

    .container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 20px;
    }

    /* Header Styles */
    .header {
        text-align: center;
        margin-bottom: 40px;
        position: relative;
    }

    .header h1 {
        font-family: 'Montserrat', sans-serif;
        font-size: 3.5rem;
        font-weight: 900;
        color: var(--primary-green);
        margin-bottom: 15px;
        text-transform: uppercase;
        letter-spacing: 1px;
        position: relative;
        display: inline-block;
    }

    .header h1::before {
        content: '♻️';
        position: absolute;
        left: -50px;
        top: 50%;
        transform: translateY(-50%);
        font-size: 2.5rem;
    }

    .header h1::after {
        content: '♻️';
        position: absolute;
        right: -50px;
        top: 50%;
        transform: translateY(-50%);
        font-size: 2.5rem;
    }

    .subtitle {
        font-size: 1.2rem;
        color: var(--text-light);
        max-width: 600px;
        margin: 0 auto 30px;
        line-height: 1.6;
    }

    .eco-stats {
        display: flex;
        justify-content: center;
        gap: 30px;
        margin-top: 30px;
    }

    .stat-card {
        background: var(--card-bg);
        padding: 20px 30px;
        border-radius: 15px;
        box-shadow: var(--shadow);
        text-align: center;
        min-width: 180px;
        transition: transform 0.3s ease;
    }

    .stat-card:hover {
        transform: translateY(-5px);
    }

    .stat-value {
        font-size: 2.5rem;
        font-weight: 700;
        color: var(--primary-green);
        margin-bottom: 5px;
    }

    .stat-label {
        font-size: 0.9rem;
        color: var(--text-light);
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    /* Main Content */
    .exchange-section {
        background: var(--card-bg);
        border-radius: 20px;
        padding: 40px;
        box-shadow: var(--shadow);
        margin-bottom: 40px;
        position: relative;
        overflow: hidden;
    }

    .exchange-section::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 5px;
        background: linear-gradient(90deg, var(--primary-green), var(--accent-blue), var(--accent-yellow));
    }

    .section-title {
        font-size: 1.8rem;
        font-weight: 700;
        color: var(--text-dark);
        margin-bottom: 30px;
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .section-title i {
        color: var(--primary-green);
        font-size: 2rem;
    }

    /* Exchange Table */
    .exchange-table-container {
        overflow-x: auto;
        border-radius: 15px;
        border: 1px solid rgba(0, 184, 148, 0.1);
    }

    .exchange-table {
        width: 100%;
        border-collapse: collapse;
        min-width: 800px;
    }

    .exchange-table thead {
        background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
    }

    .exchange-table th {
        color: white;
        font-weight: 600;
        text-align: left;
        padding: 20px;
        font-size: 1.1rem;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .exchange-table th i {
        margin-right: 10px;
    }

    .exchange-table tbody tr {
        border-bottom: 1px solid rgba(0, 184, 148, 0.1);
        transition: all 0.3s ease;
    }

    .exchange-table tbody tr:hover {
        background: rgba(0, 184, 148, 0.05);
        transform: translateX(5px);
    }

    .exchange-table td {
        padding: 20px;
        color: var(--text-dark);
        font-size: 1rem;
    }

    .user-info {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .user-avatar {
        width: 50px;
        height: 50px;
        background: linear-gradient(135deg, var(--primary-green), var(--accent-blue));
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-weight: 600;
        font-size: 1.2rem;
    }

    .user-name {
        font-weight: 600;
        color: var(--text-dark);
    }

    .points-display {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .points-value {
        font-size: 1.5rem;
        font-weight: 700;
        color: var(--primary-green);
    }

    .points-label {
        color: var(--text-light);
        font-size: 0.9rem;
    }

    .eco-badge {
        display: inline-block;
        padding: 5px 15px;
        background: linear-gradient(135deg, var(--light-green), var(--primary-green));
        color: white;
        border-radius: 20px;
        font-size: 0.85rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    /* Action Buttons */
    .actions-container {
        display: flex;
        gap: 10px;
    }

    .action-form {
        display: inline;
    }

    .action-btn {
        padding: 12px 25px;
        border: none;
        border-radius: 12px;
        font-family: 'Poppins', sans-serif;
        font-weight: 600;
        font-size: 0.95rem;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        min-width: 140px;
    }

    .action-btn i {
        font-size: 1.1rem;
    }

    .btn-money {
        background: linear-gradient(135deg, var(--accent-yellow), #e67e22);
        color: white;
    }

    .btn-money:hover {
        background: linear-gradient(135deg, #e67e22, var(--accent-yellow));
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(230, 126, 34, 0.3);
    }

    .btn-voucher {
        background: linear-gradient(135deg, var(--accent-blue), #6c5ce7);
        color: white;
    }

    .btn-voucher:hover {
        background: linear-gradient(135deg, #6c5ce7, var(--accent-blue));
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(108, 92, 231, 0.3);
    }

    /* Footer */
    .footer {
        text-align: center;
        padding: 30px 0;
        color: var(--text-light);
        font-size: 0.9rem;
    }

    .footer a {
        color: var(--primary-green);
        text-decoration: none;
        font-weight: 600;
    }

    .eco-animation {
        position: fixed;
        bottom: 20px;
        right: 20px;
        width: 100px;
        height: 100px;
        z-index: -1;
        opacity: 0.1;
    }

    .recycling-icon {
        animation: rotate 20s linear infinite;
    }

    @keyframes rotate {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .header h1 {
            font-size: 2.5rem;
        }

        .header h1::before,
        .header h1::after {
            display: none;
        }

        .eco-stats {
            flex-direction: column;
            align-items: center;
        }

        .exchange-section {
            padding: 20px;
        }

        .action-btn {
            padding: 10px 15px;
            min-width: 120px;
            font-size: 0.85rem;
        }

        .exchange-table th,
        .exchange-table td {
            padding: 15px 10px;
        }
    }

    /* Loading Animation */
    .loading-row {
        animation: pulse 1.5s infinite;
    }

    @keyframes pulse {
        0% { opacity: 0.6; }
        50% { opacity: 1; }
        100% { opacity: 0.6; }
    }

    /* No Data State */
    .no-data {
        text-align: center;
        padding: 60px 20px;
        color: var(--text-light);
    }

    .no-data i {
        font-size: 4rem;
        color: var(--light-green);
        margin-bottom: 20px;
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
    background: linear-gradient(135deg, var(--primary-green), var(--secondary-green));
    color: white;
    border: none;
    padding: 12px 28px;
    border-radius: 50px;
    font-size: 1rem;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 12px rgba(0, 184, 148, 0.3);
    font-family: 'Poppins', sans-serif;
}

.back-btn:hover {
    transform: translateX(-5px);
    background: linear-gradient(135deg, var(--secondary-green), var(--primary-green));
    box-shadow: 0 6px 20px rgba(0, 184, 148, 0.4);
}

.back-btn:hover i {
    transform: translateX(-3px);
}

.back-btn i {
    transition: transform 0.2s ease;
}
    .no-data h3 {
        font-size: 1.5rem;
        margin-bottom: 10px;
        color: var(--text-dark);
    }
</style>
</head>
<body>
    <!-- Eco Animation -->
    <div class="eco-animation">
        <svg class="recycling-icon" viewBox="0 0 100 100">
            <path d="M50,10 L70,30 L70,70 L50,90 L30,70 L30,30 Z" fill="none" stroke="var(--primary-green)" stroke-width="2"/>
            <circle cx="50" cy="50" r="15" fill="none" stroke="var(--primary-green)" stroke-width="2"/>
            <path d="M50,35 L65,50 L50,65 L35,50 Z" fill="var(--primary-green)" opacity="0.5"/>
        </svg>
    </div>

    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>EcoCycle Exchange</h1>
            <p class="subtitle">Convert your recycling efforts into rewards. Every point makes our planet greener.</p>
            
            <div class="eco-stats">
                <div class="stat-card">
                    <div class="stat-value" id="totalPoints">0</div>
                    <div class="stat-label">Total Points</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value" id="totalUsers">0</div>
                    <div class="stat-label">Active Users</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value" id="totalRedemptions">0</div>
                    <div class="stat-label">Redemptions</div>
                </div>
            </div>
        </div>

        <!-- Exchange Section -->
        <div class="exchange-section">
            <h2 class="section-title">
                <i class="fas fa-exchange-alt"></i>
                Available Points for Redemption
            </h2>
<!-- Back Button -->
<div class="back-btn-container">
    <button onclick="goBack()" class="back-btn">
        <i class="fas fa-arrow-left"></i>
        Back to Dashboard
    </button>
</div>
            <div class="exchange-table-container">
                <table class="exchange-table">
                    <thead>
                        <tr>
                            <th><i class="fas fa-id-badge"></i> ID</th>
                            <th><i class="fas fa-user"></i> Contributor</th>
                            <th><i class="fas fa-leaf"></i> Eco Points</th>
                            <th><i class="fas fa-trophy"></i> Achievement</th>
                            <th><i class="fas fa-gift"></i> Redemption Options</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        String name=session.getAttribute("username").toString();
                        Connection con = null;
                        int totalPoints = 0;
                        int userCount = 0;
                        try {
                            con = Database.create();
                            String sql = "SELECT * FROM points_table where name=?";
                            PreparedStatement pstmt = con.prepareStatement(sql);
                            pstmt.setString(1,name);
                            ResultSet rs = pstmt.executeQuery();

                            while(rs.next()) {
                                userCount++;
                                int points = Integer.parseInt(rs.getString("points"));
                                totalPoints += points;
                                
                                // Determine achievement level
                                String achievement = "Green Starter";
                                String achievementColor = "var(--light-green)";
                                if (points >= 1000) {
                                    achievement = "Eco Champion";
                                    achievementColor = "var(--primary-green)";
                                } else if (points >= 500) {
                                    achievement = "Planet Saver";
                                    achievementColor = "var(--accent-blue)";
                                } else if (points >= 100) {
                                    achievement = "Recycling Hero";
                                    achievementColor = "var(--accent-yellow)";
                                }
                        %>
                        <tr>
                            <td>
                                <span class="eco-badge">#<%= rs.getString("request_id") %></span>
                            </td>
                            <td>
                                <div class="user-info">
                                    <div class="user-avatar">
                                        <%= rs.getString("name").charAt(0) %>
                                    </div>
                                    <div>
                                        <div class="user-name"><%= rs.getString("name") %></div>
                                        <div style="font-size: 0.85rem; color: var(--text-light);">
                                            <i class="fas fa-calendar-alt"></i> Active Member
                                        </div>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <div class="points-display">
                                    <div class="points-value"><%= points %></div>
                                    <div class="points-label">points</div>
                                </div>
                            </td>
                            <td>
                                <span class="eco-badge" style="background: <%= achievementColor %>;">
                                    <%= achievement %>
                                </span>
                            </td>
                            <td>
                                <div class="actions-container">
                               <form class="action-form" action="Redeemmoneyandvouchers" method="post">
                                        <input type="hidden" name="request_id" value="<%= rs.getString("request_id") %>">
                                        <input type="hidden" name="points" value="<%= points %>"/>
                                          <input type="hidden" name="name" value="<%= rs.getString("name") %>"/>
                                        <button type="submit" name="action" value="money" class="action-btn btn-money">
                                            <i class="fas fa-money-bill-wave"></i> Cash Out
                                        </button>
                                    </form> 
                                    <form class="action-form" action="Redeemmoneyandvouchers" method="post">
                                        <input type="hidden" name="request_id" value="<%= rs.getString("request_id") %>">
                                        <input type="hidden" name="points" value="<%= points %>">
                                          <input type="hidden" name="name" value="<%= rs.getString("name") %>"/>
                                        <button type="submit" name="action" value="voucher" class="action-btn btn-voucher">
                                            <i class="fas fa-gift"></i> Get Voucher
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <%
                            }
                        } catch (Exception e) {
                        %>
                        <tr>
                            <td colspan="5" class="no-data">
                                <i class="fas fa-exclamation-triangle"></i>
                                <h3>Error Loading Data</h3>
                                <p>Please try again later</p>
                            </td>
                        </tr>
                        <%
                        }
                        %>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Footer -->
        <div class="footer">
            <p>♻️ EcoCycle Exchange System | Making Recycling Rewarding Since 2024</p>
            <p>Every redemption contributes to a cleaner planet. <a href="#">Learn about our impact</a></p>
        </div>
    </div>

    <script>
        // Animate stats counter
        function animateCounter(element, target) {
            let current = 0;
            const increment = target / 100;
            const timer = setInterval(() => {
                current += increment;
                if (current >= target) {
                    current = target;
                    clearInterval(timer);
                }
                element.textContent = Math.floor(current).toLocaleString();
            }, 20);
        }

        // Initialize counters
        document.addEventListener('DOMContentLoaded', () => {
            const totalPoints = <%= totalPoints %>;
            const totalUsers = <%= userCount %>;
            const totalRedemptions = Math.floor(totalUsers * 0.8); // Example calculation
            
            animateCounter(document.getElementById('totalPoints'), totalPoints);
            animateCounter(document.getElementById('totalUsers'), totalUsers);
            animateCounter(document.getElementById('totalRedemptions'), totalRedemptions);

            // Add hover effects to table rows
            const tableRows = document.querySelectorAll('.exchange-table tbody tr');
            tableRows.forEach(row => {
                row.addEventListener('mouseenter', () => {
                    row.style.backgroundColor = 'rgba(0, 184, 148, 0.05)';
                });
                row.addEventListener('mouseleave', () => {
                    row.style.backgroundColor = '';
                });
            });
        });

        // Form submission confirmation
        document.querySelectorAll('.action-form').forEach(form => {
            form.addEventListener('submit', (e) => {
                const points = form.querySelector('input[name="points"]').value;
                const action = form.querySelector('button[type="submit"]').value;
                const actionType = action === 'money' ? 'cash redemption' : 'voucher';
                
                if (!confirm(`Redeem ${points} points for ${actionType}?`)) {
                    e.preventDefault();
                }
            });
        });
        
     // Go back function
        function goBack() {
        	window.location.href = "usermainpage.jsp";
        }
    </script>
</body>
</html>