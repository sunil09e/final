<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Eco-Friendly Product</title>
<style>
body {
    background: #f0f8f5;
    font-family: Arial;
}
.form-container {
    width: 500px;
    margin: 50px auto;
    padding: 25px;
    background: #fff;
    border-radius: 10px;
    box-shadow: 0 0 8px rgba(0,0,0,0.2);
}
input, textarea, select {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
}
button {
    background: #4CAF50;
    color: white;
    padding: 12px 20px;
    border: none;
    width: 100%;
    border-radius: 5px;
    cursor: pointer;
}
button:hover {
    background: #45a049;
}
</style>
</head>
<body>

<div class="form-container">
<h2>Add Eco-Friendly Product</h2>

<form action="addproduct" method="post" enctype="multipart/form-data">

    <label>Product Name</label>
    <input type="text" name="pname" required>

    <label>Description</label>
    <textarea name="pdesc" rows="4" required></textarea>

    <label>Points Required</label>
<input type="number" name="points" required>

    <label>Category</label>
    <select name="category">
        <option name="category">Bags</option>
        <option name="category">Bottles</option>
        <optionname="category">Bamboo Products</option>
        <option name="category">Recycled Products</option>
        <option name="category">Home Utility</option>
    </select>

    <label>Stock</label>

<input type="number" name="stock" required>

    <label>Product Image</label>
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
                   name="products" 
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
    <button type="submit">Add Product</button>
</form>
</div>
</body>
</html>
 --%>
 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Eco-Friendly Product | Plastic Driven</title>
