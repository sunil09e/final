<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard - EcoCycle</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    :root {
        --primary: #2E8B57;
        --primary-dark: #1f6b4a;
        --primary-light: #3cb371;
        --secondary: #4682B4;
        --accent: #FFA500;
        --background: #f8fafc;
        --surface: #ffffff;
        --text: #2d3748;
        --text-light: #718096;
        --border: #e2e8f0;
        --success: #48bb78;
        --warning: #ed8936;
        --danger: #f56565;
    }
    
    body {
        background: linear-gradient(135deg, var(--background) 0%, #e6fffa 100%);
        color: var(--text);
        line-height: 1.6;
        min-height: 100vh;
        animation: gradientShift 15s ease infinite;
    }
    
    @keyframes gradientShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }
    
    .container {
        max-width: 1400px;
        margin: 0 auto;
        padding: 20px;
    }
    
    /* Header Styles */
    header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 25px 30px;
        margin-bottom: 40px;
        border-bottom: 2px solid var(--border);
        background: var(--surface);
        border-radius: 20px;
        box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
        animation: slideDown 0.8s ease-out;
    }
    
    @keyframes slideDown {
        from {
            opacity: 0;
            transform: translateY(-30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    
    .logo {
        display: flex;
        align-items: center;
    }
    
    .logo i {
        font-size: 2.8rem;
        color: var(--primary);
        margin-right: 15px;
        animation: pulse 2s infinite;
    }
    
    @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.05); }
        100% { transform: scale(1); }
    }
    
    .logo h1 {
        font-size: 2.2rem;
        font-weight: 700;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }
    
    .header-right {
        display: flex;
        align-items: center;
        gap: 25px;
    }
    
    .user-info {
        display: flex;
        align-items: center;
        gap: 20px;
        background: linear-gradient(135deg, var(--surface), #f7fafc);
        padding: 15px 25px;
        border-radius: 15px;
        border: 1px solid var(--border);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
    }
    
    .user-avatar {
        width: 55px;
        height: 55px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.3rem;
        font-weight: bold;
        color: white;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }
    
    .user-details {
        text-align: right;
    }
    
    .user-name {
        font-weight: 700;
        color: var(--primary-dark);
        font-size: 1.1rem;
    }
    
    .user-role {
        color: var(--text-light);
        font-size: 0.9rem;
        margin-top: 4px;
    }
    
    .logout-btn {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 14px 25px;
        background: linear-gradient(135deg, var(--danger), #e53e3e);
        color: white;
        border: none;
        border-radius: 12px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(245, 101, 101, 0.3);
        text-decoration: none;
    }
    
    .logout-btn:hover {
        background: linear-gradient(135deg, #e53e3e, var(--danger));
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(245, 101, 101, 0.4);
    }
    
    /* Dashboard Header */
    .dashboard-header {
        text-align: center;
        margin-bottom: 50px;
        animation: fadeInUp 1s ease-out;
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
    
    .dashboard-header h2 {
        font-size: 2.8rem;
        margin-bottom: 15px;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        font-weight: 800;
    }
    
    .dashboard-header p {
        font-size: 1.3rem;
        color: var(--text-light);
        max-width: 700px;
        margin: 0 auto;
        line-height: 1.8;
    }
    
    .user-badge {
        display: inline-flex;
        align-items: center;
        gap: 12px;
        background: linear-gradient(135deg, var(--primary-light), var(--primary));
        color: white;
        padding: 12px 25px;
        border-radius: 25px;
        margin-bottom: 20px;
        font-size: 1.1rem;
        font-weight: 600;
        box-shadow: 0 4px 15px rgba(46, 139, 87, 0.3);
        animation: bounce 2s infinite;
    }
    
    @keyframes bounce {
        0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
        40% {transform: translateY(-8px);}
        60% {transform: translateY(-4px);}
    }
    
    /* Quick Stats */
    .quick-stats {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 25px;
        margin-bottom: 50px;
        animation: fadeInUp 1s ease-out 0.2s both;
    }
    
    .stat-card {
        background: var(--surface);
        border-radius: 20px;
        padding: 30px;
        text-align: center;
        transition: all 0.4s ease;
        border: 1px solid var(--border);
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
        position: relative;
        overflow: hidden;
    }
    
    .stat-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 4px;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
    }
    
    .stat-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
    }
    
    .stat-icon {
        font-size: 3rem;
        margin-bottom: 20px;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        animation: float 3s ease-in-out infinite;
    }
    
    @keyframes float {
        0%, 100% { transform: translateY(0); }
        50% { transform: translateY(-10px); }
    }
    
    .stat-number {
        font-size: 2.5rem;
        font-weight: 800;
        margin-bottom: 8px;
        color: var(--primary);
    }
    
    .stat-label {
        color: var(--text-light);
        font-size: 1rem;
        font-weight: 600;
    }
    
    /* Dashboard Actions */
    .dashboard-actions {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
        gap: 30px;
        margin-bottom: 50px;
        animation: fadeInUp 1s ease-out 0.4s both;
    }
    
    .action-card {
        background: var(--surface);
        border-radius: 20px;
        padding: 35px;
        text-align: center;
        transition: all 0.4s ease;
        border: 1px solid var(--border);
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
        text-decoration: none;
        color: var(--text);
        display: block;
        position: relative;
        overflow: hidden;
    }
    
    .action-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(46, 139, 87, 0.1), transparent);
        transition: left 0.6s;
    }
    
    .action-card:hover::before {
        left: 100%;
    }
    
    .action-card:hover {
        transform: translateY(-12px) scale(1.02);
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        border-color: var(--primary-light);
    }
    
    .action-icon {
        font-size: 3.5rem;
        margin-bottom: 25px;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        transition: transform 0.3s ease;
    }
    
    .action-card:hover .action-icon {
        transform: scale(1.1) rotate(5deg);
    }
    
    .action-title {
        font-size: 1.6rem;
        margin-bottom: 18px;
        font-weight: 700;
        color: var(--primary-dark);
    }
    
    .action-description {
        color: var(--text-light);
        font-size: 1rem;
        margin-bottom: 25px;
        line-height: 1.7;
    }
    
    .action-btn {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        padding: 14px 28px;
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        border-radius: 12px;
        font-weight: 600;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(46, 139, 87, 0.3);
    }
    
    .action-card:hover .action-btn {
        background: linear-gradient(135deg, var(--primary-dark), var(--primary));
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(46, 139, 87, 0.4);
    }
    
    /* Recent Activity */
    .recent-activity {
        background: var(--surface);
        border-radius: 20px;
        padding: 35px;
        margin-bottom: 40px;
        border: 1px solid var(--border);
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
        animation: fadeInUp 1s ease-out 0.6s both;
    }
    
    .section-title {
        font-size: 1.7rem;
        margin-bottom: 25px;
        color: var(--primary-dark);
        display: flex;
        align-items: center;
        gap: 12px;
        font-weight: 700;
    }
    
    .section-title i {
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }
    
    .activity-list {
        list-style: none;
    }
    
    .activity-item {
        display: flex;
        align-items: center;
        gap: 20px;
        padding: 22px;
        border-bottom: 1px solid var(--border);
        background: #fafafa;
        border-radius: 12px;
        margin-bottom: 12px;
        transition: all 0.3s ease;
    }
    
    .activity-item:hover {
        background: #f0f8f4;
        transform: translateX(5px);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    }
    
    .activity-item:last-child {
        margin-bottom: 0;
        border-bottom: none;
    }
    
    .activity-icon {
        width: 55px;
        height: 55px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--primary-light), var(--primary));
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 1.3rem;
        box-shadow: 0 4px 8px rgba(46, 139, 87, 0.3);
    }
    
    .activity-content {
        flex: 1;
    }
    
    .activity-title {
        font-weight: 700;
        margin-bottom: 6px;
        color: var(--text);
        font-size: 1.1rem;
    }
    
    .activity-time {
        font-size: 0.9rem;
        color: var(--text-light);
    }
    
    .activity-badge {
        background: linear-gradient(135deg, var(--success), #38a169);
        color: white;
        padding: 6px 14px;
        border-radius: 20px;
        font-size: 0.85rem;
        font-weight: 700;
        box-shadow: 0 3px 8px rgba(72, 187, 120, 0.3);
    }
    
    /* Footer */
    footer {
        text-align: center;
        padding: 40px 0 30px;
        margin-top: 60px;
        border-top: 2px solid var(--border);
        color: var(--text-light);
    }
    
    footer p {
        font-size: 1rem;
        opacity: 0.8;
    }
    
    /* Responsive Design */
    @media (max-width: 1024px) {
        .header-right {
            flex-direction: column;
            gap: 15px;
        }
        
        .user-info {
            order: 2;
        }
        
        .logout-btn {
            order: 1;
        }
    }
    /* Add this to your existing CSS */
.cards-container {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 24px;
    padding: 20px;
    max-width: 1200px;
    margin: 0 auto;
}

/* For the dual-action card */
.dual-action-card {
    cursor: pointer;
}

.dual-action-card .action-btn-secondary {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    color: #3498db;
    font-weight: 500;
    transition: all 0.3s ease;
}

.dual-action-card .action-btn-secondary:hover {
    color: #2980b9;
    gap: 12px;
}
    
    @media (max-width: 768px) {
        header {
            flex-direction: column;
            gap: 20px;
            text-align: center;
        }
        
        .header-right {
            flex-direction: column;
            gap: 15px;
            width: 100%;
        }
        
        .user-info {
            flex-direction: column;
            text-align: center;
            width: 100%;
        }
        
        .user-details {
            text-align: center;
        }
        
        .logout-btn {
            width: 100%;
            justify-content: center;
        }
        
        .dashboard-header h2 {
            font-size: 2.2rem;
        }
        
        .dashboard-actions {
            grid-template-columns: 1fr;
        }
        
        .quick-stats {
            grid-template-columns: repeat(2, 1fr);
        }
        
        .activity-item {
            flex-direction: column;
            text-align: center;
            gap: 15px;
        }
    }
    
    @media (max-width: 480px) {
        .quick-stats {
            grid-template-columns: 1fr;
        }
        
        .dashboard-header h2 {
            font-size: 2rem;
        }
        
        .dashboard-header p {
            font-size: 1.1rem;
        }
        
        .header-right {
            gap: 12px;
        }
    }
</style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <%
        String usermail = session.getAttribute("useremail").toString();
        String name=session.getAttribute("username").toString();   
        %>
        <header>
            <div class="logo">
                <i class="fas fa-recycle"></i>
                <h1>EcoCycle </h1>
            </div>
            <div class="header-right">
                <div class="user-info">
                    <div class="user-avatar">U</div>
                    <div class="user-details">
                        <div class="user-name">Welcome, Eco Warrior!</div>
                        <div class="user-role"><%=name %></div>
                    </div>
                </div>
                <button class="logout-btn" onclick="logout()">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </button>
            </div>
        </header>

        <!-- Dashboard Header -->
        <div class="dashboard-header">
    <a href="userprofile.jsp" style="text-decoration:none; color:inherit;">
    <div class="page-title">
        <h1>
            <i class="fas fa-recycle"></i> 
            User Profile
        </h1>
    </div>
</a>

            <h2>User Dashboard</h2>
            <p>Manage your recycling activities, track your environmental impact, and redeem your eco-rewards</p>
        </div>
        <!-- Dashboard Actions -->
        <div class="dashboard-actions">
            <a href="uploadplasticwaste.jsp" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-upload"></i>
                </div>
                <div class="action-title">Waste Cleaning Request</div>
                <div class="action-description">
                    Submit your plastic waste for recycling and earn credit points for your environmental contributions
                </div>
                <div class="action-btn">
                    <i class="fas fa-arrow-right"></i> Submit Request
                </div>
            </a>

            <a href="viewstatus.jsp" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-search"></i>
                </div>
                <div class="action-title">View Status</div>
                <div class="action-description">
                    Track the current status of your recycling requests and collection schedules in real-time
                </div>
                <div class="action-btn">
                    <i class="fas fa-arrow-right"></i> Check Status
                </div>
            </a>

            <a href="viewcreditpoint.jsp" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-wallet"></i>
                </div>
                <div class="action-title">View Credit Points</div>
                <div class="action-description">
                    Check your earned credit points and see how close you are to your next sustainability reward
                </div>
                <div class="action-btn">
                    <i class="fas fa-arrow-right"></i> View Points
                </div>
            </a>

            <a href="searchproduct.jsp" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <div class="action-title">Buy Eco Products</div>
                <div class="action-description">
                    Redeem your credit points for sustainable eco-friendly products and environmental merchandise
                </div>
                <div class="action-btn">
                    <i class="fas fa-arrow-right"></i> Shop Now
                </div>
            </a>
  <a href="buyproductusingpoints.jsp" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <div class="action-title">Buy Products From Our Application</div>
                <div class="action-description">
                    Redeem your credit points for sustainable eco-friendly products and environmental merchandise
                </div>
                <div class="action-btn">
                    <i class="fas fa-arrow-right"></i> Shop Now
                </div>
            </a>
         <a href="Exchangmoneyandvoucher.jsp" class="action-card">
        <div class="action-icon">
            <i class="fas fa-exchange-alt"></i>
        </div>
        <div class="action-title">Exchange Points</div>
        <div class="action-description">
            Turn your points into cash or trade for popular vouchers
        </div>
        <div class="action-btn">
            Exchange Points <i class="fas fa-arrow-right"></i>
        </div>
    </a>

  <a href="userbuyedvoucherslist.jsp" class="action-card">
    <div class="action-icon">
        <i class="fas fa-gift"></i>  <!-- Changed from fa-ticket-alt to fa-gift -->
    </div>
    <div class="action-title">Voucher Collection</div>
    <div class="action-description">
        Browse all your purchased and active vouchers
    </div>
    <div class="action-btn">
        See All Vouchers <i class="fas fa-arrow-right"></i>
    </div>
</a>
  <a href="allrecyclecenter.jsp" class="action-card">
    <div class="action-icon">
<i class="fas fa-globe"></i>
    </div>
    <div class="action-title">Recycle Center</div>
    <div class="action-description">
        Browse all your recycle Center
    </div>
    <div class="action-btn">
        See All Centers <i class="fas fa-arrow-right"></i>
    </div>
</a>
<a href="queryraisepage.jsp" class="action-card">
    
    <div class="action-icon">
        <i class="fa-solid fa-headset" style="font-size:40px;"></i>
    </div>
    
    <div class="action-title">Raise Query</div>
    
    <div class="action-description">
        Submit your questions, issues, or feedback to the admin. Track responses and get support for your requests بسهولة.
    </div>
    
    <div class="action-btn">
        <i class="fa-solid fa-paper-plane"></i> Submit Query
    </div>
    
</a>
<a href="uploadedplasticdata.jsp" class="action-card">
    
    <div class="action-icon">
        <i class="fa-solid fa-recycle" style="font-size:40px;"></i>
    </div>
    
    <div class="action-title">Uploaded Plastic Data</div>
    
    <div class="action-description">
        Submit your collected plastic waste details including weight, image, and pickup location. Help recycle waste and earn reward points.
    </div>
    
    <div class="action-btn">
        <i class="fa-solid fa-cloud-arrow-up"></i> Upload Data
    </div>
    
</a>

        </div>
        <footer>
            <p>&copy; 2026 EcoCycle Recycling Portal. Making the planet greener, one recycle at a time.</p>
        </footer>
    </div>

    <script>
        // Add loading animation delays
        document.addEventListener('DOMContentLoaded', function() {
            const statCards = document.querySelectorAll('.stat-card');
            const actionCards = document.querySelectorAll('.action-card');
            
            statCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
            
            actionCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.15 + 0.4}s`;
            });
        });

        // Logout function
        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                // Redirect to logout page or handle session cleanup
                window.location.href = 'index.jsp';
            }
        }
    </script>
</body>
</html>