<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>EcoSphere | Sustainable Product Search</title>
    <!-- Google Fonts + Font Awesome for pro icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #e9f5e9 0%, #c8e6d9 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
            position: relative;
        }

        /* subtle organic pattern overlay */
        body::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: radial-gradient(#2e7d3210 1.2px, transparent 1.2px);
            background-size: 28px 28px;
            pointer-events: none;
        }

        /* main container with glassmorphism */
        .container {
            max-width: 620px;
            width: 100%;
            margin: 0 auto;
            position: relative;
            z-index: 2;
            animation: fadeSlideUp 0.65s cubic-bezier(0.2, 0.9, 0.4, 1.1);
        }

        /* premium card design */
        .card {
            background: rgba(255, 255, 255, 0.96);
            backdrop-filter: blur(0px);
            border-radius: 48px;
            padding: 2.5rem 2rem 2.2rem;
            box-shadow: 0 25px 45px -12px rgba(0, 0, 0, 0.25), 0 8px 18px rgba(0, 0, 0, 0.05);
            transition: transform 0.2s ease, box-shadow 0.2s;
            border: 1px solid rgba(76, 175, 80, 0.2);
        }

        .card:hover {
            box-shadow: 0 30px 50px -18px rgba(46, 125, 50, 0.3);
        }

        /* header with eco flair */
        h2 {
            font-size: 2rem;
            font-weight: 700;
            background: linear-gradient(125deg, #1B5E20, #2E7D32, #43A047);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            margin-bottom: 0.4rem;
            display: inline-flex;
            align-items: center;
            gap: 12px;
            letter-spacing: -0.3px;
        }

        h2 i {
            background: none;
            background-clip: unset;
            -webkit-background-clip: unset;
            color: #2E7D32;
            font-size: 2rem;
        }

        .subhead {
            color: #4b6b3e;
            font-weight: 500;
            font-size: 0.95rem;
            border-left: 3px solid #66BB6A;
            padding-left: 12px;
            margin: 0.5rem 0 1.8rem 0;
            opacity: 0.85;
        }

        /* modern search form layout */
        .search-wrapper {
            background: #f9fef7;
            border-radius: 80px;
            border: 1px solid #dcfce7;
            transition: all 0.25s;
            box-shadow: 0 2px 6px rgba(0,0,0,0.02);
        }

        .search-wrapper:focus-within {
            border-color: #4CAF50;
            box-shadow: 0 0 0 4px rgba(76, 175, 80, 0.2);
            background: white;
        }

        .search-box {
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: transparent;
            padding: 6px 6px 6px 22px;
        }

        .search-box i {
            color: #81C784;
            font-size: 1.25rem;
            margin-right: 8px;
        }

        input {
            flex: 1;
            border: none;
            outline: none;
            background: transparent;
            font-size: 1.05rem;
            padding: 16px 8px 16px 4px;
            font-weight: 500;
            color: #1F2A1B;
            font-family: 'Inter', monospace;
        }

        input::placeholder {
            color: #b9dbbd;
            font-weight: 400;
            font-size: 0.95rem;
        }

        button.search-btn {
            background: #2E7D32;
            border: none;
            padding: 12px 28px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.95rem;
            font-family: 'Inter', sans-serif;
            color: white;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 10px;
            letter-spacing: 0.3px;
            box-shadow: 0 5px 12px rgba(46,125,50,0.25);
        }

        button.search-btn i {
            font-size: 1rem;
        }

        button.search-btn:hover {
            background: #1B5E20;
            transform: scale(0.97);
            box-shadow: 0 3px 8px rgba(0,0,0,0.1);
        }

        /* tag cloud premium style */
        .tags-section {
            margin: 32px 0 28px;
        }

        .tag-label {
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            font-weight: 700;
            color: #56803b;
            margin-bottom: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .tags {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
        }

        .tag {
            background: #effaee;
            padding: 8px 20px;
            border-radius: 100px;
            font-size: 0.85rem;
            font-weight: 500;
            color: #1F4F2B;
            cursor: pointer;
            transition: all 0.2s;
            border: 1px solid #c8e6c9;
            backdrop-filter: blur(2px);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .tag i {
            font-size: 0.8rem;
            color: #4caf50;
        }

        .tag:hover {
            background: #d9f0da;
            border-color: #81C784;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.05);
        }

        /* double button row stylish */
        .action-buttons {
            display: flex;
            gap: 16px;
            margin-top: 20px;
            flex-wrap: wrap;
        }

        .btn-back {
            background: #eef2f0;
            color: #3b5e2b;
            border: 1px solid #cbdcd0;
            box-shadow: none;
            flex: 1;
            justify-content: center;
        }

        .btn-back:hover {
            background: #e2eae2;
            transform: translateY(-1px);
            border-color: #9cb896;
            box-shadow: 0 4px 10px rgba(0,0,0,0.03);
        }

        .info-panel {
            background: #f4faf2;
            margin-top: 28px;
            padding: 14px 18px;
            border-radius: 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            font-size: 0.85rem;
            font-weight: 500;
            color: #2d5a2c;
            border: 1px solid #d4ebd2;
        }

        .info-panel i {
            font-size: 1rem;
            color: #4caf50;
        }

        /* leaf animation / subtle floating effect */
        @keyframes fadeSlideUp {
            0% {
                opacity: 0;
                transform: translateY(20px);
            }
            100% {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* responsive design */
        @media (max-width: 550px) {
            .card {
                padding: 1.8rem 1.5rem;
            }
            h2 {
                font-size: 1.6rem;
            }
            .search-box {
                padding: 4px 4px 4px 16px;
            }
            button.search-btn {
                padding: 10px 20px;
            }
            input {
                font-size: 0.95rem;
                padding: 12px 6px;
            }
            .tag {
                padding: 6px 14px;
                font-size: 0.75rem;
            }
        }

        /* custom focus rings for accessibility */
        button:focus-visible, .tag:focus-visible, input:focus-visible {
            outline: 2px solid #2E7D32;
            outline-offset: 2px;
        }

        /* subtle decoration */
        .eco-deco {
            text-align: center;
            margin-top: 18px;
            font-size: 0.7rem;
            color: #548b40;
            display: flex;
            justify-content: center;
            gap: 12px;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="card">
        <!-- header with brand personality -->
        <div style="display: flex; justify-content: space-between; align-items: baseline; flex-wrap: wrap;">
            <h2>
                <i class="fas fa-seedling"></i> 
                EcoProduct<span style="font-weight:500; background:none; -webkit-background-clip: unset; color:#2b5e2b;">Finder</span>
            </h2>
            <div style="font-size:0.8rem; background:#eef5ea; padding:4px 10px; border-radius:30px;">
                <i class="fas fa-leaf" style="color:#4caf50;"></i> <span style="font-weight:500;">sustainable choice</span>
            </div>
        </div>
        <div class="subhead">
            <i class="fas fa-recycle" style="margin-right: 6px; font-size:0.8rem;"></i> discover certified green, zero-waste & biodegradable goods
        </div>

        <!-- search form : method GET to ecofriendlyproduct -->
        <form action="ecofriendlyproduct" method="get" id="searchForm">
            <div class="search-wrapper">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" name="query" id="searchInput" 
                           placeholder="e.g., bamboo toothbrush, compostable bags, organic cotton..." 
                           autocomplete="off" required>
                    <button type="submit" class="search-btn">
                        <i class="fas fa-arrow-right"></i> Search
                    </button>
                </div>
            </div>
        </form>

        <!-- intelligent category chips with icons -->
        <div class="tags-section">
            <div class="tag-label">
                <i class="fas fa-tags"></i> POPULAR ECO-CATEGORIES
            </div>
            <div class="tags">
                <span class="tag" data-category="biodegradable">
                    <i class="fas fa-leaf"></i> Biodegradable
                </span>
                <span class="tag" data-category="reusable">
                    <i class="fas fa-undo-alt"></i> Reusable
                </span>
                <span class="tag" data-category="organic">
                    <i class="fas fa-apple-alt"></i> Organic
                </span>
                <span class="tag" data-category="zero waste">
                    <i class="fas fa-trash-alt"></i> Zero Waste
                </span>
                <span class="tag" data-category="compostable">
                    <i class="fas fa-seedling"></i> Compostable
                </span>
                <span class="tag" data-category="plastic free">
                    <i class="fas fa-ban"></i> Plastic-Free
                </span>
            </div>
        </div>

        <!-- dual action buttons: back + maybe extra (but back primary) -->
        <div class="action-buttons">
            <form action="usermainpage.jsp" method="get" style="flex:1">
                <button type="submit" class="search-btn btn-back" style="width:100%">
                    <i class="fas fa-arrow-left"></i> Back to Main
                </button>
            </form>
        </div>

        <!-- modern info card with green stats vibe -->
        <div class="info-panel">
            <i class="fas fa-globe-asia"></i>
            <span>🌿 Search sustainable, circular & carbon-conscious products — join the green revolution</span>
            <i class="fas fa-hand-peace"></i>
        </div>
        <div class="eco-deco">
            <span><i class="fas fa-tree"></i> 1% for the planet</span>
            <span><i class="fas fa-certificate"></i> eco-certified partners</span>
        </div>
    </div>
</div>

<script>
    // improved category & tag interaction: sets input value & triggers subtle feedback
    const tags = document.querySelectorAll('.tag');
    const searchInput = document.getElementById('searchInput');
    const searchForm = document.getElementById('searchForm');
    
    // function to update input field with category keyword
    function setQuery(value) {
        if (searchInput) {
            searchInput.value = value;
            // add a little visual "pulse" effect to indicate it's filled
            searchInput.style.transition = '0.1s';
            searchInput.style.backgroundColor = '#f1f8e9';
            setTimeout(() => {
                searchInput.style.backgroundColor = '';
            }, 200);
            // optional: auto focus for better UX
            searchInput.focus();
        }
    }
    
    // attach click events to each tag using modern dataset approach
    tags.forEach(tag => {
        tag.addEventListener('click', (e) => {
            // get category text from data-category or inner text trimmed
            let categoryValue = tag.getAttribute('data-category');
            if (!categoryValue) {
                // fallback: use text content without icon
                categoryValue = tag.innerText.trim().replace(/[^\w\s]/g, '').replace(/\s+/g, ' ').toLowerCase();
            }
            // clean up: ensure it's search-friendly
            const searchTerm = categoryValue.trim();
            setQuery(searchTerm);
            
            // optional: add haptic / small ripple effect
            tag.style.transform = 'scale(0.96)';
            setTimeout(() => {
                tag.style.transform = '';
            }, 150);
            
            // also show a small temporary tooltip-like message? (actually not needed but elegant)
            // Prevent accidental form submission? no, just fill.
        });
    });
    
    // enhance form submit: trim input, prevent empty search (just a user-friendly alert)
    searchForm.addEventListener('submit', function(event) {
        let queryVal = searchInput.value.trim();
        if (queryVal === "") {
            event.preventDefault();
            // gentle shake effect on search wrapper
            const wrapper = document.querySelector('.search-wrapper');
            wrapper.style.transition = 'all 0.08s linear';
            wrapper.style.borderColor = '#f44336';
            wrapper.style.boxShadow = '0 0 0 3px rgba(244,67,54,0.2)';
            setTimeout(() => {
                wrapper.style.borderColor = '#dcfce7';
                wrapper.style.boxShadow = '';
            }, 500);
            // add floating message
            const infoMsg = document.createElement('div');
            infoMsg.innerText = '🌱 Please enter an eco-friendly product or select a tag!';
            infoMsg.style.position = 'absolute';
            infoMsg.style.bottom = '-2rem';
            infoMsg.style.left = '0';
            infoMsg.style.right = '0';
            infoMsg.style.fontSize = '0.75rem';
            infoMsg.style.color = '#c62828';
            infoMsg.style.fontWeight = '500';
            infoMsg.style.textAlign = 'center';
            const existingMsg = document.querySelector('.custom-error-msg');
            if(existingMsg) existingMsg.remove();
            infoMsg.classList.add('custom-error-msg');
            searchForm.style.position = 'relative';
            searchForm.appendChild(infoMsg);
            setTimeout(() => infoMsg.remove(), 2400);
            return false;
        }
        // optional: add a subtle loading effect on button while submitting
        const btn = document.querySelector('button.search-btn[type="submit"]');
        if (btn) {
            const originalHTML = btn.innerHTML;
            btn.innerHTML = '<i class="fas fa-spinner fa-pulse"></i> Searching...';
            btn.disabled = true;
            // restore after 800ms? but form may submit fast; we restore on error or after timeout
            setTimeout(() => {
                if (btn.disabled) {
                    btn.innerHTML = originalHTML;
                    btn.disabled = false;
                }
            }, 2000);
        }
        // allow submit normally
        return true;
    });
    
    // additional handy feature: pressing "Enter" automatically works, prevent double disable edge
    // also if you want quick back button any special interaction? no, but add hover enhancement
    
    // Clean up any potential error after form loads again
    window.addEventListener('load', () => {
        // prefill if there's any url param? (optional, but not needed). just ensure UX
        // focus on input for convenience
        searchInput.focus();
        
        // attach for resetting any previous disable state 
        if (searchForm) {
            const btn = searchForm.querySelector('button[type="submit"]');
            if(btn) btn.disabled = false;
        }
    });
    
    // Add a little dynamic background leaflet effect - optional: not heavy but friendly
    const card = document.querySelector('.card');
    if(card) {
        card.addEventListener('mousemove', (e) => {
            // tiny micro-movement on card interior? just for pleasure but not needed.
        });
    }
    
    // More professional: if there is query parameter in URL ?query= something, prefill? (for back from result page)
    const urlParams = new URLSearchParams(window.location.search);
    const existingQuery = urlParams.get('query');
    if(existingQuery && searchInput && !searchInput.value) {
        searchInput.value = decodeURIComponent(existingQuery);
    }
    
    // Provide an additional helpful micro-animation on tags for professional UI feedback
    const style = document.createElement('style');
    style.textContent = `
        .tag {
            transition: all 0.2s cubic-bezier(0.2, 0.9, 0.4, 1.1);
        }
        button.search-btn:active {
            transform: scale(0.96);
        }
        .search-wrapper {
            transition: all 0.2s, box-shadow 0.2s;
        }
        input:-webkit-autofill,
        input:-webkit-autofill:focus {
            transition: background-color 0s 600000s, color 0s 600000s;
        }
        .btn-back i {
            transition: transform 0.2s;
        }
        .btn-back:hover i {
            transform: translateX(-3px);
        }
        .search-btn i {
            transition: transform 0.15s;
        }
        .search-btn:hover i {
            transform: translateX(3px);
        }
        .tag i {
            transition: transform 0.1s;
        }
        .tag:hover i {
            transform: scale(1.1);
        }
    `;
    document.head.appendChild(style);
</script>
</body>
</html>