<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        font-family: 'Poppins', sans-serif;
        min-height: 100vh;
        padding: 40px 20px;
        position: relative;
    }

    .back-button-container {
        max-width: 600px;
        margin: 0 auto 20px auto;
    }

    .back-btn {
        display: inline-flex;
        align-items: center;
        gap: 10px;
        padding: 12px 24px;
        background: white;
        color: #4CAF50;
        text-decoration: none;
        border-radius: 50px;
        font-weight: 500;
        font-size: 14px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        transition: all 0.3s ease;
        border: 2px solid transparent;
    }

    .back-btn i {
        font-size: 16px;
        transition: transform 0.3s ease;
    }

    .back-btn:hover {
        background: #4CAF50;
        color: white;
        transform: translateX(-5px);
        box-shadow: 0 6px 20px rgba(76, 175, 80, 0.3);
        border-color: white;
    }

    .back-btn:hover i {
        transform: translateX(-3px);
    }

    .form-container {
        max-width: 600px;
        margin: 0 auto;
        background: rgba(255, 255, 255, 0.95);
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        backdrop-filter: blur(10px);
        overflow: hidden;
        border: 1px solid rgba(255, 255, 255, 0.2);
    }

    .form-header {
        background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
        color: white;
        padding: 30px 40px;
        text-align: center;
    }

    .form-header h2 {
        font-size: 28px;
        font-weight: 600;
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .form-header h2 i {
        font-size: 32px;
    }

    .form-header p {
        font-size: 16px;
        opacity: 0.9;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
    }

    .form-body {
        padding: 40px;
    }

    .form-group {
        margin-bottom: 25px;
    }

    .form-group label {
        display: block;
        margin-bottom: 8px;
        font-weight: 500;
        color: #2c3e50;
        font-size: 14px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .form-group label i {
        margin-right: 8px;
        color: #4CAF50;
    }

    .form-control {
        width: 100%;
        padding: 14px 16px;
        border: 2px solid #e0e0e0;
        border-radius: 12px;
        font-size: 15px;
        font-family: 'Poppins', sans-serif;
        transition: all 0.3s ease;
        background: #f8f9fa;
    }

    .form-control:focus {
        outline: none;
        border-color: #4CAF50;
        box-shadow: 0 0 0 4px rgba(76, 175, 80, 0.1);
        background: white;
    }

    textarea.form-control {
        resize: vertical;
        min-height: 120px;
    }

    select.form-control {
        appearance: none;
        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%234CAF50' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
        background-repeat: no-repeat;
        background-position: right 16px center;
        background-size: 16px;
        padding-right: 48px;
    }

    .row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px;
    }

    .file-upload-wrapper {
        margin-top: 10px;
    }

    .file-upload-label {
        display: block;
        border: 2px dashed #c8e6c9;
        background: #f1f8e9;
        border-radius: 16px;
        padding: 30px;
        text-align: center;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .file-upload-label:hover {
        border-color: #4CAF50;
        background: #e8f5e9;
    }

    .file-upload-icon {
        font-size: 48px;
        color: #4CAF50;
        margin-bottom: 15px;
    }

    .file-upload-icon i {
        font-size: 48px;
    }

    .file-upload-text h4 {
        color: #2c3e50;
        font-size: 18px;
        font-weight: 600;
        margin-bottom: 8px;
    }

    .file-upload-text p {
        color: #7f8c8d;
        font-size: 14px;
        margin-bottom: 5px;
    }

    .file-types {
        font-size: 12px !important;
        color: #95a5a6 !important;
    }

    .file-upload-input {
        display: none;
    }

    .file-preview {
        margin-top: 15px;
        background: #f8f9fa;
        border-radius: 12px;
        padding: 15px;
    }

    .file-preview-item {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .file-preview-icon {
        font-size: 24px;
        color: #4CAF50;
    }

    .file-preview-info {
        flex: 1;
    }

    .file-preview-name {
        font-weight: 500;
        color: #2c3e50;
        font-size: 14px;
        margin-bottom: 4px;
    }

    .file-preview-size {
        color: #7f8c8d;
        font-size: 12px;
    }

    .file-remove {
        color: #e74c3c;
        cursor: pointer;
        font-size: 18px;
        transition: all 0.3s ease;
        padding: 5px;
    }

    .file-remove:hover {
        color: #c0392b;
        transform: scale(1.1);
    }

    .btn-submit {
        background: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
        color: white;
        padding: 16px 30px;
        border: none;
        width: 100%;
        border-radius: 50px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        margin-top: 30px;
        box-shadow: 0 4px 15px rgba(76, 175, 80, 0.3);
    }

    .btn-submit i {
        font-size: 18px;
        transition: transform 0.3s ease;
    }

    .btn-submit:hover {
        background: linear-gradient(135deg, #45a049 0%, #3d8b40 100%);
        transform: translateY(-2px);
        box-shadow: 0 8px 25px rgba(76, 175, 80, 0.4);
    }

    .btn-submit:hover i {
        transform: translateX(5px);
    }

    .input-icon {
        position: relative;
    }

    .input-icon i {
        position: absolute;
        left: 16px;
        top: 50%;
        transform: translateY(-50%);
        color: #4CAF50;
        font-size: 16px;
    }

    .input-icon .form-control {
        padding-left: 45px;
    }

    /* Success message animation */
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

    .form-container {
        animation: slideIn 0.5s ease;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        body {
            padding: 20px 10px;
        }

        .form-header {
            padding: 20px;
        }

        .form-header h2 {
            font-size: 22px;
        }

        .form-body {
            padding: 20px;
        }

        .row {
            grid-template-columns: 1fr;
            gap: 0;
        }

        .back-btn {
            padding: 10px 20px;
            font-size: 13px;
        }
    }

    /* Custom scrollbar */
    ::-webkit-scrollbar {
        width: 8px;
    }

    ::-webkit-scrollbar-track {
        background: #f1f1f1;
    }

    ::-webkit-scrollbar-thumb {
        background: #4CAF50;
        border-radius: 10px;
    }

    ::-webkit-scrollbar-thumb:hover {
        background: #45a049;
    }
</style>
</head>
<body>

<div class="back-button-container">
    <a href="javascript:history.back()" class="back-btn">
        <i class="fas fa-arrow-left"></i>
        Back to Dashboard
    </a>
</div>

<div class="form-container">
    <div class="form-header">
        <h2>
            <i class="fas fa-leaf"></i>
            Add Eco-Friendly Product
        </h2>
        <p>
            <i class="fas fa-recycle"></i>
            Contribute to a sustainable future
        </p>
    </div>

    <div class="form-body">
        <form action="addproduct" method="post" enctype="multipart/form-data" id="productForm">
            
            <div class="form-group">
                <label>
                    <i class="fas fa-tag"></i>
                    Product Name
                </label>
                <div class="input-icon">
                    <i class="fas fa-box"></i>
                    <input type="text" name="pname" class="form-control" placeholder="Enter product name" required>
                </div>
            </div>

            <div class="form-group">
                <label>
                    <i class="fas fa-align-left"></i>
                    Description
                </label>
                <textarea name="pdesc" class="form-control" placeholder="Describe your eco-friendly product..." required></textarea>
            </div>

            <div class="row">
                <div class="form-group">
                    <label>
                        <i class="fas fa-star"></i>
                        Points Required
                    </label>
                    <div class="input-icon">
                        <i class="fas fa-coins"></i>
                        <input type="number" name="points" class="form-control" placeholder="Points" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>
                        <i class="fas fa-tags"></i>
                        Category
                    </label>
                    <select name="category" class="form-control">
                        <option value="Bags">Bags</option>
                        <option value="Bottles">Bottles</option>
                        <option value="Bamboo Products">Bamboo Products</option>
                        <option value="Recycled Products">Recycled Products</option>
                        <option value="Home Utility">Home Utility</option>
                    </select>
                </div>
            </div>

            <div class="row">
                <div class="form-group">
                    <label>
                        <i class="fas fa-cubes"></i>
                        Stock Quantity
                    </label>
                    <div class="input-icon">
                        <i class="fas fa-boxes"></i>
                        <input type="number" name="stock" class="form-control" placeholder="Available stock" required>
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label>
                    <i class="fas fa-image"></i>
                    Product Image
                </label>
                <div class="file-upload-wrapper">
                    <label for="plasticUpload" class="file-upload-label" id="fileUploadLabel">
                        <div class="file-upload-icon">
                            <i class="fas fa-cloud-upload-alt"></i>
                        </div>
                        <div class="file-upload-text">
                            <h4>Upload Product Image</h4>
                            <p>Click to browse or drag and drop</p>
                            <p class="file-types">Supported: JPG, PNG • Max 10MB</p>
                        </div>
                        <!-- IMPORTANT: name="products" must match servlet -->
                        <input type="file" 
                               name="products" 
                               id="plasticUpload" 
                               class="file-upload-input" 
                               accept=".jpg,.jpeg,.png" 
                               required>
                    </label>

                    <div class="file-preview" id="filePreview" style="display: none;">
                        <div class="file-preview-item">
                            <i class="fas fa-file-image file-preview-icon"></i>
                            <div class="file-preview-info">
                                <div class="file-preview-name" id="fileName">No file selected</div>
                                <div class="file-preview-size" id="fileSize">-</div>
                            </div>
                            <i class="fas fa-times file-remove" id="fileRemove"></i>
                        </div>
                    </div>
                </div>
            </div>

            <button type="submit" class="btn-submit">
                <span>Add Product to Store</span>
                <i class="fas fa-arrow-right"></i>
            </button>
        </form>
    </div>
</div>

<!-- JavaScript for file upload preview -->
<script>
document.addEventListener('DOMContentLoaded', function() {
    const fileInput = document.getElementById('plasticUpload');
    const filePreview = document.getElementById('filePreview');
    const fileName = document.getElementById('fileName');
    const fileSize = document.getElementById('fileSize');
    const fileRemove = document.getElementById('fileRemove');
    const fileUploadLabel = document.getElementById('fileUploadLabel');

    fileInput.addEventListener('change', function(e) {
        if (this.files && this.files[0]) {
            const file = this.files[0];
            fileName.textContent = file.name;
            fileSize.textContent = (file.size / 1024).toFixed(2) + ' KB';
            filePreview.style.display = 'block';
            
            // Update icon based on file type
            const fileIcon = document.querySelector('.file-preview-icon');
            if (file.type.includes('image')) {
                fileIcon.className = 'fas fa-file-image file-preview-icon';
            }
        }
    });

    fileRemove.addEventListener('click', function() {
        fileInput.value = '';
        filePreview.style.display = 'none';
        fileName.textContent = 'No file selected';
        fileSize.textContent = '-';
    });
});
</script>

</body>
</html>