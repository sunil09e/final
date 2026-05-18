<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String requestId = request.getParameter("id");
String centerName = session.getAttribute("centerName").toString();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Give Points - EcoRewards</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            width: 100%;
            max-width: 500px;
        }

        .card {
            background: white;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            animation: slideUp 0.5s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header i {
            font-size: 50px;
            color: #4CAF50;
            background: #E8F5E9;
            padding: 20px;
            border-radius: 50%;
            margin-bottom: 20px;
        }

        .header h2 {
            color: #333;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .center-badge {
            background: #f0f9ff;
            color: #0369a1;
            padding: 8px 16px;
            border-radius: 50px;
            display: inline-block;
            font-size: 14px;
            font-weight: 600;
            margin-top: 5px;
        }

        .center-badge i {
            font-size: 14px;
            margin-right: 5px;
            background: none;
            padding: 0;
            color: #0369a1;
        }

        .info-box {
            background: #f8f9fa;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 25px;
            border-left: 4px solid #4CAF50;
        }

        .info-item {
            display: flex;
            align-items: center;
            gap: 10px;
            color: #495057;
            font-size: 16px;
        }

        .info-item:first-child {
            margin-bottom: 10px;
        }

        .info-item i {
            color: #4CAF50;
            width: 20px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            color: #4a5568;
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 15px;
        }

        .weight-input {
            position: relative;
            display: flex;
            align-items: center;
        }

        .weight-input i {
            position: absolute;
            left: 15px;
            color: #4CAF50;
            font-size: 18px;
        }

        .weight-input input {
            width: 100%;
            padding: 15px 15px 15px 45px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #f8f9fa;
        }

        .weight-input input:focus {
            outline: none;
            border-color: #4CAF50;
            background: white;
            box-shadow: 0 0 0 4px rgba(76, 175, 80, 0.1);
        }

        .weight-input input::placeholder {
            color: #adb5bd;
            font-size: 14px;
        }

        .points-preview {
            background: linear-gradient(135deg, #f6f9fc, #edf2f7);
            border-radius: 12px;
            padding: 15px;
            margin: 20px 0;
            text-align: center;
            border: 1px dashed #4CAF50;
        }

        .preview-title {
            color: #2d3748;
            font-size: 14px;
            margin-bottom: 5px;
        }

        .points-value {
            color: #4CAF50;
            font-size: 24px;
            font-weight: 700;
        }

        .points-note {
            color: #718096;
            font-size: 13px;
            margin-top: 5px;
        }

        .btn-submit {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, #4CAF50, #45a049);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(76, 175, 80, 0.4);
        }

        .btn-submit i {
            font-size: 18px;
        }

        .rule-badge {
            background: #e9ecef;
            color: #495057;
            padding: 8px 15px;
            border-radius: 8px;
            font-size: 13px;
            text-align: center;
            margin-top: 20px;
        }

        .rule-badge i {
            color: #4CAF50;
            margin-right: 5px;
        }

        /* Hide spinner for number input */
        input[type=number]::-webkit-inner-spin-button, 
        input[type=number]::-webkit-outer-spin-button { 
            -webkit-appearance: none; 
            margin: 0; 
        }
        input[type=number] {
            -moz-appearance: textfield;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="card">
        <div class="header">
            <i class="fas fa-hand-holding-heart"></i>
            <h2>Give Points</h2>
            <div class="center-badge">
                <i class="fas fa-building"></i> <%= centerName %>
            </div>
        </div>

        <div class="info-box">
            <div class="info-item">
                <i class="fas fa-hashtag"></i>
                <span><strong>Request ID:</strong> #<%= requestId %></span>
            </div>
            <div class="info-item">
                <i class="fas fa-user"></i>
                <span>Contributor: Public User</span>
            </div>
        </div>

        <form action="points" method="post" id="pointsForm">
            <input type="hidden" name="requestId" value="<%= requestId %>">
            <input type="hidden" name="centerName" value="<%= centerName %>">
    <div class="form-group">
        <label><i class="fas fa-weight-scale"></i> Enter Total Weight (KG)</label>
        <div class="weight-input">
            <i class="fas fa-weight-hanging"></i>
            <input type="number" name="Totalkg" id="weightInput" required min="1" step="0.1"
                   placeholder="0.0">
        </div>
    </div>

    <!-- Used for Recycle -->
    <div class="form-group">
        <label><i class="fas fa-recycle"></i> Used for Recycle (KG)</label>
        <div class="weight-input">
            <i class="fas fa-leaf"></i>
            <input type="number" name="recycleKg" min="0" step="0.1"
                   placeholder="0.0">
        </div>
    </div>

    <!-- Wastages -->
    <div class="form-group">
        <label><i class="fas fa-trash"></i> Wastages (KG)</label>
        <div class="weight-input">
            <i class="fas fa-dumpster"></i>
            <input type="number" name="wastageKg" min="0" step="0.1"
                   placeholder="0.0">
        </div>
    </div>

    <!-- Recycled Plastics -->
    <div class="form-group">
        <label><i class="fas fa-cubes"></i> Recycled Plastics (KG)</label>
        <div class="weight-input">
            <i class="fas fa-boxes-stacked"></i>
            <input type="number" name="recycledPlasticKg" min="0" step="0.1"
                   placeholder="0.0">
        </div>
    </div>

    <!-- Others -->
    <div class="form-group">
        <label><i class="fas fa-layer-group"></i> Others (KG)</label>
        <div class="weight-input">
            <i class="fas fa-circle-plus"></i>
            <input type="number" name="otherKg" min="0" step="0.1"
                   placeholder="0.0">
        </div>
    </div>
            <div class="form-group">
                <label><i class="fas fa-weight-scale"></i> Enter Required  (KG) for Points</label>
                <div class="weight-input">
                    <i class="fas fa-weight-hanging"></i>
                    <input type="number" name="kg" id="weightInput" required min="1" step="0.1" placeholder="0.0" oninput="calculatePoints(this.value)">
                </div>
            </div>

            <div class="points-preview" id="pointsPreview" style="display: none;">
                <div class="preview-title">Points to be Given</div>
                <div class="points-value" id="pointsDisplay">0</div>
                <div class="points-note">1 KG = 10 Points</div>
            </div>

            <button type="submit" class="btn-submit">
                <i class="fas fa-gift"></i> Give Points
            </button>

            <div class="rule-badge">
                <i class="fas fa-info-circle"></i> 1 KG Plastic Waste = 10 Points
            </div>
        </form>
    </div>
</div>

<script>
    function calculatePoints(weight) {
        const preview = document.getElementById('pointsPreview');
        const pointsDisplay = document.getElementById('pointsDisplay');
        
        if (weight && weight > 0) {
            const points = weight * 10;
            pointsDisplay.textContent = points.toFixed(1);
            preview.style.display = 'block';
            
            // Add animation
            pointsDisplay.style.animation = 'none';
            pointsDisplay.offsetHeight;
            pointsDisplay.style.animation = 'slideUp 0.3s ease';
        } else {
            preview.style.display = 'none';
        }
    }

    // Form validation
    document.getElementById('pointsForm').addEventListener('submit', function(e) {
        const weight = document.querySelector('input[name="kg"]').value;
        if (weight <= 0) {
            e.preventDefault();
            alert('Please enter a valid weight greater than 0');
        }
    });
</script>

</body>
</html>