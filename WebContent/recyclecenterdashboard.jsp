<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recycle Center Dashboard - EcoCycle</title>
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
    
    /* Header & Navigation */
    header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 20px 0;
        margin-bottom: 40px;
        border-bottom: 2px solid var(--border);
        background: var(--surface);
        border-radius: 15px;
        padding: 20px 30px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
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
    
    .nav-container {
        display: flex;
        align-items: center;
        gap: 30px;
    }
    
    .nav-links {
        display: flex;
        gap: 20px;
    }
    
    .nav-links a {
        color: var(--text);
        text-decoration: none;
        font-weight: 600;
        padding: 12px 20px;
        border-radius: 12px;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        gap: 10px;
        border: 2px solid transparent;
    }
    
    .nav-links a:hover {
        background: var(--primary-light);
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(46, 139, 87, 0.3);
    }
    
    .nav-links a.active {
        background: var(--primary);
        color: white;
        border-color: var(--primary-dark);
        box-shadow: 0 4px 12px rgba(46, 139, 87, 0.4);
    }
    
    .user-info {
        display: flex;
        align-items: center;
        gap: 15px;
        background: linear-gradient(135deg, var(--surface), #f7fafc);
        padding: 12px 20px;
        border-radius: 12px;
        border: 1px solid var(--border);
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
    }
    
    .user-avatar {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.2rem;
        font-weight: bold;
        color: white;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }
    
    .logout-btn {
        background: linear-gradient(135deg, var(--danger), #e53e3e);
        color: white;
        border: none;
        padding: 12px 24px;
        border-radius: 12px;
        cursor: pointer;
        font-weight: 600;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        gap: 8px;
        box-shadow: 0 4px 12px rgba(245, 101, 101, 0.3);
    }
    
    .logout-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 18px rgba(245, 101, 101, 0.4);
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
    
    .center-badge {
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
        grid-template-columns: repeat(auto-fit, minmax(380px, 1fr));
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
    
    /* Pending Requests */
    .pending-requests {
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
    
    .requests-list {
        list-style: none;
    }
    
    .request-item {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 20px;
        padding: 22px;
        border-bottom: 1px solid var(--border);
        background: #fafafa;
        border-radius: 12px;
        margin-bottom: 12px;
        transition: all 0.3s ease;
    }
    
    .request-item:hover {
        background: #f0f8f4;
        transform: translateX(5px);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    }
    
    .request-item:last-child {
        margin-bottom: 0;
        border-bottom: none;
    }
    
    .request-info {
        display: flex;
        align-items: center;
        gap: 18px;
        flex: 1;
    }
    
    .request-icon {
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
    
    .request-details {
        flex: 1;
    }
    
    .request-title {
        font-weight: 700;
        margin-bottom: 6px;
        color: var(--text);
        font-size: 1.1rem;
    }
    
    .request-meta {
        font-size: 0.9rem;
        color: var(--text-light);
    }
    
    .request-badge {
        background: linear-gradient(135deg, var(--warning), var(--accent));
        color: white;
        padding: 8px 16px;
        border-radius: 20px;
        font-size: 0.85rem;
        font-weight: 700;
        box-shadow: 0 3px 8px rgba(237, 137, 54, 0.3);
        animation: pulse 2s infinite;
    }
    
    /* Footer */
    footer {
        text-align: center;
        padding: 30px 0;
        margin-top: 60px;
        border-top: 2px solid var(--border);
        color: var(--text-light);
        font-size: 0.95rem;
    }
    
    .mobile-menu {
        display: none;
        font-size: 1.5rem;
        cursor: pointer;
        color: var(--primary);
    }
    
    /* Responsive Design */
    @media (max-width: 1200px) {
        .dashboard-actions {
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
        }
    }
    
    @media (max-width: 768px) {
        .nav-links {
            display: none;
            position: absolute;
            top: 120px;
            left: 20px;
            right: 20px;
            background: var(--surface);
            padding: 25px;
            flex-direction: column;
            z-index: 1000;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            border: 1px solid var(--border);
        }
        
        .nav-links.active {
            display: flex;
        }
        
        .mobile-menu {
            display: block;
        }
        
        .nav-container {
            gap: 20px;
        }
        
        .dashboard-header h2 {
            font-size: 2.2rem;
        }
        
        .dashboard-actions {
            grid-template-columns: 1fr;
        }
        
        .user-info {
            flex-direction: column;
            gap: 10px;
            text-align: center;
        }
        
        .request-item {
            flex-direction: column;
            text-align: center;
            gap: 15px;
        }
        
        .request-info {
            flex-direction: column;
        }
        
        header {
            flex-direction: column;
            gap: 20px;
            text-align: center;
        }
        
        .logo {
            justify-content: center;
        }
    }
</style>
</head>
<body>
    <div class="container">
        <header>
            <div class="logo">
                <i class="fas fa-recycle"></i>
                <h1>EcoCycle </h1>
            </div>
            <%
            String centername=session.getAttribute("centerName").toString();
            
            %>
            <div class="nav-container">
                <nav class="nav-links">
                    <a href="#" class="active"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                    <a href="viewpublicrequest.jsp"><i class="fas fa-list"></i> Public Requests</a>
                    <a href="acceptthewastecollect.jsp"><i class="fas fa-calendar-check"></i> Schedule</a>
                    <a href="collectplasticgivepoints.jsp"><i class="fas fa-coins"></i> Credit Points</a>
                </nav>
                
                <div class="user-info">
                    <div class="user-avatar">RC</div>
                    <div>
                        <div class="user-name"><%=centername %></div>
                    </div>
                </div>
                
                <button class="logout-btn" onclick="logout()">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </button>
                
                <div class="mobile-menu">
                    <i class="fas fa-bars"></i>
                </div>
            </div>
        </header>

        <!-- Dashboard Header -->
        <div class="dashboard-header">
            <a href="recyclingprofile.jsp" style="text-decoration:none;">
    <div class="center-badge">
        <i class="fas fa-industry"></i>
        <span> Recycling Profile</span>
    </div>
</a>

            <h2>Operations Dashboard</h2>
            <p>Monitor recycling operations, manage collection schedules, and optimize your industrial recycling workflow</p>
        </div>

        <!-- Quick Stats -->


        <!-- Dashboard Actions -->
        <div class="dashboard-actions">
            <a href="viewpublicrequest.jsp" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-list-alt"></i>
                </div>
                <div class="action-title">View All Public Requests</div>
                <div class="action-description">
                    Monitor and manage all incoming plastic waste collection requests from the community. Review details and prioritize based on location and quantity.
                </div>
                <div class="action-btn">
                    <i class="fas fa-eye"></i> View Requests
                </div>
            </a>

            <a href="acceptthewastecollect.jsp" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-calendar-check"></i>
                </div>
                <div class="action-title">Accept Waste Collection Schedule</div>
                <div class="action-description">
                    Review and accept waste collection schedules. Coordinate pickup times and assign collection teams for efficient operations.
                </div>
                <div class="action-btn">
                    <i class="fas fa-check-circle"></i> Manage Schedule
                </div>
            </a>

            <a href="collectplasticgivepoints.jsp" class="action-card">
                <div class="action-icon">
                    <i class="fas fa-coins"></i>
                </div>
                <div class="action-title">Collect Plastic & Give Credit Points</div>
                <div class="action-description">
                    Process collected plastic waste and allocate credit points to users. Track quantities and maintain accurate reward distribution.
                </div>
                <div class="action-btn">
                    <i class="fas fa-recycle"></i> Process Collection
                </div>
            </a>
      <a href="centerqueryraisepage.jsp" class="action-card">
    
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

        </div>


        <!-- Footer -->
        <footer>
            <p>&copy; 2025 EcoCycle Industrial Recycling Management System. Optimizing sustainability through technology.</p>
        </footer>
    </div>

    <script>
        // Mobile menu toggle
        document.querySelector('.mobile-menu').addEventListener('click', function() {
            document.querySelector('.nav-links').classList.toggle('active');
        });

        // Logout function
        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                // Add your logout logic here
                window.location.href = 'index.jsp';
            }
        }

        // Set active nav link
        document.addEventListener('DOMContentLoaded', function() {
            const currentPage = window.location.pathname.split('/').pop();
            const navLinks = document.querySelectorAll('.nav-links a');
            
            navLinks.forEach(link => {
                if (link.getAttribute('href') === currentPage) {
                    link.classList.add('active');
                } else {
                    link.classList.remove('active');
                }
            });
        });

        // Add loading animation
        document.addEventListener('DOMContentLoaded', function() {
            const elements = document.querySelectorAll('.stat-card, .action-card');
            elements.forEach((element, index) => {
                element.style.animationDelay = `${index * 0.1}s`;
            });
        });
    </script>
</body>
</html>