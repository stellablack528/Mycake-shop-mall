<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Stella's Patisserie - 夏日甜梦工坊</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/res/css/bootstrap.min.css">
    <style>
        /* ========== 夏日海蓝 × 桃子汽水配色 ========== */
        :root {
            --ocean: #558296;           /* 静谧海蓝 */
            --ocean-deep: #3e6a78;       /* 深海蓝 */
            --ocean-light: #79aec1;      /* 浅海蓝 */
            --ocean-pale: #dceef7;       /* 晨雾海蓝 */
            --peach: #ff8c69;            /* 桃子汽水 */
            --peach-light: #ffb89a;      /* 蜜桃奶霜 */
            --peach-pale: #fff0e8;       /* 极浅桃 */
            --rose: #e89fa9;             /* 玫瑰粉 */
            --rose-pale: #fce4ec;        /* 淡粉 */
            --mint: #7ecfc0;             /* 薄荷绿 */
            --cream: #fefaf5;            /* 奶油白 */
            --text-dark: #3e4a56;        /* 深色文字 */
            --text-muted: #7d8b98;       /* 次要文字 */
            --white: #ffffff;
            --shadow-sm: 0 2px 12px rgba(85,130,150,0.06);
            --shadow-md: 0 8px 28px rgba(85,130,150,0.10);
            --shadow-lg: 0 12px 36px rgba(85,130,150,0.14);
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: "PingFang SC", "Microsoft YaHei", "Helvetica Neue", sans-serif;
            background: linear-gradient(180deg, #f2f7fb 0%, #fefaf5 30%, #fff5f0 100%);
            background-attachment: fixed;
            color: var(--text-dark);
            min-height: 100vh;
            overflow-x: hidden;
        }

        a { text-decoration: none !important; transition: all 0.25s ease; }

        /* ========== 顶部导航栏（毛玻璃海盐风） ========== */
        .top-header {
            background: rgba(255,255,255,0.82);
            backdrop-filter: blur(18px);
            -webkit-backdrop-filter: blur(18px);
            border-bottom: 1px solid rgba(121,174,193,0.18);
            padding: 12px 30px;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 2px 20px rgba(85,130,150,0.05);
        }
        .header-inner {
            max-width: 1300px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .logo {
            font-size: 22px;
            font-weight: 800;
            letter-spacing: 1px;
            color: var(--ocean) !important;
            text-decoration: none !important;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .logo-icon {
            width: 38px;
            height: 38px;
            background: linear-gradient(135deg, var(--peach), var(--rose));
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 20px;
            box-shadow: 0 3px 10px rgba(255,140,105,0.25);
        }

        /* 搜索栏 */
        .search-bar {
            display: flex;
            align-items: center;
            background: var(--white);
            border: 1.5px solid var(--ocean-pale);
            border-radius: 28px;
            padding: 4px 4px 4px 20px;
            width: 400px;
            transition: border-color 0.3s, box-shadow 0.3s;
        }
        .search-bar:focus-within {
            border-color: var(--ocean-light);
            box-shadow: 0 0 0 4px rgba(121,174,193,0.12);
        }
        .search-bar input {
            border: none;
            outline: none;
            flex: 1;
            font-size: 14px;
            color: var(--text-dark);
            background: transparent;
        }
        .search-bar input::placeholder { color: #bcc8d0; }
        .search-btn {
            background: linear-gradient(135deg, var(--ocean-light), var(--ocean));
            color: white;
            border: none;
            border-radius: 24px;
            padding: 8px 22px;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.25s;
            box-shadow: 0 2px 8px rgba(85,130,150,0.2);
        }
        .search-btn:hover {
            opacity: 0.92;
            box-shadow: 0 4px 16px rgba(85,130,150,0.3);
            transform: translateY(-1px);
        }

        /* 右侧按钮组 */
        .header-actions {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .btn-login {
            color: var(--rose) !important;
            border: 1.5px solid var(--rose);
            padding: 7px 20px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            transition: all 0.25s;
        }
        .btn-login:hover {
            background: var(--rose);
            color: white !important;
            box-shadow: 0 3px 12px rgba(232,159,169,0.3);
        }
        .btn-reg {
            color: var(--ocean) !important;
            border: 1.5px solid var(--ocean);
            padding: 7px 20px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            transition: all 0.25s;
        }
        .btn-reg:hover {
            background: var(--ocean);
            color: white !important;
        }

        /* ========== 主体布局 ========== */
        .main-container {
            max-width: 1300px;
            margin: 0 auto;
            display: flex;
            gap: 0;
            min-height: calc(100vh - 72px);
            align-items: stretch;
        }

        /* ========== 左侧分类导航（海盐玻璃风） ========== */
        .sidebar {
            width: 200px;
            background: linear-gradient(180deg, rgba(255,255,255,0.9) 0%, rgba(242,247,251,0.95) 100%);
            backdrop-filter: blur(10px);
            border-right: 1px solid var(--ocean-pale);
            padding: 24px 0;
            flex-shrink: 0;
        }
        .sidebar-title {
            padding: 0 20px 12px;
            font-size: 15px;
            font-weight: 700;
            color: var(--ocean);
            border-bottom: 2px solid var(--peach-pale);
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .sidebar-title::before {
            content: "";
            width: 4px;
            height: 16px;
            background: linear-gradient(180deg, var(--peach), var(--rose));
            border-radius: 2px;
        }
        .cat-item {
            display: block;
            padding: 11px 20px;
            color: var(--text-muted);
            font-size: 13.5px;
            transition: all 0.2s;
            border-left: 3px solid transparent;
            cursor: pointer;
        }
        .cat-item:hover {
            background: var(--ocean-pale);
            color: var(--ocean);
            border-left-color: var(--peach);
        }
        .cat-item.active {
            background: linear-gradient(90deg, var(--peach-pale), transparent);
            color: var(--peach);
            font-weight: 600;
            border-left-color: var(--peach);
        }
        .cat-item i {
            margin-right: 8px;
            width: 18px;
            text-align: center;
            font-style: normal;
        }

        /* ========== 右侧主内容区 ========== */
        .content-area {
            flex: 1;
            padding: 0 30px 40px;
        }

        /* Tab 导航 */
        .tab-nav {
            display: flex;
            gap: 0;
            border-bottom: 2px solid var(--ocean-pale);
            padding-top: 24px;
            margin-bottom: 0;
        }
        .tab-link {
            padding: 12px 28px;
            font-size: 15px;
            color: var(--text-muted);
            border-bottom: 3px solid transparent;
            margin-bottom: -2px;
            cursor: pointer;
            transition: all 0.25s;
            font-weight: 500;
        }
        .tab-link:hover { color: var(--ocean); }
        .tab-link.active {
            color: var(--peach);
            border-bottom-color: var(--peach);
            font-weight: 700;
        }

        /* ========== Hero Banner（桃子汽水渐变） ========== */
        .hero-section {
            margin-top: 24px;
            background: linear-gradient(135deg, #fff0e8 0%, #ffe4d6 25%, #dcf0f7 55%, #e8f4f8 100%);
            border-radius: 20px;
            overflow: hidden;
            position: relative;
            display: flex;
            align-items: center;
            min-height: 340px;
            box-shadow: var(--shadow-lg);
            border: 1px solid rgba(121,174,193,0.08);
        }
        /* 装饰：海洋泡泡 */
        .hero-section::before {
            content: "";
            position: absolute;
            top: -40px; right: -40px;
            width: 200px; height: 200px;
            background: radial-gradient(circle, rgba(121,174,193,0.22) 0%, transparent 70%);
            border-radius: 50%;
            animation: floatBubble 6s ease-in-out infinite;
        }
        @keyframes floatBubble {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(-15px, -15px); }
        }
        .hero-section::after {
            content: "";
            position: absolute;
            bottom: -60px; left: 15%;
            width: 160px; height: 160px;
            background: radial-gradient(circle, rgba(255,140,105,0.18) 0%, transparent 70%);
            border-radius: 50%;
            animation: floatBubble 8s ease-in-out 2s infinite;
        }
        .hero-content {
            flex: 1;
            padding: 48px;
            position: relative;
            z-index: 1;
        }
        .hero-tag {
            display: inline-block;
            background: rgba(255,255,255,0.8);
            color: var(--peach);
            padding: 5px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 2px;
            margin-bottom: 18px;
            backdrop-filter: blur(4px);
            box-shadow: 0 2px 8px rgba(255,140,105,0.1);
            animation: tagPulse 2.5s ease-in-out infinite;
        }
        @keyframes tagPulse {
            0%, 100% { box-shadow: 0 2px 8px rgba(255,140,105,0.1); }
            50% { box-shadow: 0 2px 16px rgba(255,140,105,0.25); }
        }
        .hero-title {
            font-size: 36px;
            font-weight: 800;
            color: var(--ocean-deep);
            line-height: 1.3;
            margin-bottom: 10px;
        }
        .hero-title em {
            font-style: normal;
            background: linear-gradient(135deg, var(--peach), var(--rose));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .hero-subtitle {
            font-size: 17px;
            color: var(--text-muted);
            margin-bottom: 26px;
            line-height: 1.6;
        }
        .hero-price-tag {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: var(--white);
            border: 1.5px solid var(--peach-pale);
            padding: 8px 20px;
            border-radius: 24px;
            font-size: 13px;
            color: var(--text-muted);
            transition: all 0.3s;
        }
        .hero-price-tag:hover {
            border-color: var(--peach);
            box-shadow: 0 4px 16px rgba(255,140,105,0.2);
            transform: translateY(-2px);
        }
        .hero-price-tag strong { color: var(--peach); font-size: 16px; }

        .hero-image-area {
            width: 360px;
            flex-shrink: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
            z-index: 1;
            padding-right: 30px;
        }
        .hero-image-frame {
            width: 260px;
            height: 260px;
            background: var(--white);
            border-radius: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 12px 40px rgba(85,130,150,0.1);
            transform: rotate(-2deg);
            transition: transform 0.4s ease;
            overflow: hidden;
        }
        .hero-image-frame:hover { transform: rotate(0deg) scale(1.02); }
        .hero-image-frame img {
            width: 220px;
            height: 220px;
            object-fit: cover;
            border-radius: 16px;
        }
        /* 装饰小元素 */
        .deco-badge {
            position: absolute;
            background: var(--white);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.06);
            animation: floatBadge 3s ease-in-out infinite;
        }
        @keyframes floatBadge {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-8px); }
        }
        .badge-1 { bottom: 20px; right: 10px; width: 52px; height: 52px; z-index: 2; }
        .badge-2 { top: 30px; right: 70px; width: 42px; height: 42px; z-index: 2; animation-delay: 0.8s; }

        /* ========== 推荐商品网格 ========== */
        .section-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 36px;
            margin-bottom: 22px;
        }
        .section-title {
            font-size: 20px;
            font-weight: 700;
            color: var(--ocean-deep);
            position: relative;
            padding-left: 16px;
        }
        .section-title::before {
            content: "";
            position: absolute;
            left: 0; top: 4px; bottom: 4px;
            width: 4px;
            background: linear-gradient(180deg, var(--peach), var(--rose));
            border-radius: 2px;
        }
        .view-all-btn {
            color: var(--ocean-light);
            font-size: 13px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 4px;
            padding: 6px 16px;
            border-radius: 16px;
            background: var(--ocean-pale);
            transition: all 0.25s;
        }
        .view-all-btn:hover {
            color: var(--white);
            background: var(--ocean-light);
        }

        .goods-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(210px, 1fr));
            gap: 22px;
        }
        .goods-card {
            background: var(--white);
            border-radius: 16px;
            overflow: hidden;
            transition: all 0.35s cubic-bezier(0.25, 0.8, 0.25, 1.2);
            border: 1px solid rgba(220,238,247,0.8);
            position: relative;
        }
        .goods-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lg);
            border-color: var(--ocean-light);
        }
        .card-img-wrapper {
            height: 190px;
            overflow: hidden;
            position: relative;
            background: linear-gradient(135deg, #f0f7fb, #fefaf5);
        }
        .card-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .goods-card:hover .card-img-wrapper img { transform: scale(1.08); }
        .card-hot-badge {
            position: absolute;
            top: 10px; left: 10px;
            background: linear-gradient(135deg, var(--peach), var(--rose));
            color: white;
            font-size: 11px;
            padding: 3px 10px;
            border-radius: 10px;
            font-weight: 700;
            box-shadow: 0 2px 8px rgba(255,140,105,0.25);
        }
        .card-body {
            padding: 16px;
        }
        .card-name {
            font-size: 15px;
            font-weight: 700;
            color: var(--ocean-deep);
            margin-bottom: 6px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .card-taste {
            display: inline-block;
            background: var(--ocean-pale);
            color: var(--ocean);
            font-size: 11px;
            padding: 2px 10px;
            border-radius: 10px;
            margin-bottom: 8px;
            font-weight: 500;
        }
        .card-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .card-price {
            color: var(--peach);
            font-size: 19px;
            font-weight: 800;
        }
        .card-price small { font-size: 12px; font-weight: normal; color: #bbb; }
        .card-cart-btn {
            width: 34px; height: 34px;
            border-radius: 50%;
            background: var(--peach-pale);
            color: var(--peach);
            border: none;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.25s;
            font-size: 16px;
            font-weight: bold;
        }
        .card-cart-btn:hover {
            background: linear-gradient(135deg, var(--peach), var(--rose));
            color: white;
            box-shadow: 0 3px 12px rgba(232,159,169,0.35);
            transform: scale(1.1);
        }

        /* ========== 统计气泡 ========== */
        .stats-row {
            display: flex;
            gap: 16px;
            margin-top: 30px;
        }
        .stat-bubble {
            flex: 1;
            background: var(--white);
            border-radius: 16px;
            padding: 18px 20px;
            text-align: center;
            border: 1px solid var(--ocean-pale);
            transition: all 0.3s;
        }
        .stat-bubble:hover {
            border-color: var(--ocean-light);
            box-shadow: var(--shadow-sm);
            transform: translateY(-2px);
        }
        .stat-bubble .stat-num {
            font-size: 26px;
            font-weight: 800;
            background: linear-gradient(135deg, var(--ocean), var(--ocean-light));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .stat-bubble .stat-label {
            font-size: 12px;
            color: var(--text-muted);
            margin-top: 4px;
        }
        .stat-bubble:nth-child(2) .stat-num {
            background: linear-gradient(135deg, var(--peach), var(--rose));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        /* ========== 关于我们 Tab 内容 ========== */
        .about-panel {
            display: none;
            padding: 30px 0;
        }
        .about-panel.show { display: block; }
        .about-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            margin-top: 20px;
        }
        .about-card {
            background: var(--white);
            border-radius: 16px;
            padding: 28px 24px;
            text-align: center;
            border: 1px solid var(--ocean-pale);
            transition: all 0.3s;
        }
        .about-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-md);
        }
        .about-icon {
            width: 56px; height: 56px;
            margin: 0 auto 16px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
        }
        .icon-cake { background: linear-gradient(135deg, #fff0e8, #ffe4d6); color: var(--peach); }
        .icon-heart { background: linear-gradient(135deg, #dceef7, #c5e3f0); color: var(--ocean); }
        .icon-star { background: linear-gradient(135deg, #e0f5ee, #c8ede0); color: var(--mint); }
        .about-card h4 { font-size: 16px; font-weight: 700; color: var(--ocean-deep); margin-bottom: 8px; }
        .about-card p { font-size: 13px; color: var(--text-muted); line-height: 1.7; }

        /* ========== 夏日波浪底部 ========== */
        .footer-info {
            margin-top: 44px;
            padding-top: 24px;
            border-top: 2px dashed var(--ocean-pale);
            text-align: center;
            position: relative;
        }
        .footer-info::before {
            content: "";
            position: absolute;
            top: -12px;
            left: 50%;
            transform: translateX(-50%);
            background: linear-gradient(180deg, #f2f7fb, #fefaf5);
            padding: 0 16px;
            font-size: 14px;
            letter-spacing: 4px;
        }
        .footer-slogan {
            font-size: 18px;
            font-weight: 700;
            background: linear-gradient(135deg, var(--ocean), var(--ocean-light));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 8px;
        }
        .footer-contact {
            font-size: 13px;
            color: var(--text-muted);
        }
        .footer-contact span {
            margin: 0 12px;
            padding: 4px 12px;
            background: rgba(255,255,255,0.6);
            border-radius: 12px;
            display: inline-block;
            margin-bottom: 4px;
        }

        /* 登录用户头像 */
        .user-welcome {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: var(--ocean);
            font-weight: 600;
        }
        .user-avatar-sm {
            width: 30px; height: 30px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--ocean-light), var(--mint));
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
            font-weight: 700;
            box-shadow: 0 2px 8px rgba(121,174,193,0.3);
        }

        /* 购物车计数角标 */
        .cart-badge {
            background: linear-gradient(135deg, var(--peach), var(--rose));
            color: white;
            border-radius: 10px;
            padding: 1px 7px;
            font-size: 11px;
            font-weight: 700;
            box-shadow: 0 2px 6px rgba(232,159,169,0.3);
        }

        /* ===== 响应式 ===== */
        @media (max-width: 768px) {
            .main-container { flex-direction: column; }
            .sidebar { width: 100%; border-right: none; border-bottom: 1px solid var(--ocean-pale); }
            .hero-section { flex-direction: column; min-height: auto; }
            .hero-image-area { width: 100%; padding: 20px 0; }
            .goods-grid { grid-template-columns: repeat(2, 1fr); }
            .about-grid { grid-template-columns: 1fr; }
            .search-bar { width: 200px; }
            .stats-row { flex-wrap: wrap; }
        }
    </style>
</head>
<body>

<!-- ==================== 顶部导航栏 ==================== -->
<header class="top-header">
    <div class="header-inner">
        <a class="logo" href="${pageContext.request.contextPath}/home">
            <span class="logo-icon"><span class="glyphicon glyphicon-heart"></span></span>
            Stella's Sweet Cake
        </a>

        <form action="${pageContext.request.contextPath}/Patisserie" method="get" style="display:flex;">
            <div class="search-bar">
                <input type="text" name="searchName" placeholder="搜索您想要的夏日甜品..." value="${lastKeyword}">
                <button type="submit" class="search-btn">🔍</button>
            </div>
        </form>

        <div class="header-actions">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a class="user-welcome" href="${pageContext.request.contextPath}/profile">
                        <img src="${sessionScope.user.avatar}" style="width:30px;height:30px;border-radius:50%;border:2px solid #e1ecf2;" alt="" onerror="this.onerror=null;this.style.background='linear-gradient(135deg,#79aec1,#558296)';this.style.display='inline-block';this.style.textAlign='center';this.style.lineHeight='26px';this.style.fontWeight='bold';this.style.color='white';this.style.fontSize='12px'">
                        您好，${sessionScope.user.username}
                    </a>
                    <a href="${pageContext.request.contextPath}/shopping?action=show"
                       style="color:var(--ocean);font-weight:600;font-size:13px;display:flex;align-items:center;gap:4px;">
                        <span class="glyphicon glyphicon-shopping-cart"></span> 购物车
                        <c:if test="${not empty sessionScope.cart}">
                            <c:set var="totalItems" value="0"/>
                            <c:forEach items="${sessionScope.cart}" var="entry">
                                <c:set var="totalItems" value="${totalItems + entry.value.count}"/>
                            </c:forEach>
                            <span class="cart-badge">${totalItems}</span>
                        </c:if>
                    </a>
                    <a href="${pageContext.request.contextPath}/logout" class="btn-login">退出</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn-login">登 录</a>
                    <a href="${pageContext.request.contextPath}/reg" class="btn-reg">注 册</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</header>

<!-- ==================== 主体区域 ==================== -->
<div class="main-container">

    <!-- ===== 左侧分类导航 ===== -->
    <aside class="sidebar">
        <div class="sidebar-title"><span class="glyphicon glyphicon-heart"></span> 甜品专区</div>
        <c:forEach items="${categoryList}" var="cat" varStatus="status">
            <a class="cat-item ${status.first ? 'active' : ''}"
               href="${pageContext.request.contextPath}/Patisserie?categoryId=${cat.id}">
                <i><span class="glyphicon glyphicon-star"></span></i>
                ${cat.name}
            </a>
        </c:forEach>
        <a class="cat-item" href="${pageContext.request.contextPath}/Patisserie" style="margin-top:8px;border-left-color:var(--mint);color:var(--mint);font-weight:600;">
            <i><span class="glyphicon glyphicon-list-alt"></span></i> 全部商品
        </a>
    </aside>

    <!-- ===== 右侧内容区 ===== -->
    <main class="content-area">

        <!-- Tab 导航 -->
        <nav class="tab-nav">
            <span class="tab-link active" data-tab="products"><span class="glyphicon glyphicon-th-large"></span> 所有商品区</span>
            <span class="tab-link" data-tab="new"><span class="glyphicon glyphicon-star"></span> 今日新品</span>
            <span class="tab-link" data-tab="about"><span class="glyphicon glyphicon-heart"></span> 关于我们</span>
        </nav>

        <!-- ===== Hero + 商品面板 ===== -->
        <div id="tab-products" class="tab-panel">

            <!-- Hero Banner -->
            <div class="hero-section">
                <div class="hero-content">
                    <span class="hero-tag">🌟 今日推荐 🌟</span>
                    <h1 class="hero-title">
                        ${not empty homeStats.todayPick.name ? homeStats.todayPick.name : '<em>夏日蜜桃千层</em>'}
                    </h1>
                    <p class="hero-subtitle">
                        ${not empty homeStats.todayPick.taste ? homeStats.todayPick.taste : '蜜桃·海盐·奶油'} ·
                        纯手工制作 · 当日新鲜配送<br>
                        海风吹过夏日午后，一口蜜桃味的清凉甜蜜
                    </p>
                    <c:if test="${not empty homeStats.todayPick}">
                        <a href="${pageContext.request.contextPath}/cakeDetail?id=${homeStats.todayPick.id}"
                           class="hero-price-tag">
                            <span class="glyphicon glyphicon-usd"></span> <strong>¥${homeStats.todayPick.price}</strong> 起 → 立即查看
                        </a>
                    </c:if>
                </div>
                <div class="hero-image-area">
                    <div class="hero-image-frame">
                        <img src="${pageContext.request.contextPath}/${not empty homeStats.todayPickImage ? homeStats.todayPickImage : 'res/images/default.png'}"
                             alt="今日推荐" onerror="this.src='data:image/svg+xml,<svg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 200 200%22><rect fill=%22%23fff0e8%22 width=%22200%22 height=%22200%22 rx=%2216%22/><text x=%22100%22 y=%22110%22 text-anchor=%22middle%22 font-size=%2250%22>CAKE</text></svg>'">
                    </div>
                    <span class="deco-badge badge-1">&#9825;</span>
                    <span class="deco-badge badge-2">&#9825;</span>
                </div>
            </div>

            <!-- 统计气泡 -->
            <div class="stats-row">
                <div class="stat-bubble">
                    <div class="stat-num">${homeStats.totalGoods}+</div>
                    <div class="stat-label"><span class="glyphicon glyphicon-heart"></span> 在售甜点</div>
                </div>
                <div class="stat-bubble">
                    <div class="stat-num">${homeStats.totalCategories}</div>
                    <div class="stat-label"><span class="glyphicon glyphicon-star"></span> 分类系列</div>
                </div>
                <div class="stat-bubble">
                    <div class="stat-num" style="background:linear-gradient(135deg,var(--mint),#5bb8a8);-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;">4h</div>
                    <div class="stat-label"><span class="glyphicon glyphicon-send"></span> 极速配送</div>
                </div>
            </div>

            <!-- 推荐商品 -->
            <div class="section-header">
                <h2 class="section-title"><span class="glyphicon glyphicon-fire"></span> 热销精选</h2>
                <a href="${pageContext.request.contextPath}/Patisserie" class="view-all-btn">
                    查看全部 →
                </a>
            </div>
            <div class="goods-grid">
                <c:forEach items="${featuredGoods}" var="g" varStatus="idx">
                    <div class="goods-card">
                        <div class="card-img-wrapper">
                            <img src="${pageContext.request.contextPath}/res/images/${g.keywords}.png" alt="${g.name}"
                                 onerror="this.src='data:image/svg+xml,<svg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 200 200%22><rect fill=%22%23f0f7fb%22 width=%22200%22 height=%22200%22/><text x=%22100%22 y=%22110%22 text-anchor=%22middle%22 font-size=%2240%22>CAKE</text></svg>'">
                            ${idx.index < 3 ? '<span class="card-hot-badge">HOT</span>' : ''}
                        </div>
                        <div class="card-body">
                            <div class="card-name">${g.name}</div>
                            <span class="card-taste">${g.taste}</span>
                            <div class="card-footer">
                                <span class="card-price">¥${g.price}<small>/起</small></span>
                                <a href="${pageContext.request.contextPath}/shopping?action=add&name=${g.name}&price=${g.price}"
                                   class="card-cart-btn" title="加入购物车">+</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <!-- 底部信息 -->
            <div class="footer-info">
                <p class="footer-slogan"><span class="glyphicon glyphicon-heart"></span> Stella's Patisserie — 每一口都是甜蜜的承诺</p>
                <p class="footer-contact">
                    <span><span class="glyphicon glyphicon-map-marker"></span> 上海市静安区南京西路1688号</span>
                    <span><span class="glyphicon glyphicon-earphone"></span> 400-820-8820</span>
                    <span><span class="glyphicon glyphicon-time"></span> 周一至周日 09:00 - 21:00</span>
                </p>
            </div>
        </div>

        <!-- 关于我们 -->
        <div id="tab-about" class="about-panel">
            <div class="about-grid">
                <div class="about-card">
                    <div class="about-icon icon-cake"><span class="glyphicon glyphicon-heart"></span></div>
                    <h4>纯手工制作</h4>
                    <p>每一位蛋糕师都拥有超过10年的烘焙经验，坚持手工裱花，拒绝流水线生产。</p>
                </div>
                <div class="about-card">
                    <div class="about-icon icon-heart"><span class="glyphicon glyphicon-star"></span></div>
                    <h4>甄选全球食材</h4>
                    <p>法国进口乳脂奶油、马达加斯加香草籽、日本宇治抹茶粉，只用好料做好蛋糕。</p>
                </div>
                <div class="about-card">
                    <div class="about-icon icon-star"><span class="glyphicon glyphicon-send"></span></div>
                    <h4>当日新鲜配送</h4>
                    <p>全程冷链配送，下单后4小时内送达，保证每一口都是最新鲜的口感。</p>
                </div>
            </div>
        </div>
    </main>
</div>


<script src="${pageContext.request.contextPath}/res/js/jquery-2.1.1.min.js"></script>
<script>
// Tab 切换
$('.tab-link').on('click', function() {
    $('.tab-link').removeClass('active');
    $(this).addClass('active');

    var tabId = $(this).data('tab');
    if (tabId === 'about') {
        $('#tab-products').hide();
        $('#tab-about').addClass('show').show();
    } else if (tabId === 'new') {
        window.location.href = '${pageContext.request.contextPath}/Patisserie';
    } else {
        $('#tab-about').hide();
        $('#tab-products').show();
    }
});

// 左侧分类 hover 微动效
$('.cat-item').on('mouseenter', function() {
    $(this).css('paddingLeft', '26px');
}).on('mouseleave', function() {
    $(this).css('paddingLeft', '20px');
});

// 卡片入场小动画
$(document).ready(function() {
    $('.goods-card').each(function(i) {
        var card = $(this);
        setTimeout(function() {
            card.css({opacity: 0, transform: 'translateY(20px)'});
            card.animate({opacity: 1}, 300);
            card.css('transform', 'translateY(0)');
        }, i * 80);
    });
});
</script>

</body>
</html>
