<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>EcoPlast Analytics | Dashboard</title>
    <!-- Google Fonts for modern typography -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet">
    <!-- Font Awesome 6 (free icons) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1.5rem;
            position: relative;
        }

        /* subtle eco pattern overlay */
        body::before {
            content: "";
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: radial-gradient(#2e7d32 1px, transparent 1px);
            background-size: 32px 32px;
            opacity: 0.08;
            pointer-events: none;
            z-index: 0;
        }

        /* main glassmorphic card container */
        .dashboard-container {
            max-width: 1200px;
            width: 100%;
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(2px);
            border-radius: 2rem;
            box-shadow: 0 25px 45px -12px rgba(0, 32, 0, 0.35), 0 4px 12px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            transition: all 0.2s ease;
            z-index: 2;
            border: 1px solid rgba(46, 125, 50, 0.25);
        }

        /* header area with green theme */
        .hero-section {
            background: linear-gradient(105deg, #1b5e20 0%, #2e7d32 45%, #388e3c 100%);
            padding: 2rem 2.5rem;
            position: relative;
        }

        .hero-section::after {
            content: '';
            position: absolute;
            bottom: -20px;
            left: 0;
            width: 100%;
            height: 40px;
            background: inherit;
            filter: blur(12px);
            opacity: 0.3;
            z-index: -1;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 1rem;
            flex-wrap: wrap;
            justify-content: space-between;
        }

        .logo-area {
            display: flex;
            align-items: center;
            gap: 0.85rem;
        }

        .logo-icon {
            background: rgba(255, 255, 255, 0.2);
            width: 52px;
            height: 52px;
            border-radius: 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.9rem;
            color: #f1f8e9;
            backdrop-filter: blur(2px);
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .title h1 {
            font-size: 1.9rem;
            font-weight: 700;
            letter-spacing: -0.3px;
            color: #ffffff;
            margin-bottom: 0.25rem;
            text-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .title p {
            font-size: 0.9rem;
            font-weight: 500;
            color: #dcedc8;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .green-badge {
            background: #c8e6c9;
            color: #1b5e20;
            padding: 0.2rem 0.8rem;
            border-radius: 40px;
            font-size: 0.7rem;
            font-weight: 700;
        }

        /* card grid for the two action links */
        .action-grid {
            padding: 3rem 2.5rem;
            display: flex;
            flex-wrap: wrap;
            gap: 2rem;
            justify-content: center;
            align-items: center;
        }

        .feature-card {
            flex: 1;
            min-width: 260px;
            background: white;
            border-radius: 1.5rem;
            transition: all 0.3s cubic-bezier(0.2, 0.9, 0.4, 1.1);
            text-decoration: none;
            color: #1e2a1e;
            display: block;
            box-shadow: 0 10px 20px -8px rgba(0, 32, 0, 0.12);
            border: 1px solid #e9f5e9;
            overflow: hidden;
            position: relative;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 28px 32px -16px rgba(27, 94, 32, 0.3);
            border-color: #81c784;
        }

        .card-content {
            padding: 2rem 1.8rem;
            text-align: center;
        }

        .icon-circle {
            background: linear-gradient(145deg, #e8f5e9, #c8e6c9);
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem auto;
            transition: all 0.2s;
            color: #2e7d32;
            font-size: 2.4rem;
            box-shadow: 0 6px 12px rgba(46,125,50,0.15);
        }

        .feature-card:hover .icon-circle {
            background: #2e7d32;
            color: white;
            transform: scale(1.02);
        }

        .feature-card h3 {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: #1b5e20;
        }

        .feature-card p {
            font-size: 0.95rem;
            line-height: 1.5;
            color: #2c3e2b;
            font-weight: 500;
            margin-bottom: 1.2rem;
        }

        .card-footer {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            font-weight: 600;
            color: #2e7d32;
            background: #f1f8e9;
            padding: 0.5rem 1.2rem;
            border-radius: 40px;
            font-size: 0.85rem;
            transition: all 0.2s;
            margin-top: 0.5rem;
        }

        .feature-card:hover .card-footer {
            background: #2e7d32;
            color: white;
            gap: 0.7rem;
        }

        .feature-card:hover .card-footer i {
            transform: translateX(4px);
        }

        /* extra decoration: leaf accent */
        .green-accent {
            border-top: 4px solid #66bb6a;
            width: 70px;
            margin: 0 auto 1rem auto;
            border-radius: 2px;
        }

        /* informative status bar (eco metrics - just UI style) */
        .info-strip {
            background: #f1f8e9;
            padding: 1rem 2rem;
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 1rem;
            border-top: 1px solid #c8e6c9;
            font-size: 0.85rem;
            color: #2b5e2b;
        }

        .metric {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .metric i {
            font-size: 1.1rem;
            color: #388e3c;
        }
   .back-button-wrapper {
        margin-top: 1.2rem;
    }
    .back-btn {
        background: rgba(255, 255, 255, 0.18);
        backdrop-filter: blur(4px);
        border: 1px solid rgba(255, 255, 255, 0.3);
        color: white;
        padding: 0.6rem 1.2rem;
        border-radius: 40px;
        cursor: pointer;
        font-size: 0.85rem;
        font-weight: 500;
        display: inline-flex;
        align-items: center;
        gap: 10px;
        transition: all 0.25s ease;
        font-family: 'Inter', sans-serif;
    }
    .back-btn:hover {
        background: rgba(255, 255, 255, 0.3);
        transform: translateX(-3px);
        gap: 12px;
        cursor: pointer;
    }
    .back-btn:active {
        transform: translateX(0);
    }
        /* Responsive touches */
        @media (max-width: 720px) {
            .hero-section {
                padding: 1.5rem;
            }
            .title h1 {
                font-size: 1.4rem;
            }
            .action-grid {
                padding: 2rem 1.5rem;
                gap: 1.5rem;
            }
            .card-content {
                padding: 1.5rem;
            }
            .icon-circle {
                width: 64px;
                height: 64px;
                font-size: 2rem;
            }
            .feature-card h3 {
                font-size: 1.5rem;
            }
        }

        /* subtle glow for accessibility */
        a:focus-visible {
            outline: 3px solid #2e7d32;
            outline-offset: 4px;
            border-radius: 1.5rem;
        }

        /* Keep backend 100% untouched — all JSP code remains original */
        /* no change to any backend logic, only presentational HTML/CSS */
    </style>
</head>
<body>
<div class="dashboard-container">
    <div class="hero-section">
        <div class="brand">
            <div class="logo-area">
                <div class="logo-icon">
                    <i class="fas fa-leaf"></i>
                </div>
                <div class="title">
                    <h1>PlasticTrace <span style="font-weight: 500;">|</span> EcoAnalytics</h1>
                    <p><i class="fas fa-chart-line"></i> Real-time sustainability metrics <span class="green-badge"><i class="fas fa-recycle"></i> Green Initiative</span></p>
                </div>
            </div>
            <div class="green-badge" style="background: #ffffff20; color: #f5f5dc;">
                <i class="fas fa-chart-simple"></i> v2.0
            </div>
        </div>
        <div class="back-button-wrapper">
    <button onclick="window.history.back()" class="back-btn">
        <i class="fas fa-arrow-left"></i> 
        <span>Back</span>
    </button>
</div>
    </div>

    <!-- ACTION CARDS: both links exactly preserve original JSP endpoints -->
    <div class="action-grid">
        <!-- Card 1: view Plastic Kg's (totalkgplasticrotation.jsp) -->
        <a href="totalkgplasticrotation.jsp" class="feature-card" id="plasticKgCard">
            <div class="card-content">
                <div class="icon-circle">
                    <i class="fas fa-weight-hanging"></i>
                </div>
                <div class="green-accent"></div>
                <h3>Plastic KG's</h3>
                <p>Monitor total plastic weight, track circular rotation metrics and cumulative kilograms with precision.</p>
                <div class="card-footer">
                    <span>View Dashboard</span> <i class="fas fa-arrow-right"></i>
                </div>
            </div>
        </a>

        <!-- Card 2: View Ranking of Order (ranking.jsp) -->
        <a href="ranking.jsp" class="feature-card" id="rankingCard">
            <div class="card-content">
                <div class="icon-circle">
                    <i class="fas fa-trophy"></i>
                </div>
                <div class="green-accent"></div>
                <h3>Order Ranking</h3>
                <p>Analyze order performance, ranking insights, and leaderboard analytics to optimize sustainability.</p>
                <div class="card-footer">
                    <span>Explore Ranking</span> <i class="fas fa-arrow-right"></i>
                </div>
            </div>
        </a>
    </div>

    <!-- Decorative info strip - only UI enhancement, no backend logic change -->
    <div class="info-strip">
        <div class="metric">
            <i class="fas fa-charging-station"></i>
            <span>Live data from backend systems</span>
        </div>
        <div class="metric">
            <i class="fas fa-clock"></i>
            <span>Session: active · real-time metrics</span>
        </div>
        <div class="metric">
            <i class="fas fa-chart-pie"></i>
            <span>Eco reporting | ISO 14001 ready</span>
        </div>
    </div>
</div>

<!-- 
    *************************************************************
    * NO BACKEND CODE MODIFIED — all original JSP logic untouched *
    * Only UI/UX improvements with green theme, modern layout    *
    * JSP endpoints: totalkgplasticrotation.jsp & ranking.jsp    *
    * remain exactly as provided. No scriptlet or logic changes. *
    *************************************************************
-->
</body>
</html>