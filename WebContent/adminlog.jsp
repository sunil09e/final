<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EcoCycle | Admin Portal</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    :root {
        --primary: #2e7d32;
        --primary-light: #4caf50;
        --primary-dark: #1b5e20;
        --secondary: #ff9800;
        --accent: #8bc34a;
        --light: #f5f5f5;
        --dark: #333;
        --gray: #757575;
        --gray-light: #e0e0e0;
        --industrial-dark: #37474f;
        --industrial-medium: #546e7a;
        --industrial-light: #78909c;
    }
    
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    body {
        background: linear-gradient(135deg, #eceff1 0%, #cfd8dc 100%);
        color: var(--dark);
        line-height: 1.6;
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
    }
    
    .login-container {
        display: flex;
        width: 100%;
        max-width: 1000px;
        min-height: 600px;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
    }
    
    .login-left {
        flex: 1;
        background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary) 50%, var(--accent) 100%);
        color: white;
        padding: 50px 40px;
        display: flex;
        flex-direction: column;
        justify-content: center;
        position: relative;
        overflow: hidden;
    }
    
    .login-left::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="M0,0 L100,0 L100,100 Z" fill="rgba(255,255,255,0.05)"/></svg>');
        background-size: cover;
    }
    
    .logo {
        display: flex;
        align-items: center;
        margin-bottom: 30px;
        z-index: 1;
        position: relative;
    }
    
    .logo i {
        font-size: 2.8rem;
        margin-right: 15px;
        color: var(--accent);
    }
    
    .logo h1 {
        font-size: 2.2rem;
        font-weight: 700;
    }
    
    .logo span {
        color: var(--accent);
    }
    
    .welcome-text {
        margin-bottom: 30px;
        z-index: 1;
        position: relative;
    }
    
    .welcome-text h2 {
        font-size: 1.8rem;
        margin-bottom: 15px;
        font-weight: 600;
    }
    
    .welcome-text p {
        font-size: 1.1rem;
        opacity: 0.9;
        line-height: 1.7;
    }
    
    .features {
        margin-top: 40px;
        z-index: 1;
        position: relative;
    }
    
    .feature {
        display: flex;
        align-items: center;
        margin-bottom: 20px;
    }
    
    .feature i {
        font-size: 1.3rem;
        margin-right: 15px;
        color: var(--accent);
        width: 24px;
        text-align: center;
    }
    
    .login-right {
        flex: 1;
        background: white;
        padding: 50px 40px;
        display: flex;
        flex-direction: column;
        justify-content: center;
    }
    
    .login-header {
        margin-bottom: 40px;
        text-align: center;
    }
    
    .login-header h2 {
        font-size: 1.8rem;
        color: var(--industrial-dark);
        margin-bottom: 10px;
        font-weight: 600;
    }
    
    .login-header p {
        color: var(--gray);
        font-size: 1rem;
    }
    
    .login-form {
        width: 100%;
    }
    
    .form-group {
        margin-bottom: 25px;
        position: relative;
    }
    
    .form-group label {
        display: block;
        margin-bottom: 8px;
        font-weight: 500;
        color: var(--industrial-dark);
        font-size: 0.95rem;
    }
    
    .input-with-icon {
        position: relative;
    }
    
    .input-with-icon i {
        position: absolute;
        left: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: var(--industrial-medium);
        font-size: 1.1rem;
    }
    
    .form-control {
        width: 100%;
        padding: 14px 15px 14px 45px;
        border: 1px solid var(--gray-light);
        border-radius: 8px;
        font-size: 1rem;
        transition: all 0.3s ease;
        background-color: #f9f9f9;
    }
    
    .form-control:focus {
        outline: none;
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(46, 125, 50, 0.1);
        background-color: white;
    }
    
    .login-btn {
        width: 100%;
        padding: 14px;
        background: linear-gradient(to right, var(--primary), var(--primary-dark));
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }
    
    .login-btn:hover {
        background: linear-gradient(to right, var(--primary-dark), var(--primary));
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(46, 125, 50, 0.3);
    }
    
    .login-btn:active {
        transform: translateY(0);
    }
    
    .divider {
        display: flex;
        align-items: center;
        margin: 30px 0;
        color: var(--gray);
    }
    
    .divider::before, .divider::after {
        content: "";
        flex: 1;
        height: 1px;
        background: var(--gray-light);
    }
    
    .divider span {
        padding: 0 15px;
        font-size: 0.9rem;
    }
    
    .industrial-elements {
        display: flex;
        justify-content: space-between;
        margin-top: 30px;
    }
    
    .industrial-element {
        text-align: center;
        flex: 1;
        padding: 15px;
        background: #f5f5f5;
        border-radius: 8px;
        margin: 0 5px;
    }
    
    .industrial-element i {
        font-size: 1.5rem;
        color: var(--primary);
        margin-bottom: 10px;
    }
    
    .industrial-element p {
        font-size: 0.8rem;
        color: var(--industrial-medium);
        font-weight: 500;
    }
    
    .footer {
        margin-top: 40px;
        text-align: center;
        color: var(--gray);
        font-size: 0.9rem;
    }
    
    @media (max-width: 768px) {
        .login-container {
            flex-direction: column;
            max-width: 500px;
        }
        
        .login-left, .login-right {
            padding: 40px 30px;
        }
        
        .industrial-elements {
            flex-wrap: wrap;
        }
        
        .industrial-element {
            flex: 0 0 calc(50% - 10px);
            margin-bottom: 10px;
        }
    }
