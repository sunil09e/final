<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Raise Query | Support Center</title>
    <!-- Google Fonts for modern typography -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Font Awesome 6 for professional icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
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
            align-items: center;
            justify-content: center;
            padding: 20px;
            position: relative;
        }

        /* Animated background effect */
        body::before {
            content: '';
            position: absolute;
            width: 100%;
            height: 100%;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 2000 2000"><path fill="rgba(255,255,255,0.05)" d="M0,0 L2000,0 L2000,2000 L0,2000 Z M500,500 L1500,500 L1500,1500 L500,1500 Z"/></svg>');
            opacity: 0.1;
            pointer-events: none;
        }

        /* Main container with glass morphism effect */
        .container {
            max-width: 550px;
            width: 100%;
            background: rgba(255, 255, 255, 0.98);
            border-radius: 28px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.35), 0 0 0 1px rgba(255, 255, 255, 0.2);
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            backdrop-filter: blur(0px);
            animation: slideUp 0.5s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .container:hover {
            transform: translateY(-5px);
            box-shadow: 0 30px 60px -15px rgba(0, 0, 0, 0.4);
        }

        /* Header section with gradient */
        .form-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 30px 32px 25px 32px;
            position: relative;
            overflow: hidden;
        }

        .form-header::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -20%;
            width: 200px;
            height: 200px;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0) 70%);
            border-radius: 50%;
        }

        .form-header h2 {
            color: white;
            font-weight: 700;
            font-size: 32px;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 12px;
            letter-spacing: -0.5px;
        }

        .form-header h2 i {
            font-size: 32px;
            filter: drop-shadow(0 2px 4px rgba(0,0,0,0.2));
        }

        .form-header p {
            color: rgba(255, 255, 255, 0.9);
            font-size: 14px;
            margin-top: 10px;
            font-weight: 400;
            line-height: 1.5;
        }

        /* Back button styling */
        .back-wrapper {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 20px;
        }

        .btn-back {
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(8px);
            border: 1px solid rgba(255, 255, 255, 0.4);
            color: white;
            font-weight: 500;
            padding: 8px 20px;
            border-radius: 50px;
            font-size: 14px;
            font-family: 'Poppins', sans-serif;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .btn-back i {
            font-size: 14px;
            transition: transform 0.2s;
        }

        .btn-back:hover {
            background: rgba(255, 255, 255, 0.3);
            border-color: rgba(255, 255, 255, 0.7);
            transform: translateX(-3px);
        }

        .btn-back:hover i {
            transform: translateX(-3px);
        }

        /* Form body styling */
        .form-body {
            padding: 32px;
            background: white;
        }

        /* Input groups */
        .input-group {
            margin-bottom: 24px;
            position: relative;
        }

        .input-group label {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 600;
            font-size: 14px;
            color: #2d3748;
            margin-bottom: 10px;
            letter-spacing: -0.2px;
        }

        .input-group label i {
            color: #667eea;
            font-size: 16px;
            width: 20px;
        }

        .input-group input,
        .input-group textarea {
            width: 100%;
            padding: 12px 16px;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            border: 2px solid #e2e8f0;
            border-radius: 16px;
            background-color: #fafbfc;
            transition: all 0.3s ease;
            outline: none;
            color: #1a202c;
            font-weight: 500;
        }

        .input-group input:focus,
        .input-group textarea:focus {
            border-color: #667eea;
            background-color: #ffffff;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .input-group input::placeholder,
        .input-group textarea::placeholder {
            color: #a0aec0;
            font-weight: 400;
            font-size: 13px;
        }

        .input-group textarea {
            resize: vertical;
            min-height: 100px;
        }

        /* Submit button */
        .submit-btn {
            width: 100%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 14px 24px;
            border-radius: 50px;
            font-weight: 700;
            font-size: 16px;
            font-family: 'Poppins', sans-serif;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 8px;
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
            position: relative;
            overflow: hidden;
        }

        .submit-btn::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.3);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .submit-btn:hover::before {
            width: 300px;
            height: 300px;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(102, 126, 234, 0.4);
        }

        .submit-btn:active {
            transform: translateY(1px);
        }

        .submit-btn i {
            font-size: 18px;
            transition: transform 0.2s;
        }

        .submit-btn:hover i {
            transform: translateX(4px);
        }

        /* Footer note */
        .form-footer {
            margin-top: 24px;
            text-align: center;
            font-size: 12px;
            color: #718096;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding-top: 16px;
            border-top: 1px solid #edf2f7;
        }

        .form-footer i {
            font-size: 12px;
            color: #667eea;
        }

        /* Notification message styling */
        .server-message {
            margin-bottom: 20px;
            padding: 12px 16px;
            border-radius: 16px;
            font-size: 13px;
            font-weight: 500;
            display: none;
            align-items: center;
            gap: 12px;
            animation: fadeIn 0.3s ease;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .server-message.show {
            display: flex;
        }

        .server-message.success {
            background: #f0fdf4;
            border-left: 4px solid #48bb78;
            color: #22543d;
        }

        .server-message.error {
            background: #fff5f5;
            border-left: 4px solid #f56565;
            color: #742a2a;
        }

        /* Responsive design */
        @media (max-width: 600px) {
            .container {
                border-radius: 24px;
            }
            
            .form-header {
                padding: 24px;
            }
            
            .form-header h2 {
                font-size: 26px;
            }
            
            .form-header h2 i {
                font-size: 26px;
            }
            
            .form-body {
                padding: 24px;
            }
            
            .btn-back {
                padding: 6px 16px;
                font-size: 12px;
            }
            
            .input-group input,
            .input-group textarea {
                padding: 10px 14px;
            }
        }

        /* Loading state for button */
        .submit-btn.loading {
            opacity: 0.8;
            cursor: wait;
        }

        .submit-btn.loading i {
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            from {
                transform: rotate(0deg);
            }
            to {
                transform: rotate(360deg);
            }
        }
    </style>
</head>
<body>

<div class="container">
    <!-- Header with Back Button -->
    <div class="form-header">
        <div class="back-wrapper">
            <button type="button" class="btn-back" id="backButton">
                <i class="fas fa-arrow-left"></i> Back
            </button>
        </div>
        <h2>
            <i class="fas fa-headset"></i>
            Raise Query
        </h2>
        <p>Have a question or need assistance? We're here to help you 24/7</p>
    </div>

    <!-- Form Body -->
    <div class="form-body">
        <!-- Dynamic notification area for user feedback (doesn't affect backend) -->
        <div id="notificationMessage" class="server-message"></div>

        <!-- 
            ======================================================
            CRITICAL: Backend logic COMPLETELY UNCHANGED
            - Form action: "recyclequery" (exactly as original)
            - Method: "post" (exactly as original)
            - Field names: "name", "email", "message" (exactly as original)
            - All required attributes preserved
            ======================================================
        -->
        <form action="recyclequery" method="post" id="queryForm">
            <div class="input-group">
                <label for="name">
                    <i class="fas fa-user"></i> Full Name
                </label>
                <input type="text" id="name" name="name" placeholder="Enter your full name" required>
            </div>

            <div class="input-group">
                <label for="email">
                    <i class="fas fa-envelope"></i> Email Address
                </label>
                <input type="email" id="email" name="email" placeholder="your@email.com" required>
            </div>

            <div class="input-group">
                <label for="message">
                    <i class="fas fa-comment-dots"></i> Your Message
                </label>
                <textarea id="message" name="message" rows="5" placeholder="Please describe your query in detail. We'll get back to you shortly..." required></textarea>
            </div>

            <button type="submit" class="submit-btn" id="submitBtn">
                <i class="fas fa-paper-plane"></i> Submit Query
            </button>
        </form>

        <div class="form-footer">
            <i class="fas fa-shield-alt"></i>
            <span>Your information is secure and confidential</span>
            <i class="fas fa-clock"></i>
            <span>Response within 24 hours</span>
        </div>
    </div>
</div>

<script>
    (function() {
        // ============================================
        // BACK BUTTON FUNCTIONALITY (No backend impact)
        // ============================================
        const backButton = document.getElementById('backButton');
        if (backButton) {
            backButton.addEventListener('click', function(e) {
                e.preventDefault();
                // Try to go back in browser history
                if (window.history.length > 1) {
                    window.history.back();
                } else {
                    // Fallback: go to homepage or referrer
                    if (document.referrer && document.referrer !== '') {
                        window.location.href = document.referrer;
                    } else {
                        window.location.href = window.location.origin + '/';
                    }
                }
            });
        }

        // ============================================
        // FORM HANDLING (Enhanced UX, Backend untouched)
        // ============================================
        const form = document.getElementById('queryForm');
        const submitBtn = document.getElementById('submitBtn');
        const originalBtnHTML = submitBtn.innerHTML;
        const notifDiv = document.getElementById('notificationMessage');

        // Helper function to show messages (client-side only)
        function showMessage(message, isError = false) {
            if (!notifDiv) return;
            notifDiv.innerHTML = `
                <i class="fas ${isError ? 'fa-exclamation-circle' : 'fa-check-circle'}"></i>
                <span>${message}</span>
            `;
            notifDiv.className = `server-message show ${isError ? 'error' : 'success'}`;
            
            // Auto-hide after 5 seconds
            setTimeout(() => {
                if (notifDiv) {
                    notifDiv.classList.remove('show');
                }
            }, 5000);
        }

        // Client-side validation before submission
        form.addEventListener('submit', function(e) {
            const nameField = document.getElementById('name');
            const emailField = document.getElementById('email');
            const messageField = document.getElementById('message');
            
            let isValid = true;
            let errorMsg = '';
            
            // Trim values for validation
            const nameValue = nameField.value.trim();
            const emailValue = emailField.value.trim();
            const messageValue = messageField.value.trim();
            
            if (!nameValue) {
                errorMsg = 'Please enter your full name.';
                nameField.focus();
                isValid = false;
            } else if (!emailValue) {
                errorMsg = 'Please enter your email address.';
                emailField.focus();
                isValid = false;
            } else if (!isValidEmail(emailValue)) {
                errorMsg = 'Please enter a valid email address (e.g., name@example.com).';
                emailField.focus();
                isValid = false;
            } else if (!messageValue) {
                errorMsg = 'Please enter your message or query.';
                messageField.focus();
                isValid = false;
            }
            
            if (!isValid) {
                e.preventDefault();
                showMessage(errorMsg, true);
                return false;
            }
            
            // Show loading state on button (UX enhancement)
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-pulse"></i> Submitting...';
            submitBtn.classList.add('loading');
            submitBtn.disabled = true;
            
            // Fallback: reset button if submission gets stuck (network issues)
            setTimeout(() => {
                if (submitBtn.disabled === true) {
                    submitBtn.innerHTML = originalBtnHTML;
                    submitBtn.classList.remove('loading');
                    submitBtn.disabled = false;
                    showMessage('Connection issue detected. Please try again.', true);
                }
            }, 10000);
            
            // Let form submit naturally to "recyclequery" servlet
            return true;
        });
        
        // Email validation helper
        function isValidEmail(email) {
            const emailRegex = /^[^\s@]+@([^\s@]+\.)+[^\s@]+$/;
            return emailRegex.test(email);
        }
        
        // Clear any notification when user starts typing
        const inputs = document.querySelectorAll('#queryForm input, #queryForm textarea');
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                if (notifDiv && notifDiv.classList.contains('show')) {
                    notifDiv.classList.remove('show');
                }
            });
        });
        
        // ============================================
        // OPTIONAL: Detect if servlet returns with parameters
        // This does NOT modify backend - just enhances UX
        // by checking URL for success/error indicators
        // ============================================
        const urlParams = new URLSearchParams(window.location.search);
        const errorParam = urlParams.get('error');
        const successParam = urlParams.get('success');
        const msgParam = urlParams.get('message');
        
        if (errorParam) {
            let errorMessage = 'Unable to submit your query. Please try again.';
            if (errorParam === 'invalid') errorMessage = 'Invalid information provided. Please check your details.';
            if (errorParam === 'server') errorMessage = 'Server error. Our team has been notified.';
            if (msgParam) errorMessage = decodeURIComponent(msgParam);
            showMessage(errorMessage, true);
            
            // Reset button state if needed
            if (submitBtn) {
                submitBtn.innerHTML = originalBtnHTML;
                submitBtn.classList.remove('loading');
                submitBtn.disabled = false;
            }
        } else if (successParam === 'true') {
            showMessage('✓ Query submitted successfully! Our support team will contact you soon.', false);
            
            // Optional: Clear form fields after successful submission (better UX)
            // But this is optional and doesn't affect backend
            if (form) {
                setTimeout(() => {
                    // Only clear if user wants - but preserve for demo
                    // We'll leave it to user experience
                }, 100);
            }
            
            // Reset button
            if (submitBtn) {
                submitBtn.innerHTML = originalBtnHTML;
                submitBtn.classList.remove('loading');
                submitBtn.disabled = false;
            }
        }
        
        // Handle cases where form might have been submitted and page reloaded
        // Reset button state on page load
        if (submitBtn) {
            submitBtn.innerHTML = originalBtnHTML;
            submitBtn.classList.remove('loading');
            submitBtn.disabled = false;
        }
    })();
</script>

</body>
</html>