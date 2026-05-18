<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Query Management Dashboard | Support Portal</title>
    <!-- Google Fonts + Professional Font Stack -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet">
    <!-- Font Awesome 6 (Free Icons) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', system-ui, -apple-system, 'Segoe UI', Roboto, Helvetica, sans-serif;
            background: linear-gradient(135deg, #f5f7fc 0%, #eef2f8 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 1.5rem;
            position: relative;
        }

        /* subtle background pattern */
        body::before {
            content: "";
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: radial-gradient(circle at 10% 20%, rgba(66, 153, 225, 0.03) 0%, transparent 50%);
            pointer-events: none;
            z-index: 0;
        }

        /* main card container */
        .dashboard-container {
            max-width: 1300px;
            width: 100%;
            margin: 0 auto;
            position: relative;
            z-index: 2;
        }

        /* header section with modern glow */
        .portal-header {
            text-align: center;
            margin-bottom: 3rem;
        }

        .badge {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            background: rgba(59, 130, 246, 0.12);
            backdrop-filter: blur(2px);
            padding: 0.4rem 1.2rem;
            border-radius: 60px;
            font-size: 0.8rem;
            font-weight: 500;
            letter-spacing: 0.3px;
            color: #1e4a8a;
            border: 1px solid rgba(59, 130, 246, 0.25);
            margin-bottom: 1.2rem;
        }

        .badge i {
            font-size: 0.85rem;
        }

        h1 {
            font-size: 2.5rem;
            font-weight: 700;
            background: linear-gradient(135deg, #0f2b3d 0%, #1e4b6e 100%);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            letter-spacing: -0.02em;
            margin-bottom: 0.75rem;
        }

        .subhead {
            font-size: 1.05rem;
            color: #4a5b6e;
            max-width: 560px;
            margin: 0 auto;
            line-height: 1.5;
            font-weight: 400;
        }

        /* card grid */
        .query-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 2rem;
            justify-content: center;
            align-items: stretch;
            margin-top: 1rem;
        }

        /* modern card styling */
        .query-card {
            background: rgba(255, 255, 255, 0.96);
            backdrop-filter: blur(0px);
            border-radius: 2rem;
            box-shadow: 0 20px 35px -12px rgba(0, 0, 0, 0.08), 0 1px 2px rgba(0, 0, 0, 0.02);
            transition: all 0.3s cubic-bezier(0.2, 0, 0, 1);
            flex: 1;
            min-width: 280px;
            max-width: 380px;
            border: 1px solid rgba(255, 255, 255, 0.5);
            position: relative;
            overflow: hidden;
        }

        .query-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 28px 40px -16px rgba(0, 32, 64, 0.2);
            border-color: rgba(59, 130, 246, 0.3);
            background: #ffffff;
        }

        /* card inner content */
        .card-inner {
            padding: 2rem 1.8rem 2.2rem;
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        /* icon area */
        .icon-circle {
            width: 64px;
            height: 64px;
            background: linear-gradient(145deg, #eff6ff, #e0eaff);
            border-radius: 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1.5rem;
            color: #2563eb;
            font-size: 2rem;
            transition: all 0.2s;
            box-shadow: 0 6px 12px -8px rgba(0, 0, 0, 0.1);
        }

        .query-card:hover .icon-circle {
            background: linear-gradient(145deg, #2563eb, #1e40af);
            color: white;
            transform: scale(1.02);
        }

        .card-title {
            font-size: 1.65rem;
            font-weight: 700;
            color: #0a2540;
            margin-bottom: 0.6rem;
            letter-spacing: -0.3px;
        }

        .card-description {
            color: #4b5e77;
            line-height: 1.5;
            font-size: 0.95rem;
            margin-bottom: 1.8rem;
            flex-grow: 1;
        }

        /* feature list (tiny micro-interactions) */
        .feature-list {
            list-style: none;
            margin-bottom: 2rem;
        }

        .feature-list li {
            display: flex;
            align-items: center;
            gap: 0.65rem;
            font-size: 0.85rem;
            color: #2c3e50;
            margin-bottom: 0.7rem;
        }

        .feature-list li i {
            color: #2b6cb0;
            font-size: 0.8rem;
            width: 20px;
        }

        /* modern button (anchor styled as button, no backend change) */
        .action-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.7rem;
            background: #f8fafd;
            border: 1px solid #dce5f0;
            padding: 0.85rem 1.2rem;
            border-radius: 44px;
            font-weight: 600;
            font-size: 0.95rem;
            color: #1e4a76;
            text-decoration: none;
            transition: all 0.2s ease;
            width: 100%;
            font-family: inherit;
            cursor: pointer;
            backdrop-filter: blur(2px);
        }

        .action-btn i {
            font-size: 0.9rem;
            transition: transform 0.2s;
        }

        .action-btn:hover {
            background: #2563eb;
            border-color: #2563eb;
            color: white;
            box-shadow: 0 8px 18px -8px rgba(37, 99, 235, 0.4);
        }

        .action-btn:hover i {
            transform: translateX(4px);
            color: white;
        }

        /* card specific accent */
        .card-public .icon-circle {
            background: linear-gradient(145deg, #fef3e8, #ffe6d5);
            color: #e67e22;
        }

        .card-public:hover .icon-circle {
            background: linear-gradient(145deg, #e67e22, #b85e0a);
            color: white;
        }

        .card-center .icon-circle {
            background: linear-gradient(145deg, #e6f7ec, #d4f0dd);
            color: #2c7a4b;
        }

        .card-center:hover .icon-circle {
            background: linear-gradient(145deg, #2c7a4b, #1f5e3a);
            color: white;
        }

        /* extra subtle divider */
        .divider-light {
            height: 1px;
            background: radial-gradient(circle, #cbd5e1 30%, transparent);
            margin: 0.5rem 0 1.2rem 0;
            width: 100%;
        }

        /* responsiveness */
        @media (max-width: 780px) {
            body {
                padding: 1.5rem;
            }
            h1 {
                font-size: 1.9rem;
            }
            .query-grid {
                gap: 1.5rem;
            }
            .card-inner {
                padding: 1.5rem;
            }
            .card-title {
                font-size: 1.45rem;
            }
        }

        /* subtle animated gradient border for modern look */
        .query-card::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: linear-gradient(90deg, #3b82f6, #8b5cf6, #3b82f6);
            opacity: 0;
            transition: opacity 0.3s;
        }

        .query-card:hover::after {
            opacity: 1;
        }

        /* footer (optional brand) */
        .footer-note {
            text-align: center;
            margin-top: 3.5rem;
            font-size: 0.8rem;
            color: #6c7e97;
            border-top: 1px solid rgba(100, 116, 139, 0.2);
            padding-top: 2rem;
            display: flex;
            justify-content: center;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .footer-note span {
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
        }

        /* accessibility and focus */
        .action-btn:focus-visible {
            outline: 2px solid #2563eb;
            outline-offset: 2px;
            border-radius: 44px;
        }
    </style>
</head>
<body>

<div class="dashboard-container">
    
    <!-- header section with modern design -->
    <div class="portal-header">
        <div class="badge">
            <i class="fas fa-database"></i> 
            <span>Query Management System</span>
        </div>
        <h1>
            <i class="fas fa-comment-dots" style="background: none; -webkit-background-clip: unset; color: #2563eb; font-size: 2rem; margin-right: 8px;"></i> 
            Support &amp; Query Center
        </h1>
        <p class="subhead">
            Access public inquiries or manage center-specific requests.  
            Choose your dashboard and take action.
        </p>
    </div>

    <!-- Cards grid - two primary entry points (viewpublicquery.jsp & viewcenterquery.jsp) -->
    <div class="query-grid">
        
        <!-- Card 1: Public Queries (viewpublicquery.jsp) -->
        <div class="query-card card-public">
            <div class="card-inner">
                <div class="icon-circle">
                    <i class="fas fa-globe-asia"></i>
                </div>
                <div class="card-title">Public Queries</div>
                <div class="card-description">
                    Browse and manage publicly submitted questions, feedback, or support tickets visible to all users.
                </div>
                <ul class="feature-list">
                    <li><i class="fas fa-check-circle"></i> Live public submissions</li>
                    <li><i class="fas fa-chart-line"></i> Real-time status updates</li>
                    <li><i class="fas fa-users"></i> Community visibility</li>
                </ul>
                <div class="divider-light"></div>
                <!-- anchor link - original backend jsp remains untouched -->
                <a href="viewpublicquery.jsp" class="action-btn">
                    <span>Access Public Queries</span>
                    <i class="fas fa-arrow-right"></i>
                </a>
            </div>
        </div>

        <!-- Card 2: Center Queries (viewcenterquery.jsp) -->
        <div class="query-card card-center">
            <div class="card-inner">
                <div class="icon-circle">
                    <i class="fas fa-building"></i>
                </div>
                <div class="card-title">Center Queries</div>
                <div class="card-description">
                    Dedicated interface for center-specific inquiries, administrative requests, and internal follow-ups.
                </div>
                <ul class="feature-list">
                    <li><i class="fas fa-shield-alt"></i> Secure center access</li>
                    <li><i class="fas fa-tasks"></i> Priority queue management</li>
                    <li><i class="fas fa-clock"></i> SLA tracking & resolution</li>
                </ul>
                <div class="divider-light"></div>
                <!-- anchor link - points to original JSP without any backend changes -->
                <a href="viewcenterquery.jsp" class="action-btn">
                    <span>Manage Center Queries</span>
                    <i class="fas fa-arrow-right"></i>
                </a>
            </div>
        </div>
    </div>

    <!-- Footer with subtle info and environment indicator (purely decorative) -->
    <div class="footer-note">
        <span><i class="fas-regular fa-shield"></i> Secure Portal</span>
        <span><i class="fas fa-code-branch"></i> Legacy JSP backend preserved</span>
        <span><i class="fas fa-sync-alt"></i> Real-time ready</span>
    </div>
</div>

<!-- additional micro interaction: smooth hover feedback (no js logic modifications) 
     Just minimal optional console-free UI effect (purely presentational) -->
</body>
</html>