</style>
</head>
<body>
    <div class="login-container">
        <div class="login-left">
            <div class="logo">
                <i class="fas fa-recycle"></i>
                <h1>Eco<span>Cycle</span></h1>
            </div>
            
            <div class="welcome-text">
                <h2>Admin Portal</h2>
                <p>Access the EcoCycle waste management system to monitor, approve, and manage collection requests from contributors.</p>
            </div>
            
            <div class="features">
                <div class="feature">
                    <i class="fas fa-shield-alt"></i>
                    <span>Secure authentication system</span>
                </div>
                <div class="feature">
                    <i class="fas fa-chart-line"></i>
                    <span>Real-time analytics dashboard</span>
                </div>
                <div class="feature">
                    <i class="fas fa-cogs"></i>
                    <span>Industrial-grade management tools</span>
                </div>
                <div class="feature">
                    <i class="fas fa-leaf"></i>
                    <span>Sustainability tracking</span>
                </div>
            </div>
        </div>
        
        <div class="login-right">
            <div class="login-header">
                <h2>Administrator Sign In</h2>
                <p>Enter your credentials to access the management system</p>
            </div>
            
            <form class="login-form" action="adminlog" method="post">
                <div class="form-group">
                    <label for="adminmail">Email Address</label>
                    <div class="input-with-icon">
                        <i class="fas fa-envelope"></i>
                        <input type="email" class="form-control" id="adminmail" name="adminmail" placeholder="Enter your email address" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="adminpassword">Password</label>
                    <div class="input-with-icon">
                        <i class="fas fa-lock"></i>
                        <input type="password" class="form-control" id="adminpassword" name="adminpassword" placeholder="Enter your password" required>
                    </div>
                </div>
                
                <button type="submit" class="login-btn">
                    <i class="fas fa-sign-in-alt"></i>
                    Login to Dashboard
                </button>
            </form>
            
            <div class="divider">
                <span>Industrial Features</span>
            </div>
            
            <div class="industrial-elements">
                <div class="industrial-element">
                    <i class="fas fa-industry"></i>
                    <p>Waste Tracking</p>
                </div>
                <div class="industrial-element">
                    <i class="fas fa-truck-loading"></i>
                    <p>Collection Management</p>
                </div>
                <div class="industrial-element">
                    <i class="fas fa-chart-pie"></i>
                    <p>Analytics</p>
                </div>
                <div class="industrial-element">
                    <i class="fas fa-recycle"></i>
                    <p>Recycling Stats</p>
                </div>
            </div>
            
            <div class="footer">
                <p>EcoCycle Waste Management System &copy; 2025</p>
            </div>
        </div>
    </div>
</body>
</html>