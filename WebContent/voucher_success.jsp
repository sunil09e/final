<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Voucher Purchased | Eco-Redeem</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
        position: relative;
        overflow-x: hidden;
    }

    /* Animated Background */
    body::before {
        content: '';
        position: absolute;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 50%);
        animation: rotate 20s linear infinite;
        top: -50%;
        left: -50%;
        z-index: 1;
    }

    @keyframes rotate {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }

    /* Floating Elements */
    .floating-element {
        position: absolute;
        width: 100px;
        height: 100px;
        background: rgba(255,255,255,0.1);
        border-radius: 50%;
        pointer-events: none;
        z-index: 1;
    }

    .floating-1 {
        top: 10%;
        right: 10%;
        animation: float 6s ease-in-out infinite;
    }

    .floating-2 {
        bottom: 10%;
        left: 10%;
        width: 150px;
        height: 150px;
        animation: float 8s ease-in-out infinite reverse;
    }

    .floating-3 {
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        width: 200px;
        height: 200px;
        animation: pulse 4s ease-in-out infinite;
    }

    @keyframes float {
        0% { transform: translateY(0px) rotate(0deg); }
        50% { transform: translateY(-20px) rotate(180deg); }
        100% { transform: translateY(0px) rotate(360deg); }
    }

    @keyframes pulse {
        0% { transform: translate(-50%, -50%) scale(1); opacity: 0.1; }
        50% { transform: translate(-50%, -50%) scale(1.2); opacity: 0.2; }
        100% { transform: translate(-50%, -50%) scale(1); opacity: 0.1; }
    }

    /* Main Container - 80% width */
    .container {
        max-width: 800px;
        width: 80%;
        background: rgba(255, 255, 255, 0.95);
        border-radius: 30px;
        box-shadow: 0 25px 50px rgba(0,0,0,0.3);
        overflow: hidden;
        position: relative;
        z-index: 2;
        backdrop-filter: blur(10px);
        animation: slideInUp 0.8s ease;
    }

    @keyframes slideInUp {
        from {
            opacity: 0;
            transform: translateY(50px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* Back Button Container */
    .back-button-container {
        padding: 20px 30px 0 30px;
        background: white;
        position: relative;
        z-index: 3;
    }

    .back-btn {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        background: linear-gradient(135deg, #667eea, #764ba2);
        color: white;
        border: none;
        padding: 10px 22px;
        border-radius: 50px;
        font-size: 0.95rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        text-decoration: none;
        box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
    }

    .back-btn:hover {
        transform: translateX(-5px);
        box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
    }

    .back-btn i {
        transition: transform 0.2s;
    }

    .back-btn:hover i {
        transform: translateX(-3px);
    }

    /* Success Header */
    .success-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 40px 30px;
        text-align: center;
        color: white;
        position: relative;
        overflow: hidden;
    }

    .success-header::after {
        content: '';
        position: absolute;
        top: -50%;
        right: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(255,255,255,0.2) 0%, transparent 60%);
        animation: shine 3s infinite;
    }

    @keyframes shine {
        0% { transform: translate(0, 0) rotate(0deg); }
        100% { transform: translate(-10%, -10%) rotate(10deg); }
    }

    .success-icon {
        width: 90px;
        height: 90px;
        background: rgba(255,255,255,0.2);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 20px;
        animation: bounceIn 1s ease;
        position: relative;
    }

    .success-icon::before {
        content: '';
        position: absolute;
        width: 120%;
        height: 120%;
        border: 2px solid rgba(255,255,255,0.3);
        border-radius: 50%;
        animation: ripple 2s infinite;
    }

    @keyframes ripple {
        0% { transform: scale(1); opacity: 1; }
        100% { transform: scale(1.5); opacity: 0; }
    }

    @keyframes bounceIn {
        0% { transform: scale(0); opacity: 0; }
        50% { transform: scale(1.1); }
        100% { transform: scale(1); opacity: 1; }
    }

    .success-icon i {
        font-size: 45px;
        color: white;
        animation: checkmark 0.8s ease;
    }

    @keyframes checkmark {
        0% { transform: scale(0); }
        50% { transform: scale(1.2); }
        100% { transform: scale(1); }
    }

    .success-header h2 {
        font-size: 2.2em;
        font-weight: 700;
        margin-bottom: 8px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        animation: fadeInUp 0.8s ease 0.3s both;
    }

    .success-header p {
        font-size: 1em;
        opacity: 0.9;
        animation: fadeInUp 0.8s ease 0.5s both;
    }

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

    /* Content Area */
    .content {
        padding: 35px 40px;
    }

    <% if (request.getAttribute("message") != null) { %>
        /* Error Message Styling */
        .error-message {
            background: linear-gradient(135deg, #ff6b6b, #ff8e8e);
            border-radius: 20px;
            padding: 30px;
            text-align: center;
            color: white;
            margin-bottom: 30px;
            animation: shake 0.5s ease;
            box-shadow: 0 10px 30px rgba(255,107,107,0.3);
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            10%, 30%, 50%, 70%, 90% { transform: translateX(-5px); }
            20%, 40%, 60%, 80% { transform: translateX(5px); }
        }

        .error-message i {
            font-size: 55px;
            margin-bottom: 15px;
            animation: bounce 1s ease;
        }

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% { transform: translateY(0); }
            40% { transform: translateY(-20px); }
            60% { transform: translateY(-10px); }
        }

        .error-message h3 {
            font-size: 1.6em;
            font-weight: 600;
            margin-bottom: 8px;
        }
    <% } else { %>
        /* Success Details */
        .success-details {
            text-align: center;
            margin-bottom: 25px;
        }

        .voucher-card {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 25px;
            position: relative;
            overflow: hidden;
            animation: fadeInScale 0.8s ease;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
        }

        @keyframes fadeInScale {
            from {
                opacity: 0;
                transform: scale(0.95);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        .voucher-card::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(102,126,234,0.1) 0%, transparent 70%);
            animation: rotate 20s linear infinite;
        }

        .voucher-icon {
            width: 75px;
            height: 75px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 18px;
            position: relative;
            animation: pulse 2s infinite;
        }

        .voucher-icon i {
            font-size: 38px;
            color: white;
        }

        .voucher-title {
            font-size: 1.8em;
            font-weight: 700;
            color: #333;
            margin-bottom: 18px;
            position: relative;
            word-wrap: break-word;
        }

        .voucher-detail-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 18px;
            margin-top: 25px;
        }

        .detail-item {
            background: white;
            border-radius: 15px;
            padding: 18px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            animation: fadeInUp 0.8s ease;
            animation-fill-mode: both;
        }

        .detail-item:nth-child(1) { animation-delay: 0.2s; }
        .detail-item:nth-child(2) { animation-delay: 0.4s; }

        .detail-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(102,126,234,0.2);
        }

        .detail-label {
            font-size: 0.85em;
            color: #666;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .detail-value {
            font-size: 1.8em;
            font-weight: 700;
            color: #667eea;
        }

        .detail-value small {
            font-size: 0.5em;
            font-weight: 400;
            color: #999;
        }

        .remaining-points {
            background: linear-gradient(135deg, #4CAF50, #45a049);
            border-radius: 15px;
            padding: 18px;
            color: white;
            text-align: center;
            margin-top: 18px;
            animation: slideInRight 0.8s ease 0.6s both;
            position: relative;
            overflow: hidden;
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .remaining-points::after {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.2) 0%, transparent 70%);
            animation: rotate 20s linear infinite;
        }

        .remaining-points i {
            font-size: 35px;
            margin-bottom: 8px;
            animation: bounce 2s infinite;
        }

        .remaining-points .points-value {
            font-size: 2.2em;
            font-weight: 700;
            line-height: 1;
        }

        .remaining-points .points-label {
            font-size: 0.9em;
            opacity: 0.9;
        }
    <% } %>

    /* Action Buttons */
    .action-buttons {
        display: flex;
        gap: 15px;
        justify-content: center;
        margin-top: 25px;
        flex-wrap: wrap;
        animation: fadeInUp 0.8s ease 0.8s both;
    }

    .btn {
        padding: 12px 28px;
        border: none;
        border-radius: 50px;
        font-size: 1em;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 10px;
        text-decoration: none;
        position: relative;
        overflow: hidden;
    }

    .btn::before {
        content: '';
        position: absolute;
        top: 50%;
        left: 50%;
        width: 0;
        height: 0;
        border-radius: 50%;
        background: rgba(255,255,255,0.3);
        transform: translate(-50%, -50%);
        transition: width 0.6s, height 0.6s;
    }

    .btn:hover::before {
        width: 300px;
        height: 300px;
    }

    .btn-primary {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        box-shadow: 0 10px 20px rgba(102,126,234,0.3);
    }

    .btn-primary:hover {
        transform: translateY(-2px);
        box-shadow: 0 15px 30px rgba(102,126,234,0.4);
    }

    .btn-secondary {
        background: white;
        color: #667eea;
        border: 2px solid #667eea;
    }

    .btn-secondary:hover {
        background: #f8f9fa;
        transform: translateY(-2px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.1);
    }

    .btn i {
        font-size: 1.1em;
        transition: transform 0.3s ease;
    }

    .btn:hover i {
        transform: translateX(5px);
    }

    /* Confetti Animation */
    .confetti {
        position: fixed;
        width: 10px;
        height: 10px;
        background: #ffd700;
        opacity: 0;
        animation: confetti 5s ease-in-out infinite;
        pointer-events: none;
        z-index: 999;
    }

    @keyframes confetti {
        0% { transform: translateY(0) rotate(0deg); opacity: 1; }
        100% { transform: translateY(100vh) rotate(720deg); opacity: 0; }
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .container {
            width: 95%;
        }
        
        .content {
            padding: 25px 20px;
        }

        .success-header h2 {
            font-size: 1.8em;
        }
        
        .success-header {
            padding: 30px 20px;
        }

        .voucher-detail-grid {
            grid-template-columns: 1fr;
            gap: 12px;
        }
        
        .voucher-title {
            font-size: 1.4em;
        }
        
        .detail-value {
            font-size: 1.5em;
        }
        
        .remaining-points .points-value {
            font-size: 1.8em;
        }

        .action-buttons {
            flex-direction: column;
        }

        .btn {
            width: 100%;
            justify-content: center;
        }
        
        .back-button-container {
            padding: 15px 20px 0 20px;
        }
    }

    /* Tablet Styles */
    @media (min-width: 769px) and (max-width: 1024px) {
        .container {
            width: 85%;
        }
    }

    /* Print Styles */
    @media print {
        body {
            background: white;
        }
        
        .container {
            box-shadow: none;
            width: 100%;
        }
        
        .action-buttons,
        .back-button-container,
        .floating-element,
        .confetti {
            display: none;
        }
    }
