<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Stella's Patisserie - 欢迎光临</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/res/css/bootstrap.min.css">
    <style>
        :root { --ocean: #558296; --ocean-light: #79aec1; --ocean-pale: #dceef7; --peach: #ff8c69; --peach-light: #ffb89a; --rose: #e89fa9; --mint: #7ecfc0; }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: "PingFang SC", "Microsoft YaHei", "Helvetica Neue", sans-serif; background: linear-gradient(180deg, #f2f7fb 0%, #fefaf5 40%, #fff5f0 100%); min-height: 100vh; overflow-x: hidden; color: #3e4a56; }
        .floating-elements { position: fixed; top: 0; left: 0; right: 0; bottom: 0; pointer-events: none; z-index: 0; }
        .float-circle { position: absolute; border-radius: 50%; opacity: 0.12; animation: floatCircle 8s ease-in-out infinite; }
        .float-circle:nth-child(1) { width: 220px; height: 220px; background: radial-gradient(circle, var(--ocean-light), transparent); top: -60px; right: -40px; }
        .float-circle:nth-child(2) { width: 160px; height: 160px; background: radial-gradient(circle, var(--peach-light), transparent); bottom: 10%; left: -50px; animation-delay: 2s; }
        .float-circle:nth-child(3) { width: 120px; height: 120px; background: radial-gradient(circle, var(--rose), transparent); top: 45%; right: 15%; animation-delay: 4s; }
        .float-circle:nth-child(4) { width: 100px; height: 100px; background: radial-gradient(circle, var(--mint), transparent); bottom: 25%; right: 8%; animation-delay: 6s; }
        @keyframes floatCircle { 0%, 100% { transform: translate(0, 0) scale(1); } 25% { transform: translate(-15px, -20px) scale(1.05); } 50% { transform: translate(10px, -10px) scale(0.95); } 75% { transform: translate(-5px, 15px) scale(1.02); } }
        .main-wrapper { position: relative; z-index: 1; display: flex; align-items: center; justify-content: center; min-height: 100vh; padding: 40px 20px; }
        .welcome-card { text-align: center; max-width: 680px; width: 100%; animation: fadeInUp 1s ease-out; }
        @keyframes fadeInUp { from { opacity: 0; transform: translateY(40px); } to { opacity: 1; transform: translateY(0); } }
        .top-deco { display: flex; justify-content: center; gap: 18px; margin-bottom: 12px; font-size: 22px; animation: fadeInUp 0.6s ease-out; }
        .top-deco span { display: inline-block; width: 42px; height: 42px; border-radius: 50%; display: flex; align-items: center; justify-content: center; }
        .top-deco .deco-cake { background: linear-gradient(135deg, #fff0e8, #ffe4d6); }
        .top-deco .deco-heart { background: linear-gradient(135deg, #fce4ec, #fce4ec); }
        .top-deco .deco-flower { background: linear-gradient(135deg, #e8f0fe, #dceef7); }
        .logo-area { margin-bottom: 30px; animation: logoBounce 2s ease-in-out infinite; }
        @keyframes logoBounce { 0%, 100% { transform: translateY(0); } 50% { transform: translateY(-8px); } }
        .logo-circle { width: 120px; height: 120px; margin: 0 auto 16px; background: linear-gradient(135deg, var(--peach), var(--rose)); border-radius: 30px; display: flex; align-items: center; justify-content: center; font-size: 56px; box-shadow: 0 12px 40px rgba(255, 140, 105, 0.35); transition: transform 0.3s; }
        .logo-circle:hover { transform: rotate(-8deg) scale(1.05); }
        .brand-title { font-size: 46px; font-weight: 800; letter-spacing: 2px; margin-bottom: 8px; }
        .brand-title .stella { background: linear-gradient(135deg, var(--ocean), var(--ocean-light)); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text; }
        .brand-title .cake { background: linear-gradient(135deg, var(--peach), var(--rose)); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text; }
        .brand-subtitle { font-size: 18px; color: var(--ocean-light); font-weight: 500; letter-spacing: 3px; margin-bottom: 40px; }
        .divider { display: flex; align-items: center; justify-content: center; gap: 16px; margin: 0 auto 36px; max-width: 380px; }
        .divider-line { flex: 1; height: 1px; background: linear-gradient(90deg, transparent, var(--ocean-pale), transparent); }
        .btn-enter { display: inline-block; padding: 16px 56px; font-size: 18px; font-weight: 700; color: #fff; background: linear-gradient(135deg, var(--ocean), var(--ocean-light)); border: none; border-radius: 50px; text-decoration: none !important; letter-spacing: 2px; box-shadow: 0 8px 30px rgba(85, 130, 150, 0.35); transition: all 0.4s cubic-bezier(0.25, 0.8, 0.25, 1.2); position: relative; overflow: hidden; }
        .btn-enter::before { content: ""; position: absolute; top: 0; left: -100%; width: 100%; height: 100%; background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent); transition: left 0.6s; }
        .btn-enter:hover { transform: translateY(-4px); box-shadow: 0 14px 40px rgba(85, 130, 150, 0.45); color: #fff; }
        .btn-enter:hover::before { left: 100%; }
        .btn-enter .arrow { display: inline-block; margin-left: 8px; transition: transform 0.3s; }
        .btn-enter:hover .arrow { transform: translateX(6px); }
        .secondary-links { margin-top: 32px; display: flex; justify-content: center; gap: 24px; flex-wrap: wrap; }
        .sec-link { color: var(--ocean-light); text-decoration: none; font-size: 14px; font-weight: 500; padding: 8px 20px; border: 1.5px solid var(--ocean-pale); border-radius: 25px; transition: all 0.3s; }
        .sec-link:hover { color: var(--ocean); border-color: var(--ocean-light); background: rgba(255,255,255,0.5); transform: translateY(-2px); text-decoration: none; }
        .sec-link-admin { border-color: var(--ocean); color: var(--ocean); border-width: 2px; font-weight: 600; }
        .sec-link-admin:hover { background: var(--ocean); color: #fff !important; }
        .slogan-area { margin-top: 48px; display: flex; justify-content: center; gap: 32px; flex-wrap: wrap; animation: fadeInUp 1s ease-out 0.3s both; }
        .slogan-item { text-align: center; }
        .slogan-item .icon { font-size: 28px; margin-bottom: 6px; }
        .slogan-item .label { font-size: 12px; color: var(--ocean-light); font-weight: 500; }
        .footer-greeting { margin-top: 60px; font-size: 14px; color: #bcc8d0; letter-spacing: 1px; animation: fadeInUp 1s ease-out 0.5s both; }
        @media (max-width: 600px) { .brand-title { font-size: 32px; } .brand-subtitle { font-size: 15px; } .btn-enter { padding: 14px 40px; font-size: 16px; } .logo-circle { width: 90px; height: 90px; font-size: 42px; } }
    </style>
</head>
<body>
<div class="floating-elements"><div class="float-circle"></div><div class="float-circle"></div><div class="float-circle"></div><div class="float-circle"></div></div>
<div class="main-wrapper">
<div class="welcome-card">
<div class="top-deco"><span class="deco-cake">🍰</span><span class="deco-heart">❤️</span><span class="deco-flower">🌸</span></div>
<div class="logo-area"><div class="logo-circle">🍰</div></div>
<h1 class="brand-title"><span class="stella">Stella's</span> <span class="cake">Sweet Cake</span></h1>
<p class="brand-subtitle">纯手工法式甜点工坊</p>
<div class="divider"><span class="divider-line"></span><span class="divider-icon">❤️</span><span class="divider-line"></span><span class="divider-icon">⭐</span><span class="divider-line"></span></div>
<a href="${pageContext.request.contextPath}/Patisserie" class="btn-enter">进入甜点工坊 <span class="arrow">&rarr;</span></a>
<div class="secondary-links">
<a href="${pageContext.request.contextPath}/login" class="sec-link sec-link-admin">登 录</a>
<a href="${pageContext.request.contextPath}/reg" class="sec-link">新客注册</a>
</div>
<div class="slogan-area">
<div class="slogan-item"><div class="icon">🎂</div><div class="label">纯手工制作</div></div>
<div class="slogan-item"><div class="icon">❤️</div><div class="label">甄选全球食材</div></div>
<div class="slogan-item"><div class="icon">🚚</div><div class="label">当日新鲜配送</div></div>
<div class="slogan-item"><div class="icon">⭐</div><div class="label">5000+好评</div></div>
</div>
<p class="footer-greeting">每一口都是甜蜜的承诺 · Stella's Patisserie</p>
</div>
</div>
</body>
</html>
