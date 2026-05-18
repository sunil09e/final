<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="pastic.dbcon.Database" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Purchased Vouchers</title>

<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f8f9ff 0%, #eef2ff 100%);
    margin: 0;
    padding: 30px 20px;
    min-height: 100vh;
}

h2 {
    text-align: center;/*  */
    color: #2d3436;
    font-size: 36px;
    margin-bottom: 40px;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.05);
    font-weight: 700;
    letter-spacing: -0.5px;
}

h2 span {
    background: linear-gradient(90deg, #ff6b6b, #4ecdc4);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

.voucher-container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
    gap: 30px;
    padding: 20px;
    max-width: 1400px;
    margin: 0 auto;
}

.voucher-card {
    background: white;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 15px 35px rgba(50, 50, 93, 0.1), 0 5px 15px rgba(0, 0, 0, 0.07);
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    position: relative;
    border: none;
}

.voucher-card:hover {
    transform: translateY(-15px) scale(1.03);
    box-shadow: 0 25px 50px rgba(50, 50, 93, 0.15), 0 15px 35px rgba(0, 0, 0, 0.1);
}

.voucher-header {
    height: 120px;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
}

.voucher-header::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: linear-gradient(45deg, rgba(255,255,255,0.1), rgba(255,255,255,0.05));
}

.voucher-logo {
    width: 180px;
    height: 180px;
    object-fit: contain;
    z-index: 2;
    filter: drop-shadow(0 4px 8px rgba(0,0,0,0.2));
}