</style>
</head>
<body>
    <!-- Floating Background Elements -->
    <div class="floating-element floating-1"></div>
    <div class="floating-element floating-2"></div>
    <div class="floating-element floating-3"></div>

    <!-- Confetti Elements (only for success) -->
    <% if (request.getAttribute("message") == null) { %>
        <div class="confetti" style="left: 10%; animation-delay: 0s;"></div>
        <div class="confetti" style="left: 20%; background: #667eea; animation-delay: 0.5s;"></div>
        <div class="confetti" style="left: 30%; background: #ff6b6b; animation-delay: 1s;"></div>
        <div class="confetti" style="left: 40%; background: #4CAF50; animation-delay: 1.5s;"></div>
        <div class="confetti" style="left: 50%; animation-delay: 2s;"></div>
        <div class="confetti" style="left: 60%; background: #764ba2; animation-delay: 2.5s;"></div>
        <div class="confetti" style="left: 70%; background: #ffa502; animation-delay: 3s;"></div>
        <div class="confetti" style="left: 80%; animation-delay: 3.5s;"></div>
        <div class="confetti" style="left: 90%; background: #667eea; animation-delay: 4s;"></div>
    <% } %>

    <div class="container">
        <!-- Back Button -->
        <div class="back-button-container">
            <button onclick="window.location.href='Exchangmoneyandvoucher.jsp'" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Points Page
            </button>
        </div>

        <!-- Header -->
        <div class="success-header">
            <div class="success-icon">
                <% if (request.getAttribute("message") != null) { %>
                    <i class="fas fa-exclamation-triangle"></i>
                <% } else { %>
                    <i class="fas fa-check"></i>
                <% } %>
            </div>
            <h2>
                <% if (request.getAttribute("message") != null) { %>
                    Transaction Failed
                <% } else { %>
                    Purchase Successful!
                <% } %>
            </h2>
            <p>
                <% if (request.getAttribute("message") != null) { %>
                    Please check the error message below
                <% } else { %>
                    Your voucher has been generated successfully
                <% } %>
            </p>
        </div>

        <!-- Content -->
        <div class="content">
            <% if (request.getAttribute("message") != null) { %>
                <!-- Error Message -->
                <div class="error-message">
                    <i class="fas fa-exclamation-circle"></i>
                    <h3><%= request.getAttribute("message") %></h3>
                    <p style="opacity: 0.9; margin-top: 8px;">Please try again or contact support if the issue persists.</p>
                </div>
            <% } else { %>
                <!-- Success Details -->
                <div class="success-details">
                    <div class="voucher-card">
                        <div class="voucher-icon">
                            <i class="fas fa-ticket-alt"></i>
                        </div>
                        <div class="voucher-title">
                            <%= request.getAttribute("voucher") %>
                        </div>
                        
                        <div class="voucher-detail-grid">
                            <div class="detail-item">
                                <div class="detail-label">
                                    <i class="fas fa-coins"></i> Cost
                                </div>
                                <div class="detail-value">
                                    <%= request.getAttribute("cost") %> <small>pts</small>
                                </div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">
                                    <i class="fas fa-clock"></i> Valid Until
                                </div>
                                <div class="detail-value">
                                    30 <small>days</small>
                                </div>
                            </div>
                        </div>

                        <div class="remaining-points">
                            <i class="fas fa-star"></i>
                            <div class="points-value"><%= request.getAttribute("remaining") %></div>
                            <div class="points-label">Remaining Points</div>
                        </div>
                    </div>
                </div>
            <% } %>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <a href="view_purchased_vouchers.jsp" class="btn btn-secondary">
                    View My Vouchers <i class="fas fa-arrow-right"></i>
                </a>
            </div>

            <!-- Additional Info -->
            <div style="text-align: center; margin-top: 20px; color: #999; font-size: 0.85em;">
                <i class="fas fa-shield-alt"></i> 
                <% if (request.getAttribute("message") != null) { %>
                    Need help? Contact our support team
                <% } else { %>
                    Your voucher has been saved and is ready to use
                <% } %>
            </div>
        </div>
    </div>

    <script>
        // Add success animation
        document.addEventListener('DOMContentLoaded', function() {
            // Add click animation to buttons
            document.querySelectorAll('.btn, .back-btn').forEach(btn => {
                btn.addEventListener('click', function(e) {
                    const ripple = document.createElement('span');
                    ripple.style.position = 'absolute';
                    ripple.style.background = 'rgba(255,255,255,0.5)';
                    ripple.style.borderRadius = '50%';
                    ripple.style.width = '100px';
                    ripple.style.height = '100px';
                    ripple.style.transform = 'translate(-50%, -50%) scale(0)';
                    ripple.style.animation = 'ripple 0.6s ease-out';
                    ripple.style.pointerEvents = 'none';
                    
                    const rect = this.getBoundingClientRect();
                    ripple.style.left = (e.clientX - rect.left) + 'px';
                    ripple.style.top = (e.clientY - rect.top) + 'px';
                    
                    this.style.position = 'relative';
                    this.style.overflow = 'hidden';
                    this.appendChild(ripple);
                    
                    setTimeout(() => ripple.remove(), 600);
                });
            });

            // Confetti effect for success
            <% if (request.getAttribute("message") == null) { %>
                const confettiElements = document.querySelectorAll('.confetti');
                confettiElements.forEach(el => {
                    el.style.animation = 'confetti 5s ease-in-out infinite';
                });
            <% } %>
        });
    </script>
</body>
</html>