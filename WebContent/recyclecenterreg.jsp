<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Recycle Center Registration - EcoCycle</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    body {
        background: linear-gradient(135deg, #f5f7fa 0%, #e4efe9 100%);
        color: #333;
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
    
    .logo {
        text-align: center;
        margin-bottom: 20px;
    }
    
    .logo i {
        font-size: 3rem;
        color: #2E8B57;
        margin-bottom: 10px;
        background: #e8f5e9;
        padding: 15px;
        border-radius: 50%;
        box-shadow: 0 4px 12px rgba(46, 139, 87, 0.2);
    }
    
    .logo h1 {
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 5px;
        color: #2E8B57;
    }
    
    .tagline {
        font-size: 1.2rem;
        color: #5a5a5a;
        margin-bottom: 30px;
        font-weight: 500;
    }
    
    .registration-container {
        display: flex;
        justify-content: center;
        align-items: center;
    }
     .file-upload-wrapper {
        position: relative;
        margin-bottom: 30px;
    }
    
    .file-upload-label {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        gap: 15px;
        padding: 40px 30px;
        border: 3px dashed var(--border);
        border-radius: 15px;
        background: #fafafa;
        cursor: pointer;
        transition: all 0.3s ease;
        text-align: center;
    }
    
    .file-upload-label:hover {
        border-color: var(--primary);
        background: #f0f8f4;
        transform: translateY(-3px);
    }
    
    .file-upload-label.drag-over {
        border-color: var(--primary);
        background: #e8f5e8;
    }
    
    .file-upload-icon {
        font-size: 3rem;
        color: var(--primary);
        margin-bottom: 10px;
    }
    
    .file-upload-text h4 {
        color: var(--primary-dark);
        margin-bottom: 8px;
        font-size: 1.3rem;
    }
    
    .file-upload-text p {
        color: var(--text-light);
        font-size: 0.95rem;
        margin-bottom: 5px;
    }
    
    .file-upload-input {
        position: absolute;
        left: 0;
        top: 0;
        opacity: 0;
        width: 100%;
        height: 100%;
        cursor: pointer;
    }
    
    .file-preview {
        margin-top: 20px;
        padding: 15px;
        background: #f8f9fa;
        border-radius: 10px;
        border: 1px solid var(--border);
        display: none;
    }
    
    .file-preview.active {
        display: block;
        animation: fadeIn 0.3s ease;
    }
    
    @keyframes fadeIn {
        from { opacity: 0; }
        to { opacity: 1; }
    }
    
    .file-preview-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 10px;
    }
    
    .file-preview-icon {
        color: var(--primary);
        font-size: 1.2rem;
    }
    
    .file-preview-info {
        flex: 1;
    }
    
    .file-preview-name {
        font-weight: 600;
        color: var(--text);
        margin-bottom: 4px;
    }
    
    .file-preview-size {
        font-size: 0.85rem;
        color: var(--text-light);
    }
    
    .file-remove {
        color: var(--danger);
        cursor: pointer;
        padding: 5px;
        border-radius: 5px;
        transition: background 0.3s ease;
    }
    
    .file-remove:hover {
        background: rgba(245, 101, 101, 0.1);
    }
    .registration-card {
        background: white;
        border-radius: 15px;
        padding: 40px;
        width: 100%;
        max-width: 650px;
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        border: 1px solid #e0e0e0;
        position: relative;
        overflow: hidden;
    }
    
    .registration-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 5px;
        background: linear-gradient(90deg, #2E8B57, #4CAF50, #8BC34A);
    }
    
    .registration-header {
        text-align: center;
        margin-bottom: 30px;
    }
    
    .registration-header h2 {
        font-size: 2.2rem;
        margin-bottom: 10px;
        color: #2E8B57;
        font-weight: 700;
    }
    
    .registration-header p {
        color: #666;
        font-size: 1.1rem;
    }
    
    .form-row {
        display: flex;
        gap: 15px;
        margin-bottom: 20px;
    }
    
    .form-group {
        margin-bottom: 20px;
        position: relative;
        flex: 1;
    }
    
    .form-group.full-width {
        flex: 0 0 100%;
    }
    
    .form-group i {
        position: absolute;
        left: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: #2E8B57;
        font-size: 1.2rem;
    }
    
    .form-group input, .form-group select {
        width: 100%;
        padding: 15px 15px 15px 50px;
        border: 1px solid #ddd;
        border-radius: 8px;
        background: #f9f9f9;
        color: #333;
        font-size: 1rem;
        transition: all 0.3s ease;
    }
    
    .form-group select {
        appearance: none;
        cursor: pointer;
    }
    
    .form-group input:focus, .form-group select:focus {
        outline: none;
        background: white;
        border-color: #2E8B57;
        box-shadow: 0 0 0 3px rgba(46, 139, 87, 0.1);
    }
    
    .form-group input::placeholder {
        color: #999;
    }
    
    .file-upload {
        position: relative;
        overflow: hidden;
        display: inline-block;
        width: 100%;
    }
    
    .file-upload input[type="file"] {
        position: absolute;
        left: 0;
        top: 0;
        opacity: 0;
        width: 100%;
        height: 100%;
        cursor: pointer;
    }
    
    .file-upload-label {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 15px 50px;
        background: #f9f9f9;
        border-radius: 8px;
        border: 1px dashed #ddd;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .file-upload-label:hover {
        background: #f0f0f0;
        border-color: #2E8B57;
    }
    
    .file-upload-label i {
        color: #2E8B57;
        font-size: 1.2rem;
    }
    
    .btn {
        display: block;
        width: 100%;
        padding: 15px;
        background: linear-gradient(135deg, #2E8B57, #4CAF50);
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        margin: 25px 0 15px;
        box-shadow: 0 4px 12px rgba(46, 139, 87, 0.3);
    }
    
    .btn:hover {
        background: linear-gradient(135deg, #267349, #45a049);
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(46, 139, 87, 0.4);
    }
    
    .login-link {
        text-align: center;
        margin-top: 20px;
    }
    
    .login-link a {
        color: #2E8B57;
        text-decoration: none;
        font-weight: 600;
        transition: color 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 5px;
    }
    
    .login-link a:hover {
        color: #267349;
        text-decoration: underline;
    }
    
    .benefits {
        margin-top: 30px;
        padding-top: 25px;
        border-top: 1px solid #eee;
    }
    
    .benefits h3 {
        margin-bottom: 15px;
        font-size: 1.3rem;
        color: #2E8B57;
        text-align: center;
    }
    
    .benefits-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 15px;
    }
    
    .benefit-item {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 0.9rem;
        padding: 10px;
        border-radius: 6px;
        background: #f9f9f9;
        transition: all 0.2s ease;
    }
    
    .benefit-item:hover {
        background: #f0f7f1;
        transform: translateY(-2px);
    }
    
    .benefit-item i {
        color: #2E8B57;
        font-size: 1rem;
        background: #e8f5e9;
        padding: 8px;
        border-radius: 50%;
    }
    
    .password-toggle {
        position: absolute;
        right: 15px;
        top: 50%;
        transform: translateY(-50%);
        color: #999;
        cursor: pointer;
        transition: color 0.3s ease;
    }
    
    .password-toggle:hover {
        color: #2E8B57;
    }
    
    .form-section {
        margin-bottom: 25px;
        padding: 20px;
        border-radius: 10px;
        background: #f9f9f9;
        border-left: 4px solid #2E8B57;
    }
    
    .form-section-title {
        font-size: 1.1rem;
        color: #2E8B57;
        margin-bottom: 15px;
        padding-bottom: 8px;
        border-bottom: 1px solid #e0e0e0;
        font-weight: 600;
    }
    
    .industrial-elements {
        display: flex;
        justify-content: space-between;
        margin-top: 20px;
        opacity: 0.7;
    }
    
    .industrial-icon {
        display: flex;
        flex-direction: column;
        align-items: center;
        font-size: 0.8rem;
        color: #666;
    }
    
    .industrial-icon i {
        font-size: 1.5rem;
        margin-bottom: 5px;
        color: #2E8B57;
    }
    
    @media (max-width: 768px) {
        .form-row {
            flex-direction: column;
            gap: 0;
        }
        
        .benefits-grid {
            grid-template-columns: 1fr;
        }
        
        .registration-card {
            max-width: 500px;
        }
        
        .industrial-elements {
            flex-wrap: wrap;
            justify-content: center;
            gap: 15px;
        }
    }
    
    @media (max-width: 576px) {
        .registration-card {
            padding: 30px 20px;
        }
        
        .registration-header h2 {
            font-size: 1.8rem;
        }
        
        .logo h1 {
            font-size: 2rem;
        }
        
        .form-section {
            padding: 15px;
        }
    }
</style>
</head>
<body>
    <div class="container">
        <div class="logo">
            <i class="fas fa-recycle"></i>
            <h1>EcoCycle</h1>
            <div class="tagline">Transforming Plastic Waste into Resources</div>
        </div>
        
        <div class="registration-container">
            <div class="registration-card">
                <div class="registration-header">
                    <h2>Register Your Recycling Center</h2>
                    <p>Join our network of certified recycling facilities</p>
                </div>
                
                <form action="recyclecenterreg" method="post"  enctype="multipart/form-data">
                    <div class="form-section">
                        <div class="form-section-title">Center Information</div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <i class="fas fa-industry"></i>
                                <input type="text" name="centername" placeholder="Center Name" required>
                            </div>
                        </div>
                        
                        <div class="form-group full-width">
                            <i class="fas fa-map-marker-alt"></i>
                            <input type="text" name="centerlocation" placeholder="Center Location" required>
                        </div>
                    </div>
                    
                    <div class="form-section">
                        <div class="form-section-title">Contact Information</div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <i class="fas fa-user"></i>
                                <input type="text" name="employeename" placeholder="Employee Name" required>
                            </div>                     
                            <div class="form-group">
                                <i class="fas fa-phone"></i>
                                <input type="tel" name="contactnumber" placeholder="Contact Number" required>
                            </div>
                        </div>
                        
                        <div class="form-group full-width">
                            <i class="fas fa-envelope"></i>
                            <input type="email" name="employeemail" placeholder="Email Address" required>
                        </div>
                        <div class="form-group">
                                <i class="fas fa-id-card"></i>
                                <input type="text" name="employeeid" placeholder="Employee ID" required>
                            </div>
                    </div>
                    
                    <div class="form-section">
                        <div class="form-section-title">Documentation & Security</div>
                        
                <div class="file-upload-wrapper">
        <label for="plasticUpload" class="file-upload-label" id="fileUploadLabel">
            <div class="file-upload-icon">
                <i class="fas fa-cloud-upload-alt"></i>
            </div>
            <div class="file-upload-text">
                <h4>Upload Plastic Waste</h4>
                <p>Click to browse or drag and drop</p>
                <p class="file-types">Supported: JPG, PNG, PDF, ZIP • Max 10MB</p>
            </div>

            <!-- IMPORTANT: name="plastics" must match servlet -->
            <input type="file" 
                   name="license" 
                   id="plasticUpload" 
                   class="file-upload-input" 
                   accept=".jpg,.jpeg,.png,.pdf,.zip" 
                   required>
        </label>

        <div class="file-preview" id="filePreview">
            <div class="file-preview-item">
                <i class="fas fa-file file-preview-icon"></i>
                <div class="file-preview-info">
                    <div class="file-preview-name" id="fileName">No file selected</div>
                    <div class="file-preview-size" id="fileSize">-</div>
                </div>
                <i class="fas fa-times file-remove" id="fileRemove"></i>
            </div>
        </div>
    </div>
                        
                        <div class="form-group full-width">
                            <i class="fas fa-lock"></i>
                            <input type="password" name="centerpassword" id="password" placeholder="Create Password" required>
                            <span class="password-toggle" id="togglePassword">
                                <i class="fas fa-eye"></i>
                            </span>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn">
                        <i class="fas fa-building"></i> Register Center
                    </button>
                </form>
                
                <div class="login-link">
                    <a href="recyclecenterlog.jsp">
                        <i class="fas fa-sign-in-alt"></i>
                        Already have an account? Sign in
                    </a>
                </div>
                
                <div class="benefits">
                    <h3>Benefits for Recycling Centers</h3>
                    <div class="benefits-grid">
                        <div class="benefit-item">
                            <i class="fas fa-users"></i>
                            <span>Access to active recyclers</span>
                        </div>
                        <div class="benefit-item">
                            <i class="fas fa-chart-line"></i>
                            <span>Performance analytics</span>
                        </div>
                        <div class="benefit-item">
                            <i class="fas fa-certificate"></i>
                            <span>Certification badge</span>
                        </div>
                        <div class="benefit-item">
                            <i class="fas fa-truck"></i>
                            <span>Collection scheduling</span>
                        </div>
                        <div class="benefit-item">
                            <i class="fas fa-dollar-sign"></i>
                            <span>Revenue opportunities</span>
                        </div>
                        <div class="benefit-item">
                            <i class="fas fa-shield-alt"></i>
                            <span>Verified status</span>
                        </div>
                    </div>
                </div>
                
                <div class="industrial-elements">
                    <div class="industrial-icon">
                        <i class="fas fa-industry"></i>
                        <span>Industrial Grade</span>
                    </div>
                    <div class="industrial-icon">
                        <i class="fas fa-shield-alt"></i>
                        <span>Secure Platform</span>
                    </div>
                    <div class="industrial-icon">
                        <i class="fas fa-leaf"></i>
                        <span>Eco-Certified</span>
                    </div>
                    <div class="industrial-icon">
                        <i class="fas fa-certificate"></i>
                        <span>Verified</span>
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
        // Phone number formatting
        document.querySelector('input[name="contactnumber"]').addEventListener('input', function(e) {
            let value = e.target.value.replace(/\D/g, '');
            if (value.length > 10) {
                value = value.substring(0, 10);
            }
            
            if (value.length >= 6) {
                value = value.replace(/(\d{3})(\d{3})(\d{4})/, '($1) $2-$3');
            } else if (value.length >= 3) {
                value = value.replace(/(\d{3})(\d{0,3})/, '($1) $2');
            }
            
            e.target.value = value;
        });
    </script>
</body>
</html>