.voucher-body {
    padding: 25px;
    background: linear-gradient(to bottom, #ffffff, #fafafa);
    text-align: center;
    position: relative;
}

.voucher-title {
    font-size: 26px;
    font-weight: 700;
    color: #2d3436;
    margin: 0 0 15px 0;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.voucher-code {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 12px 25px;
    border-radius: 12px;
    font-size: 22px;
    font-weight: 700;
    letter-spacing: 2px;
    margin: 15px auto;
    display: inline-block;
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
    font-family: 'Courier New', monospace;
    border: 2px dashed rgba(255,255,255,0.3);
}

.voucher-points {
    font-size: 18px;
    color: #636e72;
    margin: 10px 0;
    font-weight: 600;
}

.points-badge {
    display: inline-block;
    background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
    color: white;
    padding: 8px 20px;
    border-radius: 20px;
    font-size: 16px;
    font-weight: 600;
    margin-top: 10px;
}

.voucher-footer {
    padding: 20px 25px;
    background: #f8f9fa;
    border-top: 1px solid #eee;
    text-align: center;
}

.validity {
    font-size: 14px;
    color: #74b9ff;
    font-weight: 600;
    margin: 5px 0;
}

.expiry-date {
    font-size: 15px;
    color: #ff7675;
    font-weight: 700;
}

.status-badge {
    position: absolute;
    top: 20px;
    right: 20px;
    background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
    color: white;
    padding: 6px 20px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 1px;
    box-shadow: 0 4px 15px rgba(67, 233, 123, 0.3);
    z-index: 3;
}

.brand-color-amazon { background: linear-gradient(135deg,#ff9900 0%, #ffcc00 100%); }
.brand-color-flipkart { background: linear-gradient(135deg, #2874f0 0%, #1a9cb0 100%);}
.brand-color-swiggy { background: linear-gradient(135deg, #fc8019 0%, #ff5c00 100%); }
.brand-color-paytm { background: linear-gradient(135deg, #203f7e 0%, #00baf2 100%); }
.brand-color-zomato { background: linear-gradient(135deg, #cb202d 0%, #e23744 100%); }
.brand-color-myntra { background: linear-gradient(135deg, #ff3f6c 0%, #ff527b 100%); }
.brand-color-netflix { background: linear-gradient(135deg, #e50914 0%, #b81d24 100%); }
.brand-color-spotify { background: linear-gradient(135deg, #1db954 0%, #1ed760 100%); }
.brand-color-default { background: linear-gradient(135deg, #6c5ce7 0%, #a29bfe 100%); }

.back-btn {
    display: block;
    width: 220px;
    margin: 50px auto;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    text-align: center;
    padding: 16px;
    border-radius: 15px;
    text-decoration: none;
    font-size: 18px;
    font-weight: 700;
    box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
    transition: all 0.3s ease;
    border: none;
    cursor: pointer;
    text-transform: uppercase;
    letter-spacing: 1px;
}

.back-btn:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 35px rgba(102, 126, 234, 0.5);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.back-btn i {
    margin-right: 10px;
}

.empty-state {
    text-align: center;
    padding: 80px 20px;
    color: #7f8c8d;
    font-size: 18px;
    grid-column: 1 / -1;
    background: white;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.05);
}

@media (max-width: 768px) {
    .voucher-container {
        grid-template-columns: 1fr;
        gap: 20px;
        padding: 10px;
    }
    
    h2 {
        font-size: 28px;
        margin-bottom: 30px;
    }
    
    .voucher-card {
        margin: 0 10px;
    }
}

@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.voucher-card {
    animation: fadeInUp 0.6s ease forwards;
    animation-delay: calc(var(--animation-order) * 0.1s);
    opacity: 0;
}
</style>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<h2><span>Your Purchased Vouchers</span></h2>

<div class="voucher-container">

<%
try {
	String userid=session.getAttribute("userId").toString();
    Connection con = Database.create();
    String sql = "SELECT vouchersname, cost FROM vouchers WHERE request_id = ?";
    PreparedStatement ps = con.prepareStatement(sql);
    ps.setString(1,userid);
    ResultSet rs = ps.executeQuery();
    
    int counter = 0;
    boolean hasVouchers = false;

    while(rs.next()) {
        hasVouchers = true;
        String name = rs.getString("vouchersname");
        int cost = rs.getInt("cost");
        
        // Generate random voucher code
        String voucherCode = "VCH" + (int)(Math.random() * 10000) + "X" + (int)(Math.random() * 1000);
        
        // Set brand-specific details
        String logo = "";
        String brandColor = "brand-color-default";
        
        if(name.toLowerCase().contains("amazon")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/a/a9/Amazon_logo.svg";
            brandColor = "brand-color-amazon";
        } else if(name.toLowerCase().contains("flipkart")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/2/20/Flipkart_logo.png ";
            brandColor = "brand-color-flipkart";
        } else if(name.toLowerCase().contains("swiggy")) {
            logo = "https://upload.wikimedia.org/wikipedia/en/thumb/1/12/Swiggy_logo.svg/2560px-Swiggy_logo.svg.png";
            brandColor = "brand-color-swiggy";
        } else if(name.toLowerCase().contains("paytm")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/thumb/4/42/Paytm_logo.png/2560px-Paytm_logo.png";
            brandColor = "brand-color-paytm";
        } else if(name.toLowerCase().contains("zomato")) {
            logo = "https://upload.wikimedia.org/wikipedia/en/thumb/7/75/Zomato_logo.svg/2560px-Zomato_logo.svg.png";
            brandColor = "brand-color-zomato";
        } else if(name.toLowerCase().contains("myntra")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/e/e9/Myntra_logo.png";
            brandColor = "brand-color-myntra";
        } else if(name.toLowerCase().contains("netflix")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/0/08/Netflix_2015_logo.svg";
            brandColor = "brand-color-netflix";
        } else if(name.toLowerCase().contains("spotify")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/1/19/Spotify_logo_without_text.svg";
            brandColor = "brand-color-spotify";
        } else {
            logo = "https://cdn-icons-png.flaticon.com/512/2173/2173478.png";
        }
%>

    <div class="voucher-card" style="--animation-order: <%= counter %>;">
        <div class="voucher-header <%= brandColor %>">
            <img src="<%= logo %>" alt="<%= name %> Logo" class="voucher-logo">
            <div class="status-badge">ACTIVE</div>
        </div>
        
        <div class="voucher-body">
            <h3 class="voucher-title"><%= name %> Gift Card</h3>
            <div class="voucher-code"><%= voucherCode %></div>
            <div class="voucher-points">
                Redeemed for <span class="points-badge"><%= cost %> Points</span>
            </div>
        </div>
        
        <div class="voucher-footer">
            <div class="validity">
                <i class="fas fa-calendar-check"></i> Valid for 1 year
            </div>
            <div class="expiry-date">
                <i class="fas fa-clock"></i> Expires: 31 Dec 2024
            </div>
        </div>
    </div>

<%
        counter++;
    }
    
    if (!hasVouchers) {
%>
    <div class="empty-state">
        <h3><i class="fas fa-gift" style="font-size: 48px; color: #ddd; margin-bottom: 20px;"></i></h3>
        <h3 style="color: #636e72; margin-bottom: 15px;">No Vouchers Purchased Yet</h3>
        <p style="color: #b2bec3; max-width: 400px; margin: 0 auto;">Visit the exchange page to redeem your points for exciting vouchers!</p>
    </div>
<%
    }
} catch (Exception e) {
    out.println("<div class='empty-state'><h3><i class='fas fa-exclamation-triangle' style='color: #ff7675;'></i> Error Loading Vouchers</h3><p>Please try again later</p></div>");
}
%>

</div>

<a href="usermainpage.jsp" class="back-btn">
    <i class="fas fa-arrow-left"></i> Back to Exchange
</a>

<script>
// Add hover effect for voucher code
document.querySelectorAll('.voucher-code').forEach(code => {
    code.addEventListener('click', function() {
        const text = this.textContent;
        navigator.clipboard.writeText(text).then(() => {
            const original = this.textContent;
            this.textContent = 'COPIED!';
            this.style.background = 'linear-gradient(135deg, #43e97b 0%, #38f9d7 100%)';
            setTimeout(() => {
                this.textContent = original;
                this.style.background = 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)';
            }, 1500);
        });
    });
    
    // Add cursor pointe
    code.style.cursor = 'pointer';
});

// Add subtle stagger animation
document.addEventListener('DOMContentLoaded', () => {
    const cards = document.querySelectorAll('.voucher-card');
    cards.forEach((card, index) => {
        card.style.setProperty('--animation-order', index);
    });
});
</script>

</body>
</html> --%>


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="pastic.dbcon.Database" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Purchased Vouchers</title>

<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #f8f9ff 0%, #eef2ff 100%);
    margin: 0;
    padding: 30px 20px;
    min-height: 100vh;
}

h2 {
    text-align: center;
    color: #2d3436;
    font-size: 36px;
    margin-bottom: 40px;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.05);
    font-weight: 700;
    letter-spacing: -0.5px;
}

h2 span {
    background: linear-gradient(90deg, #ff6b6b, #4ecdc4);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

.voucher-container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
    gap: 30px;
    padding: 20px;
    max-width: 1400px;
    margin: 0 auto;
}

.voucher-card {
    background: white;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 15px 35px rgba(50, 50, 93, 0.1), 0 5px 15px rgba(0, 0, 0, 0.07);
    transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    position: relative;
    border: none;
}

.voucher-card:hover {
    transform: translateY(-15px) scale(1.03);
    box-shadow: 0 25px 50px rgba(50, 50, 93, 0.15), 0 15px 35px rgba(0, 0, 0, 0.1);
}

.voucher-header {
    height: 120px;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
}

.voucher-header::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: linear-gradient(45deg, rgba(255,255,255,0.1), rgba(255,255,255,0.05));
}

.voucher-logo {
    width: 180px;
    height: 180px;
    object-fit: contain;
    z-index: 2;
    filter: drop-shadow(0 4px 8px rgba(0,0,0,0.2));
}

.voucher-body {
    padding: 25px;
    background: linear-gradient(to bottom, #ffffff, #fafafa);
    text-align: center;
    position: relative;
}

.voucher-title {
    font-size: 26px;
    font-weight: 700;
    color: #2d3436;
    margin: 0 0 15px 0;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.voucher-code {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 12px 25px;
    border-radius: 12px;
    font-size: 22px;
    font-weight: 700;
    letter-spacing: 2px;
    margin: 15px auto;
    display: inline-block;
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
    font-family: 'Courier New', monospace;
    border: 2px dashed rgba(255,255,255,0.3);
}

.voucher-points {
    font-size: 18px;
    color: #636e72;
    margin: 10px 0;
    font-weight: 600;
}

.points-badge {
    display: inline-block;
    background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
    color: white;
    padding: 8px 20px;
    border-radius: 20px;
    font-size: 16px;
    font-weight: 600;
    margin-top: 10px;
}

.voucher-footer {
    padding: 20px 25px;
    background: #f8f9fa;
    border-top: 1px solid #eee;
    text-align: center;
}

.validity {
    font-size: 14px;
    color: #74b9ff;
    font-weight: 600;
    margin: 5px 0;
}

.expiry-date {
    font-size: 15px;
    color: #ff7675;
    font-weight: 700;
}

.status-badge {
    position: absolute;
    top: 20px;
    right: 20px;
    background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
    color: white;
    padding: 6px 20px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 1px;
    box-shadow: 0 4px 15px rgba(67, 233, 123, 0.3);
    z-index: 3;
}

.brand-color-amazon { background: linear-gradient(135deg,#ff9900 0%, #ffcc00 100%); }
.brand-color-flipkart { background: linear-gradient(135deg, #2874f0 0%, #1a9cb0 100%);}
.brand-color-swiggy { background: linear-gradient(135deg, #fc8019 0%, #ff5c00 100%); }
.brand-color-paytm { background: linear-gradient(135deg, #203f7e 0%, #00baf2 100%); }
.brand-color-zomato { background: linear-gradient(135deg, #cb202d 0%, #e23744 100%); }
.brand-color-myntra { background: linear-gradient(135deg, #ff3f6c 0%, #ff527b 100%); }
.brand-color-netflix { background: linear-gradient(135deg, #e50914 0%, #b81d24 100%); }
.brand-color-spotify { background: linear-gradient(135deg, #1db954 0%, #1ed760 100%); }
.brand-color-default { background: linear-gradient(135deg, #6c5ce7 0%, #a29bfe 100%); }

.back-btn {
    display: block;
    width: 220px;
    margin: 50px auto;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    text-align: center;
    padding: 16px;
    border-radius: 15px;
    text-decoration: none;
    font-size: 18px;
    font-weight: 700;
    box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
    transition: all 0.3s ease;
    border: none;
    cursor: pointer;
    text-transform: uppercase;
    letter-spacing: 1px;
}

.back-btn:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 35px rgba(102, 126, 234, 0.5);
    background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%);
}

.back-btn i {
    margin-right: 10px;
}

.empty-state {
    text-align: center;
    padding: 80px 20px;
    color: #7f8c8d;
    font-size: 18px;
    grid-column: 1 / -1;
    background: white;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.05);
}

@media (max-width: 768px) {
    .voucher-container {
        grid-template-columns: 1fr;
        gap: 20px;
        padding: 10px;
    }
    
    h2 {
        font-size: 28px;
        margin-bottom: 30px;
    }
    
    .voucher-card {
        margin: 0 10px;
    }
}

@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.voucher-card {
    animation: fadeInUp 0.6s ease forwards;
    animation-delay: calc(var(--animation-order) * 0.1s);
    opacity: 0;
}
</style>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<h2><span>Your Purchased Vouchers</span></h2>

<div class="voucher-container">

<%
try {
    Connection con = Database.create();
    String sql = "SELECT vouchersname, cost FROM vouchers";
    PreparedStatement ps = con.prepareStatement(sql);
    ResultSet rs = ps.executeQuery();
    
    int counter = 0;
    boolean hasVouchers = false;

    while(rs.next()) {
        hasVouchers = true;
        String name = rs.getString("vouchersname");
        int cost = rs.getInt("cost");
        
        // Generate random voucher code
        String voucherCode = "VCH" + (int)(Math.random() * 10000) + "X" + (int)(Math.random() * 1000);
        
        // Set brand-specific details
        String logo = "";
        String brandColor = "brand-color-default";
        
        if(name.toLowerCase().contains("amazon")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/a/a9/Amazon_logo.svg";
            brandColor = "brand-color-amazon";
        } else if(name.toLowerCase().contains("flipkart")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/2/20/Flipkart_logo.png";
            brandColor = "brand-color-flipkart";
        } else if(name.toLowerCase().contains("swiggy")) {
            logo = "https://upload.wikimedia.org/wikipedia/en/thumb/1/12/Swiggy_logo.svg/2560px-Swiggy_logo.svg.png";
            brandColor = "brand-color-swiggy";
        } else if(name.toLowerCase().contains("paytm")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/thumb/4/42/Paytm_logo.png/2560px-Paytm_logo.png";
            brandColor = "brand-color-paytm";
        } else if(name.toLowerCase().contains("zomato")) {
            logo = "https://upload.wikimedia.org/wikipedia/en/thumb/7/75/Zomato_logo.svg/2560px-Zomato_logo.svg.png";
            brandColor = "brand-color-zomato";
        } else if(name.toLowerCase().contains("myntra")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/e/e9/Myntra_logo.png";
            brandColor = "brand-color-myntra";
        } else if(name.toLowerCase().contains("netflix")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/0/08/Netflix_2015_logo.svg";
            brandColor = "brand-color-netflix";
        } else if(name.toLowerCase().contains("spotify")) {
            logo = "https://upload.wikimedia.org/wikipedia/commons/1/19/Spotify_logo_without_text.svg";
            brandColor = "brand-color-spotify";
        } else {
            logo = "https://cdn-icons-png.flaticon.com/512/2173/2173478.png";
        }
%>

    <div class="voucher-card" style="--animation-order: <%= counter %>;">
        <div class="voucher-header <%= brandColor %>">
            <img src="<%= logo %>" alt="<%= name %> Logo" class="voucher-logo">
            <div class="status-badge">ACTIVE</div>
        </div>
        
        <div class="voucher-body">
            <h3 class="voucher-title"><%= name %> Gift Card</h3>
            <div class="voucher-code"><%= voucherCode %></div>
            <div class="voucher-points">
                Redeemed for <span class="points-badge"><%= cost %> Points</span>
            </div>
        </div>
        
        <div class="voucher-footer">
            <div class="validity">
                <i class="fas fa-calendar-check"></i> Valid for 1 year
            </div>
  
        </div>
    </div>

<%
        counter++;
    }
    
    if (!hasVouchers) {
%>
    <div class="empty-state">
        <h3><i class="fas fa-gift" style="font-size: 48px; color: #ddd; margin-bottom: 20px;"></i></h3>
        <h3 style="color: #636e72; margin-bottom: 15px;">No Vouchers Purchased Yet</h3>
        <p style="color: #b2bec3; max-width: 400px; margin: 0 auto;">Visit the exchange page to redeem your points for exciting vouchers!</p>
    </div>
<%
    }
} catch (Exception e) {
    out.println("<div class='empty-state'><h3><i class='fas fa-exclamation-triangle' style='color: #ff7675;'></i> Error Loading Vouchers</h3><p>Please try again later</p></div>");
}
%>

</div>

<a href="usermainpage.jsp" class="back-btn">
    <i class="fas fa-arrow-left"></i> Back to Exchange
</a>

<script>
// Add hover effect for voucher code
document.querySelectorAll('.voucher-code').forEach(code => {
    code.addEventListener('click', function() {
        const text = this.textContent;
        navigator.clipboard.writeText(text).then(() => {
            const original = this.textContent;
            this.textContent = 'COPIED!';
            this.style.background = 'linear-gradient(135deg, #43e97b 0%, #38f9d7 100%)';
            setTimeout(() => {
                this.textContent = original;
                this.style.background = 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)';
            }, 1500);
        });
    });
    
    // Add cursor pointer
    code.style.cursor = 'pointer';
});

// Add subtle stagger animation
document.addEventListener('DOMContentLoaded', () => {
    const cards = document.querySelectorAll('.voucher-card');
    cards.forEach((card, index) => {
        card.style.setProperty('--animation-order', index);
    });
});
</script>

</body>
</html>