<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EcoCycle - Plastic Recycling Portal</title>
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
        
        /* Navigation Bar */
        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 25px 30px;
            margin-bottom: 50px;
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
            font-size: 3rem;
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
            font-size: 2.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .tagline {
            font-size: 1.3rem;
            color: var(--text-light);
            margin-top: 8px;
            font-weight: 500;
        }
        
        .nav-links {
            display: flex;
            gap: 25px;
        }
        
        .nav-links a {
            color: var(--text);
            text-decoration: none;
            font-weight: 600;
            font-size: 1.1rem;
            padding: 14px 25px;
            border-radius: 15px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            border: 2px solid transparent;
        }
        
        .nav-links a:hover {
            background: var(--primary-light);
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(46, 139, 87, 0.3);
        }
        
        .nav-links a.active {
            background: var(--primary);
            color: white;
            border-color: var(--primary-dark);
            box-shadow: 0 6px 18px rgba(46, 139, 87, 0.4);
        }
        
        .mobile-menu {
            display: none;
            font-size: 1.8rem;
            cursor: pointer;
            color: var(--primary);
            background: none;
            border: none;
        }
        
        /* Hero Section */
        .hero {
            text-align: center;
            padding: 80px 20px;
            margin-bottom: 60px;
            animation: fadeInUp 1s ease-out;
        }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .hero h2 {
            font-size: 3.5rem;
            margin-bottom: 25px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-weight: 800;
            line-height: 1.2;
        }
        
        .hero p {
            font-size: 1.4rem;
            max-width: 800px;
            margin: 0 auto 40px;
            color: var(--text-light);
            line-height: 1.8;
        }
        
        .btn {
            display: inline-flex;
            align-items: center;
            gap: 12px;
            padding: 18px 35px;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            text-decoration: none;
            border-radius: 15px;
            font-weight: 700;
            font-size: 1.2rem;
            transition: all 0.3s ease;
            box-shadow: 0 6px 20px rgba(46, 139, 87, 0.3);
            border: none;
            cursor: pointer;
        }
        
        .btn:hover {
            background: linear-gradient(135deg, var(--primary-dark), var(--primary));
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0 12px 30px rgba(46, 139, 87, 0.4);
        }
        
        /* Portal Cards */
        .portal-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(380px, 1fr));
            gap: 35px;
            margin: 80px 0;
            animation: fadeInUp 1s ease-out 0.3s both;
        }
        
        .card {
            background: var(--surface);
            border-radius: 25px;
            padding: 40px 35px;
            text-align: center;
            transition: all 0.4s ease;
            border: 1px solid var(--border);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            position: relative;
            overflow: hidden;
        }
        
        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
        }
        
        .card:hover {
            transform: translateY(-15px) scale(1.02);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
            border-color: var(--primary-light);
        }
        
        .card-icon {
            font-size: 4rem;
            margin-bottom: 25px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            transition: transform 0.3s ease;
            animation: float 3s ease-in-out infinite;
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-12px); }
        }
        
        .card:hover .card-icon {
            transform: scale(1.1) rotate(5deg);
        }
        
        .card h3 {
            font-size: 2rem;
            margin-bottom: 20px;
            color: var(--primary-dark);
            font-weight: 700;
        }
        
        .card p {
            margin-bottom: 30px;
            color: var(--text-light);
            font-size: 1.1rem;
            line-height: 1.7;
        }
        
        .card .btn {
            padding: 14px 28px;
            font-size: 1.1rem;
        }
        
        /* Stats Section */
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            margin: 80px 0;
            background: var(--surface);
            border-radius: 25px;
            padding: 50px 35px;
            border: 1px solid var(--border);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            animation: fadeInUp 1s ease-out 0.5s both;
        }
        
        .stat-item {
            text-align: center;
            padding: 20px;
            transition: transform 0.3s ease;
        }
        
        .stat-item:hover {
            transform: translateY(-8px);
        }
        
        .stat-number {
            font-size: 3rem;
            font-weight: 800;
            color: var(--primary);
            margin-bottom: 10px;
            display: block;
        }
        
        .stat-label {
            font-size: 1.2rem;
            color: var(--text-light);
            font-weight: 600;
        }
        
        /* Footer */
        footer {
            text-align: center;
            padding: 50px 0 30px;
            margin-top: 80px;
            border-top: 2px solid var(--border);
            color: var(--text-light);
        }
        
        .footer-links {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 30px;
            margin: 25px 0 35px;
        }
        
        .footer-links a {
            color: var(--text-light);
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            padding: 8px 16px;
            border-radius: 8px;
        }
        
        .footer-links a:hover {
            color: var(--primary);
            background: rgba(46, 139, 87, 0.1);
            transform: translateY(-2px);
        }
        
        footer p {
            font-size: 1rem;
            opacity: 0.8;
        }
        
        /* Responsive Design */
        @media (max-width: 1024px) {
            .portal-cards {
                grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            }
        }
        
        @media (max-width: 768px) {
            .nav-links {
                display: none;
                position: absolute;
                top: 140px;
                left: 20px;
                right: 20px;
                background: var(--surface);
                padding: 30px;
                flex-direction: column;
                z-index: 1000;
                border-radius: 20px;
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
                border: 1px solid var(--border);
            }
            
            .nav-links.active {
                display: flex;
            }
            
            .mobile-menu {
                display: block;
            }
            
            .hero h2 {
                font-size: 2.8rem;
            }
            
            .hero p {
                font-size: 1.2rem;
            }
            
            .portal-cards {
                grid-template-columns: 1fr;
                gap: 25px;
            }
            
            .card {
                padding: 35px 25px;
            }
            
            nav {
                flex-direction: column;
                gap: 20px;
                text-align: center;
                padding: 25px;
            }
            
            .logo {
                justify-content: center;
                text-align: center;
            }
            
            .stats {
                grid-template-columns: repeat(2, 1fr);
                padding: 35px 25px;
            }
        }
        
        @media (max-width: 480px) {
            .hero h2 {
                font-size: 2.2rem;
            }
            
            .hero p {
                font-size: 1.1rem;
            }
            
            .card h3 {
                font-size: 1.7rem;
            }
            
            .stats {
                grid-template-columns: 1fr;
            }
            
            .footer-links {
                flex-direction: column;
                gap: 15px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <nav>
            <div class="logo">
                <i class="fas fa-recycle"></i>
                <div>
                    <h1>EcoCycle </h1>
                    <div class="tagline">Transforming Plastic Waste into Resources</div>
                </div>
            </div>
            
            <div class="nav-links">
                <a href="userlog.jsp" class="active"><i class="fas fa-user"></i> User Portal</a>
                <a href="recyclecenterlog.jsp"><i class="fas fa-industry"></i> Recycle Center</a>
                <a href="adminlog.jsp"><i class="fas fa-cog"></i> Admin Portal</a>
            </div>
            
            <button class="mobile-menu">
                <i class="fas fa-bars"></i>
            </button>
        </nav>
        
        <section class="hero">
            <h2>Welcome to EcoCycle Recycling Portal</h2>
            <p>Join our mission to reduce plastic pollution and create a sustainable future. Our platform connects users, recycling centers, and administrators to streamline the recycling process.</p>
            <a href="#portals" class="btn">
                <i class="fas fa-play-circle"></i> Get Started
            </a>
        </section>
 
        
        <section id="portals" class="portal-cards">
            <div class="card">
                <i class="fas fa-user card-icon"></i>
                <h3>User Portal</h3>
                <p>Find recycling centers near you, track your recycling activities, and earn rewards for your contributions to a cleaner environment.</p>
                <a href="userlog.jsp" class="btn">Access Portal</a>
            </div>
            
            <div class="card">
                <i class="fas fa-industry card-icon"></i>
                <h3>Recycle Center</h3>
                <p>Manage incoming plastic materials, track processing metrics, and coordinate with users and administrators efficiently.</p>
                <a href="recyclecenterlog.jsp" class="btn">Access Portal</a>
            </div>
            
            <div class="card">
                <i class="fas fa-cog card-icon"></i>
                <h3>Admin Portal</h3>
                <p>Monitor system performance, manage users and centers, and generate comprehensive reports on recycling activities.</p>
                <a href="adminlog.jsp" class="btn">Access Portal</a>
            </div>
     <div class="card">
                <i class="fas fa-user card-icon"></i>
                <h3> Community</h3>
                <p>This is for community,Go and Watch Total Kg of Plastic Rotation,View A Ranking</p>
                <a href="community.jsp" class="btn">Access Portal</a>
            </div>
        </section>
        
        <footer>
            <div class="footer-links">
                <a href="#"><i class="fas fa-info-circle"></i> About Us</a>
                <a href="#"><i class="fas fa-envelope"></i> Contact</a>
                <a href="#"><i class="fas fa-shield-alt"></i> Privacy Policy</a>
                <a href="#"><i class="fas fa-file-contract"></i> Terms of Service</a>
            </div>
            <p>&copy; 2026  EcoCycle Recycling Portal. All rights reserved. Making sustainability accessible to everyone.</p>
        </footer>
    </div>

    <script>
        // Mobile menu toggle
        document.querySelector('.mobile-menu').addEventListener('click', function() {
            document.querySelector('.nav-links').classList.toggle('active');
        });
        
        // Set active nav link based on current page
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
            
            // Add staggered animation to cards
            const cards = document.querySelectorAll('.card');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.2}s`;
            });
        });

        // Smooth scrolling for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });
    </script>
</body>
</html>