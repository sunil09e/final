<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Upload Plastic Waste - EcoCycle</title>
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
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
        animation: gradientShift 15s ease infinite;
    }
    
    @keyframes gradientShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }
    
    .container {
        max-width: 1200px;
        margin: 0 auto;
        width: 100%;
    }
    
    .logo {
        text-align: center;
        margin-bottom: 30px;
    }
    
    .logo i {
        font-size: 3rem;
        color: var(--primary);
        margin-bottom: 10px;
        animation: pulse 2s infinite;
    }
    
    @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.05); }
        100% { transform: scale(1); }
    }
    
    .logo h1 {
        font-size: 2.5rem;
        font-weight: 700;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        margin-bottom: 5px;
    }
    
    .tagline {
        font-size: 1.2rem;
        color: var(--text-light);
        margin-bottom: 40px;
    }
    
    .upload-container {
        display: flex;
        justify-content: center;
        align-items: center;
    }
    
    .upload-card {
        background: var(--surface);
        border-radius: 25px;
        padding: 50px;
        width: 100%;
        max-width: 600px;
        box-shadow: 0 15px 40px rgba(0, 0, 0, 0.1);
        border: 1px solid var(--border);
        animation: slideUp 0.8s ease-out;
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
    
    .upload-header {
        text-align: center;
        margin-bottom: 40px;
    }
    
    .upload-header h2 {
        font-size: 2.2rem;
        margin-bottom: 15px;
        color: var(--primary-dark);
        font-weight: 700;
    }
    
    .upload-header p {
        color: var(--text-light);
        font-size: 1.1rem;
        line-height: 1.6;
    }
    
    .upload-badge {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        background: linear-gradient(135deg, var(--primary-light), var(--primary));
        color: white;
        padding: 10px 20px;
        border-radius: 20px;
        margin-bottom: 20px;
        font-size: 1rem;
        font-weight: 600;
        box-shadow: 0 4px 15px rgba(46, 139, 87, 0.3);
    }
    
    .form-group {
        margin-bottom: 30px;
        position: relative;
    }
    
    .form-group i {
        position: absolute;
        left: 20px;
        top: 50%;
        transform: translateY(-50%);
        color: var(--primary);
        font-size: 1.2rem;
        z-index: 2;
    }
    
    .form-group input, .form-group select, .form-group textarea {
        width: 100%;
        padding: 18px 20px 18px 55px;
        border: 2px solid var(--border);
        border-radius: 15px;
        background: var(--surface);
        color: var(--text);
        font-size: 1rem;
        transition: all 0.3s ease;
        position: relative;
    }
    
    .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
        outline: none;
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(46, 139, 87, 0.1);
        transform: translateY(-2px);
    }
    
    .form-group input::placeholder {
        color: var(--text-light);
    }
    
    /* File Upload Styling */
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
    
    .submit-btn {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
        width: 100%;
        padding: 18px;
        background: linear-gradient(135deg, var(--primary), var(--primary-dark));
        color: white;
        border: none;
        border-radius: 15px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 6px 20px rgba(46, 139, 87, 0.3);
        margin-top: 10px;
    }
    
    .submit-btn:hover {
        background: linear-gradient(135deg, var(--primary-dark), var(--primary));
        transform: translateY(-3px);
        box-shadow: 0 10px 25px rgba(46, 139, 87, 0.4);
    }
    
    .submit-btn:active {
        transform: translateY(-1px);
    }
    
    .benefits {
        margin-top: 40px;
        padding-top: 30px;
        border-top: 1px solid var(--border);
    }
    
    .benefits h4 {
        color: var(--primary-dark);
        margin-bottom: 15px;
        font-size: 1.2rem;
        text-align: center;
    }
    
    .benefits-list {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 15px;
        list-style: none;
    }
    
    .benefit-item {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 0.9rem;
        color: var(--text-light);
    }
    
    .benefit-item i {
        color: var(--success);
        font-size: 1rem;
    }
    
    .back-link {
        text-align: center;
        margin-top: 30px;
    }
    
    .back-link a {
        color: var(--primary);
        text-decoration: none;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        gap: 8px;
        transition: color 0.3s ease;
    }
    
    .back-link a:hover {
        color: var(--primary-dark);
        text-decoration: underline;
    }
    
    @media (max-width: 768px) {
        .upload-card {
            padding: 30px 25px;
        }
        
        .upload-header h2 {
            font-size: 1.8rem;
        }
        
        .logo h1 {
            font-size: 2rem;
        }
        
        .benefits-list {
            grid-template-columns: 1fr;
        }
        
        .form-group input, .form-group select, .form-group textarea {
            padding: 16px 15px 16px 50px;
        }
    }
    
    @media (max-width: 480px) {
        body {
            padding: 15px;
        }
        
        .upload-card {
            padding: 25px 20px;
        }
        
        .upload-header h2 {
            font-size: 1.6rem;
        }
        
        .file-upload-label {
            padding: 30px 20px;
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
        
        <div class="upload-container">
            <div class="upload-card">
                <div class="upload-header">
                    <div class="upload-badge">
                        <i class="fas fa-upload"></i>
                        <span>Plastic Waste Submission</span>
                    </div>
                    <h2>Upload Plastic Waste</h2>
                    <p>Submit your plastic waste for recycling and earn credit points for your environmental contribution</p>
                </div>
                
<form action="uploadplastic" method="post" enctype="multipart/form-data">
    
    <div class="form-group">
        <i class="fas fa-user"></i>
        <input type="text" name="name" placeholder="Requester Name" required>
    </div>
    
    <div class="form-group">
        <i class="fas fa-phone"></i>
        <input type="tel" name="contact" placeholder="Enter Contact Number" required>
    </div>

    <!-- FIXED: loaction → location -->
    <div class="form-group">
        <i class="fas fa-map-marker-alt"></i>
        <input type="text" name="location" placeholder="Enter Your Location  " required>
    </div>
<div class="form-group">
    <i class="fas fa-home"></i>
    <textarea name="address" 
              placeholder="Enter Full Address" 
              rows="3" 
              required></textarea>
</div>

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
                   name="plastics" 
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

    <button type="submit" class="submit-btn">
        <i class="fas fa-paper-plane"></i> Submit Request
    </button>

</form>

                
                <div class="benefits">
                    <h4>Why Recycle With Us?</h4>
                    <ul class="benefits-list">
                        <li class="benefit-item">
                            <i class="fas fa-check-circle"></i>
                            <span>Earn Credit Points</span>
                        </li>
                        <li class="benefit-item">
                            <i class="fas fa-check-circle"></i>
                            <span>Free Pickup Service</span>
                        </li>
                        <li class="benefit-item">
                            <i class="fas fa-check-circle"></i>
                            <span>Environmental Impact Tracking</span>
                        </li>
                        <li class="benefit-item">
                            <i class="fas fa-check-circle"></i>
                            <span>Redeem Eco-Rewards</span>
                        </li>
                    </ul>
                </div>
                
                <div class="back-link">
                    <a href="usermainpage.jsp">
                        <i class="fas fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Phone number formatting
        document.querySelector('input[name="contact"]').addEventListener('input', function(e) {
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

        // Form submission animation
        document.querySelector('form').addEventListener('submit', function(e) {
            const submitBtn = this.querySelector('.submit-btn');
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
            submitBtn.disabled = true;
        });
    </script>
</body>
</html>