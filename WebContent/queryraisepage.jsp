<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Raise Query | Support Center</title>
    <!-- Google Fonts for modern typography -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet">
    <!-- Font Awesome 6 (free icons) for enhanced visual elements -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #eef2ff 0%, #d9e2fc 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1.5rem;
            margin: 0;
        }

        /* main card container */
        .container {
            max-width: 560px;
            width: 100%;
            background: #ffffff;
            border-radius: 32px;
            box-shadow: 0 25px 45px -12px rgba(0, 0, 0, 0.25), 0 8px 18px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .container:hover {
            transform: translateY(-4px);
            box-shadow: 0 30px 50px -15px rgba(0, 0, 0, 0.3);
        }

        /* header area with gradient accent */
        .form-header {
            background: linear-gradient(105deg, #0f2b4d 0%, #1a4a7a 100%);
            padding: 1.8rem 2rem 1.5rem 2rem;
            position: relative;
        }

        .form-header h2 {
            color: white;
            font-weight: 700;
            font-size: 1.8rem;
            letter-spacing: -0.3px;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .form-header h2 i {
            font-size: 1.7rem;
            filter: drop-shadow(0 2px 4px rgba(0,0,0,0.2));
        }

        .form-header p {
            color: rgba(255, 255, 255, 0.85);
            font-size: 0.9rem;
            margin-top: 8px;
            font-weight: 400;
        }

        /* back button row (floating but inside header area) */
        .back-row {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 1rem;
        }

        .btn-back {
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(4px);
            border: 1px solid rgba(255, 255, 255, 0.35);
            color: white;
            font-weight: 500;
            padding: 8px 18px;
            border-radius: 60px;
            font-size: 0.85rem;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s ease;
            cursor: pointer;
            text-decoration: none;
            font-family: 'Inter', sans-serif;
        }

        .btn-back i {
            font-size: 0.85rem;
        }

        .btn-back:hover {
            background: rgba(255, 255, 255, 0.3);
            border-color: rgba(255, 255, 255, 0.6);
            transform: translateX(-3px);
        }

        /* form styling */
        .form-body {
            padding: 2rem 2rem 2.2rem 2rem;
            background: #ffffff;
        }

        .input-group {
            margin-bottom: 1.6rem;
            position: relative;
        }

        .input-group label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            font-size: 0.9rem;
            color: #1e2a3e;
            margin-bottom: 8px;
        }

        .input-group label i {
            color: #2c6e9e;
            font-size: 0.95rem;
            width: 20px;
        }

        .input-group input,
        .input-group textarea {
            width: 100%;
            padding: 12px 16px;
            font-family: 'Inter', sans-serif;
            font-size: 0.95rem;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            background-color: #fefefe;
            transition: all 0.2s ease;
            outline: none;
            color: #0f172a;
            resize: vertical;
        }

        .input-group input:focus,
        .input-group textarea:focus {
            border-color: #2c6e9e;
            box-shadow: 0 0 0 4px rgba(44, 110, 158, 0.15);
            background-color: #ffffff;
        }

        .input-group input::placeholder,
        .input-group textarea::placeholder {
            color: #94a3b8;
            font-weight: 400;
        }

        /* submit button */
        .submit-btn {
            width: 100%;
            background: linear-gradient(95deg, #1f6392, #134b6e);
            border: none;
            padding: 14px 20px;
            border-radius: 40px;
            font-weight: 700;
            font-size: 1rem;
            font-family: 'Inter', sans-serif;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            cursor: pointer;
            transition: all 0.25s ease;
            margin-top: 0.6rem;
            box-shadow: 0 6px 14px rgba(26, 74, 106, 0.25);
        }

        .submit-btn i {
            font-size: 1.1rem;
            transition: transform 0.2s;
        }

        .submit-btn:hover {
            background: linear-gradient(95deg, #0f547c, #0e3f5c);
            transform: translateY(-2px);
            box-shadow: 0 12px 20px -8px rgba(26, 74, 106, 0.4);
        }

        .submit-btn:active {
            transform: translateY(1px);
        }

        /* optional small footnote */
        .form-footer {
            margin-top: 1.5rem;
            text-align: center;
            font-size: 0.75rem;
            color: #6c7a91;
            border-top: 1px solid #ecf3fa;
            padding-top: 1.2rem;
        }

        .form-footer i {
            font-size: 0.7rem;
        }

        /* simple toast / alert style for success/error messages without breaking backend */
        .server-message {
            margin-bottom: 1.2rem;
            padding: 12px 16px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
            display: none;
            align-items: center;
            gap: 10px;
            background: #f8fafc;
            border-left: 4px solid;
        }

        .server-message.show {
            display: flex;
        }

        /* responsive adjustments */
        @media (max-width: 550px) {
            .container {
                border-radius: 28px;
            }
            .form-header {
                padding: 1.4rem 1.5rem;
            }
            .form-body {
                padding: 1.8rem 1.5rem;
            }
            .form-header h2 {
                font-size: 1.5rem;
            }
            .btn-back {
                padding: 6px 14px;
                font-size: 0.8rem;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <!-- back button section (non-intrusive, keeps backend untouched) -->
    <div class="form-header">
        <div class="back-row">
            <!-- Back button: uses JavaScript to go back in history OR provide fallback link -->
            <button type="button" class="btn-back" id="backButton" aria-label="Go back">
                <i class="fas fa-arrow-left"></i> Back
            </button>
        </div>
        <h2>
            <i class="fas fa-comment-dots"></i> 
            Raise Query
        </h2>
        <p>We're here to help — share your question or feedback</p>
    </div>

    <div class="form-body">
        <!-- optional dynamic message container (won't affect backend, just UX) -->
        <div id="notificationMessage" class="server-message"></div>

        <!-- 
            IMPORTANT: 
            - action="RaiseQueryServlet" and method="post" remain EXACTLY as original.
            - input field names: "name", "email", "message" are unchanged.
            - All backend logic remains untouched.
        -->
        <form action="RaiseQueryServlet" method="post" id="queryForm">
            <div class="input-group">
                <label for="name">
                    <i class="fas fa-user-circle"></i> Full Name
                </label>
                <input type="text" id="name" name="name" placeholder="e.g., Johnathan Carter" required>
            </div>

            <div class="input-group">
                <label for="email">
                    <i class="fas fa-envelope"></i> Email Address
                </label>
                <input type="email" id="email" name="email" placeholder="hello@example.com" required>
            </div>

            <div class="input-group">
                <label for="message">
                    <i class="fas fa-pen-fancy"></i> Your Message / Query
                </label>
                <textarea id="message" name="message" rows="5" placeholder="Describe your query in detail... We'll get back to you shortly." required></textarea>
            </div>

            <button type="submit" class="submit-btn">
                <i class="fas fa-paper-plane"></i> Submit Query
            </button>
        </form>
        <div class="form-footer">
            <i class="fas fa-shield-alt"></i> Your information is secure — we'll respond within 24h
        </div>
    </div>
</div>

<!-- simple script for back button and optional user feedback (no backend changes) -->
<script>
    (function() {
        // ---------- BACK BUTTON LOGIC (does not alter backend behavior) ----------
        const backBtn = document.getElementById('backButton');
        if (backBtn) {
            backBtn.addEventListener('click', function(e) {
                e.preventDefault();
                // Standard history back: mimics browser back behavior, safe for any page.
                if (window.history.length > 1) {
                    window.history.back();
                } else {
                    // fallback: redirect to a typical homepage or referrer, but maintain flexibility.
                    // Since we don't know the exact previous page, default to document.referrer or a relative root.
                    // However to keep professional, we can attempt to go to '/' or provide a gentle warning.
                    // But to avoid breaking experience: if no history, go to base context (relative root).
                    window.location.href = window.location.origin + '/';
                }
            });
        }

        // ---------- OPTIONAL: Provide subtle client-side feedback when form is submitted ----------
        // This DOES NOT interfere with the servlet request; it just displays a temporary "submitting" state
        // and captures any potential server-side error messages if the page reloads with parameters.
        // Since backend is RaiseQueryServlet, we preserve exact POST action. However, if the servlet redirects
        // to a success/error page, we don't override anything. The following enhances UX by showing a sending indicator.
        
        const form = document.getElementById('queryForm');
        const submitBtn = form.querySelector('.submit-btn');
        const originalBtnContent = submitBtn.innerHTML;
        const notifDiv = document.getElementById('notificationMessage');
        
        // Helper to show temporary message (just for user clarity, but will vanish on page reload)
        function showMessage(text, isError = false) {
            if (!notifDiv) return;
            notifDiv.innerHTML = `<i class="fas ${isError ? 'fa-exclamation-triangle' : 'fa-check-circle'}"></i> ${text}`;
            notifDiv.style.borderLeftColor = isError ? '#e53e3e' : '#2c6e9e';
            notifDiv.style.backgroundColor = isError ? '#fff5f5' : '#f0f9ff';
            notifDiv.classList.add('show');
            // Auto hide after 4 seconds but not essential
            setTimeout(() => {
                if (notifDiv) notifDiv.classList.remove('show');
            }, 5000);
        }
        
        // Intercept form submission to show "sending" state and also handle potential
        // form validation before actual POST. Does NOT change action or method.
        form.addEventListener('submit', function(e) {
            // Simple front-end validation (compliant with 'required' attributes)
            const nameField = document.getElementById('name');
            const emailField = document.getElementById('email');
            const messageField = document.getElementById('message');
            let isValid = true;
            
            if (!nameField.value.trim()) {
                showMessage('Please enter your full name.', true);
                nameField.focus();
                isValid = false;
            } else if (!emailField.value.trim() || !emailField.validity.valid) {
                showMessage('Please enter a valid email address.', true);
                emailField.focus();
                isValid = false;
            } else if (!messageField.value.trim()) {
                showMessage('Please write your query message.', true);
                messageField.focus();
                isValid = false;
            }
            
            if (!isValid) {
                e.preventDefault();
                return false;
            }
            
            // If valid, show loading state on button (doesn't affect backend)
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-pulse"></i> Submitting...';
            submitBtn.disabled = true;
            
            // We do NOT prevent default: the form will submit naturally to RaiseQueryServlet.
            // However, if the servlet redirects back to this page or to a different JSP, 
            // the button state will reset on page reload. In case of network error or stay,
            // we reset after a timeout to avoid stuck state.
            setTimeout(function() {
                if (submitBtn.disabled === true) {
                    // Only reset if somehow submission didn't reload page (e.g., network failure)
                    submitBtn.innerHTML = originalBtnContent;
                    submitBtn.disabled = false;
                    showMessage('Connection issue? Please try again.', true);
                }
            }, 8000);
            
            // Let the form continue to RaiseQueryServlet without any further interference.
            return true;
        });
        
        // Optional: clear any stale server message when user starts typing
        const inputs = document.querySelectorAll('#queryForm input, #queryForm textarea');
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                if (notifDiv && notifDiv.classList.contains('show')) {
                    notifDiv.classList.remove('show');
                }
            });
        });
        
        // For completeness: If the servlet returns error as part of page reload with query parameters,
        // we can check URL for error indicator? But since we aren't supposed to modify backend, 
        // we simply add a tiny detection to improve usability without breaking logic.
        // The backend remains untouched, but if the servlet forwards back to this page with an error param,
        // we can display a helpful message to the user while keeping all form fields unchanged.
        // This does not modify the server-side logic; it's client-side enhancement only.
        // Example: If RaiseQueryServlet redirects to same page with ?error=1 or ?success=1 (optional detection)
        // However, many servlets redirect to a different JSP. But we implement non-intrusive detection.
        const urlParams = new URLSearchParams(window.location.search);
        const errorParam = urlParams.get('error');
        const successParam = urlParams.get('success');
        if (errorParam && notifDiv) {
            let errorMsg = 'Unable to submit query. Please try again later.';
            if (errorParam === 'invalid') errorMsg = 'Invalid input. Please check your details.';
            else if (errorParam === 'server') errorMsg = 'Server error. Please contact support.';
            showMessage(errorMsg, true);
        } else if (successParam === 'true' && notifDiv) {
            showMessage('Query submitted successfully! Our team will contact you soon.', false);
            // optionally reset form? but better to keep fields as is (some users may appreciate)
            // we do not clear because backend already processed.
        }
        
        // Also, if there is any missing field after reload due to server validation, we keep user values.
        // All backend field names remain the same.
    })();
</script>
</body>
</html>