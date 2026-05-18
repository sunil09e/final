<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Eco-Redeem | Premium Vouchers</title>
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

    /* Animated Background Elements */
    body::before {
        content: '';
        position: absolute;
        top: -50%;
        left: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 50%);
        animation: rotate 20s linear infinite;
        z-index: 1;
    }

    @keyframes rotate {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }

    .container {
        max-width: 800px;
        width: 100%;
        background: rgba(255, 255, 255, 0.95);
        border-radius: 30px;
        box-shadow: 0 25px 50px rgba(0,0,0,0.3);
        overflow: hidden;
        position: relative;
        z-index: 2;
        backdrop-filter: blur(10px);
        animation: slideUp 0.8s ease;
    }

    @keyframes slideUp {
        from {
            opacity: 0;
            transform: translateY(50px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* Header Section */
    .header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 40px 30px;
        text-align: center;
        color: white;
        position: relative;
        overflow: hidden;
    }

    .header::before {
        content: '';
        position: absolute;
        top: -50%;
        right: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(255,255,255,0.2) 0%, transparent 50%);
        animation: shine 3s infinite;
    }

    @keyframes shine {
        0% { transform: translate(0, 0) rotate(0deg); }
        100% { transform: translate(-10%, -10%) rotate(10deg); }
    }

    .header h2 {
        font-size: 2.5em;
        font-weight: 700;
        margin-bottom: 10px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        position: relative;
    }

    .header h2 i {
        margin-right: 10px;
        color: #ffd700;
    }

    .header p {
        font-size: 1.1em;
        opacity: 0.9;
        position: relative;
    }

    /* Points Display Card */
    .points-card {
        background: white;
        border-radius: 20px;
        padding: 25px;
        margin: -30px 30px 30px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.2);
        display: flex;
        justify-content: space-between;
        align-items: center;
        position: relative;
        z-index: 3;
        animation: pulse 2s infinite;
    }

    @keyframes pulse {
        0% { box-shadow: 0 15px 35px rgba(102,126,234,0.2); }
        50% { box-shadow: 0 20px 45px rgba(102,126,234,0.4); }
        100% { box-shadow: 0 15px 35px rgba(102,126,234,0.2); }
    }

    .points-info {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .points-icon {
        width: 60px;
        height: 60px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .points-icon i {
        font-size: 30px;
        color: white;
    }

    .points-text h3 {
        font-size: 1.1em;
        color: #666;
        font-weight: 500;
        margin-bottom: 5px;
    }

    .points-text p {
        font-size: 1.8em;
        font-weight: 700;
        color: #333;
        line-height: 1;
    }

    .points-text p span {
        font-size: 0.6em;
        font-weight: 400;
        color: #999;
        margin-left: 5px;
    }

    .request-badge {
        background: #e8f5e9;
        color: #4CAF50;
        padding: 8px 20px;
        border-radius: 25px;
        font-weight: 600;
        font-size: 0.95em;
    }

    .request-badge i {
        margin-right: 8px;
    }

    /* Main Content */
    .content {
        padding: 0 30px 40px;
    }

    .section-title {
        text-align: center;
        margin-bottom: 30px;
    }

    .section-title h3 {
        font-size: 1.8em;
        color: #333;
        font-weight: 600;
        margin-bottom: 10px;
    }

    .section-title p {
        color: #666;
        font-size: 1em;
    }

    /* Voucher Grid */
    .voucher-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }

    .voucher-card {
        background: white;
        border-radius: 20px;
        padding: 25px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        transition: all 0.3s ease;
        border: 2px solid transparent;
        cursor: pointer;
        position: relative;
        overflow: hidden;
    }

    .voucher-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 20px 40px rgba(102,126,234,0.3);
        border-color: #667eea;
    }

    .voucher-card.selected {
        border-color: #667eea;
        background: linear-gradient(135deg, rgba(102,126,234,0.05) 0%, rgba(118,75,162,0.05) 100%);
    }

    .voucher-card::before {
        content: '';
        position: absolute;
        top: -50%;
        left: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(102,126,234,0.1) 0%, transparent 70%);
        opacity: 0;
        transition: opacity 0.3s ease;
    }

    .voucher-card:hover::before {
        opacity: 1;
    }

    .voucher-icon {
        width: 70px;
        height: 70px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin-bottom: 20px;
    }

    .voucher-icon i {
        font-size: 30px;
        color: white;
    }

    .voucher-info h4 {
        font-size: 1.3em;
        font-weight: 600;
        color: #333;
        margin-bottom: 8px;
    }

    .voucher-info .vendor {
        color: #666;
        font-size: 0.9em;
        margin-bottom: 15px;
        display: flex;
        align-items: center;
        gap: 5px;
    }

    .voucher-points {
        background: #f8f9fa;
        padding: 10px 15px;
        border-radius: 12px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .points-value {
        font-size: 1.4em;
        font-weight: 700;
        color: #667eea;
    }

    .points-value small {
        font-size: 0.7em;
        font-weight: 400;
        color: #999;
    }

    .radio-indicator {
        width: 24px;
        height: 24px;
        border: 2px solid #ddd;
        border-radius: 50%;
        position: relative;
        transition: all 0.3s ease;
    }

    input[type="radio"]:checked + .voucher-card .radio-indicator {
        border-color: #667eea;
        background: #667eea;
        box-shadow: 0 0 0 3px rgba(102,126,234,0.3);
    }

    input[type="radio"]:checked + .voucher-card .radio-indicator::after {
        content: '';
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        width: 12px;
        height: 12px;
        background: white;
        border-radius: 50%;
    }

    /* Hide actual radio button */
    .voucher-radio {
        display: none;
    }

    /* Form Styling */
    .voucher-form {
        margin-top: 30px;
    }

    .action-buttons {
        display: flex;
        gap: 15px;
        justify-content: center;
        margin-top: 30px;
    }

    .btn {
        padding: 15px 40px;
        border: none;
        border-radius: 50px;
        font-size: 1.1em;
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

    .btn-primary {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        box-shadow: 0 10px 20px rgba(102,126,234,0.3);
    }

    .btn-primary:hover {
        transform: translateY(-2px);
        box-shadow: 0 15px 30px rgba(102,126,234,0.4);
    }

    .btn-primary:active {
        transform: translateY(0);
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
        font-size: 1.2em;
    }

    /* Success Message */
    .success-message {
        text-align: center;
        padding: 20px;
        background: #e8f5e9;
        border-radius: 15px;
        color: #4CAF50;
        margin-bottom: 20px;
        display: none;
    }

    .success-message.show {
        display: block;
        animation: slideIn 0.5s ease;
    }

    @keyframes slideIn {
        from {
            opacity: 0;
            transform: translateY(-20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .points-card {
            flex-direction: column;
            text-align: center;
            gap: 15px;
        }

        .points-info {
            flex-direction: column;
            text-align: center;
        }

        .header h2 {
            font-size: 2em;
        }

        .voucher-grid {
            grid-template-columns: 1fr;
        }

        .action-buttons {
            flex-direction: column;
        }

        .btn {
            width: 100%;
            justify-content: center;
        }
    }

    /* Loading Animation */
    .loading {
        display: inline-block;
        width: 20px;
        height: 20px;
        border: 3px solid rgba(255,255,255,.3);
        border-radius: 50%;
        border-top-color: white;
        animation: spin 1s ease-in-out infinite;
    }

    @keyframes spin {
        to { transform: rotate(360deg); }
    }

    /* Tooltip */
    .tooltip {
        position: relative;
        display: inline-block;
    }

    .tooltip .tooltiptext {
        visibility: hidden;
        width: 120px;
        background-color: #333;
        color: #fff;
        text-align: center;
        border-radius: 6px;
        padding: 5px;
        position: absolute;
        z-index: 1;
        bottom: 125%;
        left: 50%;
        margin-left: -60px;
        opacity: 0;
        transition: opacity 0.3s;
    }

    .tooltip:hover .tooltiptext {
        visibility: visible;
        opacity: 1;
    }
</style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <h2><i class="fas fa-ticket-alt"></i> Premium Vouchers</h2>
            <p>Redeem your eco-points for exciting vouchers</p>
        </div>

        <!-- Points Display Card -->
        <div class="points-card">
            <div class="points-info">
                <div class="points-icon">
                    <i class="fas fa-star"></i>
                </div>
                <div class="points-text">
                    <h3>Your Points Balance</h3>
                    <p><%= request.getAttribute("points") %> <span>points</span></p>
                </div>
            </div>
            <div class="request-badge">
                <i class="fas fa-hashtag"></i> Request ID: <%= request.getAttribute("request_id") %>
            </div>
        </div>

        <!-- Main Content -->
        <div class="content">
            <div class="section-title">
                <h3>Choose Your Voucher</h3>
                <p>Select from our premium partners</p>
            </div>

            <!-- Success Message (hidden by default) -->
            <div id="successMessage" class="success-message">
                <i class="fas fa-check-circle"></i> Voucher selected successfully!
            </div>

            <!-- Voucher Selection Form -->
            <form action="buyvoucher" method="post" class="voucher-form" id="voucherForm">
                <input type="hidden" name="request_id" value="<%= request.getAttribute("request_id") %>">
                <input type="hidden" name="current_points" value="<%= request.getAttribute("points") %>">
                <input type="hidden" name="name" value="<%= request.getAttribute("name") %>">

                <div class="voucher-grid">
                    <!-- Amazon Voucher -->
                    <label class="voucher-radio-label">
                        <input type="radio" name="vouchername" value="Amazon-10" class="voucher-radio" required>
                        <div class="voucher-card">
                            <div class="voucher-icon">
                                <i class="fab fa-amazon"></i>
                            </div>
                            <div class="voucher-info">
                                <h4>Amazon Voucher</h4>
                                <p class="vendor"><i class="fas fa-store"></i> Amazon.in</p>
                                <div class="voucher-points">
                                    <span class="points-value">10 <small>points</small></span>
                                    <div class="radio-indicator"></div>
                                </div>
                            </div>
                        </div>
                    </label>

                    <!-- Flipkart Voucher -->
                    <label class="voucher-radio-label">
                        <input type="radio" name="vouchername" value="Flipkart-5" class="voucher-radio">
                        <div class="voucher-card">
                            <div class="voucher-icon">
                                <i class="fas fa-shopping-cart"></i>
                            </div>
                            <div class="voucher-info">
                                <h4>Flipkart Voucher</h4>
                                <p class="vendor"><i class="fas fa-store"></i> Flipkart</p>
                                <div class="voucher-points">
                                    <span class="points-value">5 <small>points</small></span>
                                    <div class="radio-indicator"></div>
                                </div>
                            </div>
                        </div>
                    </label>

                    <!-- Swiggy Voucher -->
                    <label class="voucher-radio-label">
                        <input type="radio" name="vouchername" value="Swiggy-8" class="voucher-radio">
                        <div class="voucher-card">
                            <div class="voucher-icon">
                                <i class="fas fa-utensils"></i>
                            </div>
                            <div class="voucher-info">
                                <h4>Swiggy Voucher</h4>
                                <p class="vendor"><i class="fas fa-store"></i> Swiggy</p>
                                <div class="voucher-points">
                                    <span class="points-value">8 <small>points</small></span>
                                    <div class="radio-indicator"></div>
                                </div>
                            </div>
                        </div>
                    </label>

                    <!-- Paytm Voucher -->
                    <label class="voucher-radio-label">
                        <input type="radio" name="vouchername" value="Paytm-5" class="voucher-radio">
                        <div class="voucher-card">
                            <div class="voucher-icon">
                                <i class="fas fa-mobile-alt"></i>
                            </div>
                            <div class="voucher-info">
                                <h4>Paytm Voucher</h4>
                                <p class="vendor"><i class="fas fa-store"></i> Paytm</p>
                                <div class="voucher-points">
                                    <span class="points-value">5 <small>points</small></span>
                                    <div class="radio-indicator"></div>
                                </div>
                            </div>
                        </div>
                    </label>
                </div>

                <!-- Action Buttons -->
                <div class="action-buttons">
                    <button type="submit" class="btn btn-primary" id="buyButton">
                        <i class="fas fa-gift"></i> Buy Voucher
                        <span class="loading" style="display: none;"></span>
                    </button>
                    <a href="Exchangmoneyandvoucher.jsp" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Back
                    </a>
                </div>
            </form>

            <!-- Additional Info -->
            <div style="text-align: center; margin-top: 20px; color: #999; font-size: 0.9em;">
                <i class="fas fa-shield-alt"></i> Secure transaction • Instant delivery • 100% genuine vouchers
            </div>
        </div>
    </div>

    <!-- JavaScript for enhanced interactivity -->
    <script>
        // Add animation to selected voucher
        const radioButtons = document.querySelectorAll('.voucher-radio');
        radioButtons.forEach(radio => {
            radio.addEventListener('change', function() {
                // Remove selected class from all cards
                document.querySelectorAll('.voucher-card').forEach(card => {
                    card.classList.remove('selected');
                });
                
                // Add selected class to parent card
                if (this.checked) {
                    this.closest('.voucher-card').classList.add('selected');
                    
                    // Show success message
                    const successMsg = document.getElementById('successMessage');
                    successMsg.classList.add('show');
                    
                    // Hide message after 3 seconds
                    setTimeout(() => {
                        successMsg.classList.remove('show');
                    }, 3000);
                }
            });
        });

        // Add loading animation on form submit
        document.getElementById('voucherForm').addEventListener('submit', function(e) {
            const buyButton = document.getElementById('buyButton');
            const loadingSpinner = buyButton.querySelector('.loading');
            const buttonText = buyButton.innerHTML;
            
            // Check if a voucher is selected
            const selectedVoucher = document.querySelector('.voucher-radio:checked');
            if (!selectedVoucher) {
                e.preventDefault();
                alert('Please select a voucher to continue');
                return;
            }
            
            // Show loading animation
            buyButton.disabled = true;
            buyButton.innerHTML = '<span class="loading"></span> Processing...';
        });

        // Add hover animation for cards
        document.querySelectorAll('.voucher-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-5px)';
            });
            
            card.addEventListener('mouseleave', function() {
                if (!this.classList.contains('selected')) {
                    this.style.transform = 'translateY(0)';
                }
            });
        });

        // Check points balance before submission
        const currentPoints = <%= request.getAttribute("points") %>;
        
        document.querySelectorAll('.voucher-radio').forEach(radio => {
            radio.addEventListener('click', function() {
                const pointsValue = parseInt(this.value.split('-')[1]);
                if (pointsValue > currentPoints) {
                    alert('Insufficient points! You need ' + pointsValue + ' points but you have ' + currentPoints + ' points.');
                    this.checked = false;
                }
            });
        });
    </script>
</body>
</html>