<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recycle Center Login - EcoCycle</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    :root {
        --primary: #2e7d32;
        --primary-light: #4caf50;
        --primary-dark: #1b5e20;
        --secondary: #ff9800;
        --accent: #8bc34a;
        --industrial-blue: #37474f;
        --industrial-gray: #546e7a;
        --industrial-light: #78909c;
        --light-bg: #f5f7fa;
        --card-bg: #ffffff;
        --text-dark: #263238;
        --text-light: #607d8b;
    }
    
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    body {
        background: linear-gradient(135deg, #e3f2fd 0%, #f1f8e9 100%);
        color: var(--text-dark);
        line-height: 1.6;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }
    
    .container {
        max-width: 1200px;
        margin: 0 auto;
        width: 100%;
    }
    
    .login-layout {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 40px;
        align-items: center;
    }
    
    .brand-section {
        padding: 30px;
    }
    
    .logo {
        display: flex;
        align-items: center;
        margin-bottom: 20px;
    }
    
    .logo i {
        font-size: 3.5rem;
        color: var(--primary);
        margin-right: 15px;
    }
    
    .logo-text h1 {
        font-size: 2.8rem;
        font-weight: 700;
        color: var(--industrial-blue);
    }
    
    .logo-text span {
        color: var(--primary);
    }
    
    .tagline {
        font-size: 1.3rem;
        color: var(--text-light);
        margin-bottom: 30px;
        font-weight: 500;
    }
    
    .features {
        margin-top: 40px;
    }
    
    .features h3 {
        font-size: 1.4rem;
        color: var(--industrial-blue);
        margin-bottom: 20px;
        font-weight: 600;
    }
    
    .feature-list {
        display: grid;
        grid-template-columns: 1fr;
        gap: 15px;
    }
    
    .feature-item {
        display: flex;
        align-items: center;
        gap: 15px;
        padding: 12px;
        background: rgba(255, 255, 255, 0.7);
        border-radius: 8px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.05);
    }
    
    .feature-item i {
        font-size: 1.3rem;
        color: var(--primary);
        width: 24px;
        text-align: center;
    }
    
    .login-section {
        display: flex;
        justify-content: center;
    }
    
    .login-card {
        background: var(--card-bg);
        border-radius: 12px;
        padding: 40px;
        width: 100%;
        max-width: 450px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        border: 1px solid rgba(0, 0, 0, 0.05);
        position: relative;
        overflow: hidden;
    }
    
    .login-card::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 5px;
        background: linear-gradient(to right, var(--primary), var(--accent));
    }
    
    .login-header {
        text-align: center;
        margin-bottom: 30px;
    }
    
    .center-badge {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        background: rgba(76, 175, 80, 0.1);
        padding: 10px 20px;
        border-radius: 30px;
        margin-bottom: 15px;
        font-weight: 600;
        color: var(--primary);
        border: 1px solid rgba(76, 175, 80, 0.2);
    }
    
    .center-badge i {
        font-size: 1.2rem;
    }
    
    .login-header h2 {
        font-size: 1.8rem;
        margin-bottom: 10px;
        color: var(--industrial-blue);
        font-weight: 600;
    }
    
    .login-header p {
        color: var(--text-light);
        font-size: 1rem;
    }
    
    .form-group {
        margin-bottom: 25px;
        position: relative;
    }
    
    .form-group label {
        display: block;
        margin-bottom: 8px;
        font-weight: 500;
        color: var(--industrial-blue);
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
        color: var(--industrial-gray);
        font-size: 1.1rem;
    }
    
    .form-control {
        width: 100%;
        padding: 14px 15px 14px 45px;
        border: 1px solid #ddd;
        border-radius: 8px;
        font-size: 1rem;
        transition: all 0.3s ease;
        background-color: #f9f9f9;
        color: var(--text-dark);
    }
    
    .form-control:focus {
        outline: none;
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(46, 125, 50, 0.1);
        background-color: white;
    }
    
    .password-toggle {
        position: absolute;
        right: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: var(--industrial-light);
        cursor: pointer;
        transition: color 0.3s ease;
    }
    
    .password-toggle:hover {
        color: var(--primary);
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
    
    .register-link {
        text-align: center;
        margin-top: 25px;
        padding-top: 20px;
        border-top: 1px solid #eee;
    }
    
    .register-link a {
        color: var(--primary);
        text-decoration: none;
        font-weight: 600;
        transition: color 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }
    
    .register-link a:hover {
        color: var(--primary-dark);
        text-decoration: underline;
    }
    
    .industrial-elements {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 15px;
        margin-top: 30px;
        padding-top: 25px;
        border-top: 1px solid #eee;
    }
    
    .industrial-element {
        text-align: center;
        padding: 15px 10px;
        background: #f5f5f5;
        border-radius: 8px;
        transition: transform 0.3s ease;
    }
    
    .industrial-element:hover {
        transform: translateY(-5px);
    }
    
    .industrial-element i {
        font-size: 1.5rem;
        color: var(--primary);
        margin-bottom: 8px;
    }
    
    .industrial-element p {
        font-size: 0.8rem;
        color: var(--industrial-gray);
        font-weight: 500;
    }
    
    @media (max-width: 992px) {
        .login-layout {
            grid-template-columns: 1fr;
            gap: 30px;
        }
        
        .brand-section {
            text-align: center;
            padding: 20px;
        }
        
        .logo {
            justify-content: center;
        }
    }
    
    @media (max-width: 576px) {
        .login-card {
            padding: 30px 20px;
        }
        
        .industrial-elements {
            grid-template-columns: repeat(2, 1fr);
        }
        
        .logo-text h1 {
            font-size: 2.2rem;
        }
        
        .tagline {
            font-size: 1.1rem;
        }
    }
</style>
</head>
<body>
    <div class="container">
        <div class="login-layout">
            <div class="brand-section">
                <div class="logo">
                    <i class="fas fa-recycle"></i>
                    <div class="logo-text">
                        <h1>Eco<span>Cycle</span></h1>
                        <div class="tagline">Transforming Plastic Waste into Resources</div>
                    </div>
                </div>
                
                <div class="features">
                    <h3>Center Management Features</h3>
                    <div class="feature-list">
                        <div class="feature-item">
                            <i class="fas fa-truck-loading"></i>
                            <span>Manage waste collection schedules</span>
                        </div>
                        <div class="feature-item">
                            <i class="fas fa-chart-bar"></i>
                            <span>Real-time recycling analytics</span>
                        </div>
                        <div class="feature-item">
                            <i class="fas fa-weight-hanging"></i>
                            <span>Track material processing volumes</span>
                        </div>
                        <div class="feature-item">
                            <i class="fas fa-file-invoice-dollar"></i>
                            <span>Generate compliance reports</span>
                        </div>
                        <div class="feature-item">
                            <i class="fas fa-conveyor-belt"></i>
                            <span>Monitor sorting operations</span>
                        </div>
                        <div class="feature-item">
                            <i class="fas fa-industry"></i>
                            <span>Industrial workflow management</span>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="login-section">
                <div class="login-card">
                    <div class="login-header">
                        <div class="center-badge">
                            <i class="fas fa-industry"></i>
                            <span>Recycling Center Portal</span>
                        </div>
                        <h2>Center Login</h2>
                        <p>Access your recycling management dashboard</p>
                    </div>
                    
                    <form action="recyclecenterlog" method="post">
                        <div class="form-group">
                            <label for="centername">Center Name</label>
                            <div class="input-with-icon">
                                <i class="fas fa-industry"></i>
                                <input type="text" class="form-control" id="centername" name="centername" placeholder="Enter your center name" required>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="usermail">Email Address</label>
                            <div class="input-with-icon">
                                <i class="fas fa-envelope"></i>
                                <input type="email" class="form-control" id="usermail" name="usermail" placeholder="Enter your email address" required>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="password">Password</label>
                            <div class="input-with-icon">
                                <i class="fas fa-lock"></i>
                                <input type="password" class="form-control" id="password" name="userpassword" placeholder="Enter your password" required>
                                <span class="password-toggle" id="togglePassword">
                                    <i class="fas fa-eye"></i>
                                </span>
                            </div>
                        </div>
                        
                        <button type="submit" class="login-btn">
                            <i class="fas fa-sign-in-alt"></i>
                            Login to Center Portal
                        </button>
                    </form>
                    
                    <div class="register-link">
                        <a href="recyclecenterreg.jsp">
                            <i class="fas fa-building"></i>
                            Register New Recycling Center
                        </a>
                    </div>
                    
                    <div class="industrial-elements">
                        <div class="industrial-element">
                            <i class="fas fa-recycle"></i>
                            <p>Material Tracking</p>
                        </div>
                        <div class="industrial-element">
                            <i class="fas fa-conveyor-belt"></i>
                            <p>Processing</p>
                        </div>
                        <div class="industrial-element">
                            <i class="fas fa-tachometer-alt"></i>
                            <p>Efficiency Metrics</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Password toggle functionality
        document.getElementById('togglePassword').addEventListener('click', function() {
            const passwordInput = document.getElementById('password');
            const icon = this.querySelector('i');
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            } else {
                passwordInput.type = 'password';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }
        });

        // Auto-focus on first input
        document.querySelector('input[name="centername"]').focus();
    </script>
</body>
</html>