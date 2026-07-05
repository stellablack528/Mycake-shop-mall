<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Stella's Patisserie · 管理中心</title>
    <link href="https://cdn.bootcdn.net/ajax/libs/bootstrap/3.3.7/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.bootcdn.net/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <script src="https://cdn.bootcdn.net/ajax/libs/Chart.js/3.9.1/chart.min.js"></script>
    <script src="https://cdn.bootcdn.net/ajax/libs/Sortable/1.15.0/Sortable.min.js"></script>
    <style>
        :root {
            --primary: #547e9e;
            --primary-light: #8ab4d6;
            --primary-dark: #3d6280;
            --accent: #d86c7b;
            --accent-light: #f2a0ab;
            --accent-bg: #fce4ec;
            --mint: #7ecfc0;
            --mint-light: #b5ebe2;
            --bg-main: #f4f8fb;
            --bg-card: #ffffff;
            --sidebar-bg: linear-gradient(180deg, #547e9e 0%, #6a9bbd 40%, #8ab4d6 100%);
            --sidebar-hover: rgba(255,255,255,0.12);
            --border-color: #dde8ef;
            --text-primary: #3b5266;
            --text-secondary: #79aec1;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: "PingFang SC", "Microsoft YaHei", "Helvetica Neue", sans-serif; background: var(--bg-main); color: var(--text-primary); overflow: hidden; height: 100vh; }

        .admin-header {
            height: 58px; background: var(--bg-card);
            border-bottom: 2px solid var(--border-color);
            display: flex; align-items: center; justify-content: space-between;
            padding: 0 24px; position: fixed; top: 0; left: 220px; right: 0; z-index: 999;
            box-shadow: 0 2px 12px rgba(84,126,158,0.06);
        }
        .header-left { display: flex; align-items: center; gap: 14px; }
        .header-left h3 { font-size: 17px; font-weight: 700; color: var(--primary); }
        .header-left .breadcrumb-text { font-size: 13px; color: var(--text-secondary); }
        .header-right { display: flex; align-items: center; gap: 18px; }
        .admin-avatar-wrap { display: flex; align-items: center; gap: 10px; cursor: pointer; padding: 6px 14px; border-radius: 20px; transition: all 0.25s; }
        .admin-avatar-wrap:hover { background: var(--accent-bg); }
        .admin-name { font-size: 13px; font-weight: 600; color: var(--text-primary); }
        .admin-role-badge { font-size: 10px; background: linear-gradient(135deg, var(--accent), var(--accent-light)); color: #fff; padding: 2px 10px; border-radius: 10px; font-weight: 600; }

        .admin-sidebar {
            width: 220px; height: 100vh; background: var(--sidebar-bg);
            position: fixed; left: 0; top: 0; z-index: 1000;
            display: flex; flex-direction: column; overflow-y: auto;
            box-shadow: 4px 0 20px rgba(61,98,128,0.15);
        }
        .sidebar-brand { padding: 22px 20px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.15); }
        .brand-logo { font-size: 26px; margin-bottom: 4px; }
        .brand-title { color: #fff; font-size: 16px; font-weight: 700; }
        .brand-subtitle { color: rgba(255,255,255,0.75); font-size: 11px; margin-top: 2px; }

        .sidebar-nav { padding: 16px 0; flex: 1; }
        .nav-section-title { color: rgba(255,255,255,0.45); font-size: 10px; text-transform: uppercase; letter-spacing: 2px; padding: 10px 22px 6px; font-weight: 600; }
        .nav-item { display: flex; align-items: center; gap: 12px; padding: 13px 22px; color: rgba(255,255,255,0.88); text-decoration: none; font-size: 14px; font-weight: 500; transition: all 0.2s; cursor: pointer; position: relative; }
        .nav-item:hover, .nav-item.active { background: var(--sidebar-hover); color: #fff; }
        .nav-item.active::before { content: ""; position: absolute; left: 0; top: 0; bottom: 0; width: 3px; background: var(--accent); border-radius: 0 3px 3px 0; }
        .nav-item i { width: 20px; text-align: center; font-size: 16px; }

        .sidebar-footer { padding: 16px 20px; border-top: 1px solid rgba(255,255,255,0.12); }
        .logout-btn { display: block; width: 100%; padding: 10px; background: rgba(216,108,123,0.85); color: #fff; border: none; border-radius: 10px; font-size: 13px; font-weight: 600; cursor: pointer; transition: all 0.25s; text-align: center; text-decoration: none; }
        .logout-btn:hover { background: var(--accent); transform: translateY(-1px); }
        .back-shop-link { display: block; text-align: center; color: rgba(255,255,255,0.65); font-size: 12px; margin-top: 10px; text-decoration: none; }
        .back-shop-link:hover { color: #fff; }

        .admin-content { margin-left: 220px; margin-top: 58px; height: calc(100vh - 58px); overflow-y: auto; overflow-x: hidden; }
        .menu-toggle { display: none; background: none; border: none; font-size: 20px; color: var(--primary); cursor: pointer; padding: 6px; }

        @media (max-width: 768px) {
            .admin-sidebar { transform: translateX(-100%); transition: transform 0.3s; z-index: 2000; }
            .admin-sidebar.show { transform: translateX(0); }
            .admin-header { left: 0; }
            .admin-content { margin-left: 0; }
            .menu-toggle { display: block !important; }
        }
        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-track { background: transparent; }
        ::-webkit-scrollbar-thumb { background: var(--primary-light); border-radius: 3px; }
        ::-webkit-scrollbar-thumb:hover { background: var(--primary); }
    </style>
</head>
<body>

<aside class="admin-sidebar" id="sidebar">
    <div class="sidebar-brand">
        <div class="brand-logo"><span class="glyphicon glyphicon-heart"></span></div>
        <div class="brand-title">Stella's Patisserie</div>
        <div class="brand-subtitle">管理中心</div>
    </div>
    <nav class="sidebar-nav">
        <div class="nav-section-title">📊 数据概览</div>
        <a class="nav-item active" data-page="dashboard" onclick="navigateTo('dashboard')">
            <i class="fa fa-dashboard"></i> 商业智能
        </a>
        <div class="nav-section-title">🛍 商品管理</div>
        <a class="nav-item" data-page="category" onclick="navigateTo('category')">
            <i class="fa fa-sitemap"></i> 商品类型管理
        </a>
        <a class="nav-item" data-page="goods" onclick="navigateTo('goods')">
            <i class="fa fa-cube"></i> 商品管理
        </a>
        <div class="nav-section-title">👥 用户运营</div>
        <a class="nav-item" data-page="users" onclick="navigateTo('users')">
            <i class="fa fa-users"></i> 消费者管理
        </a>
    </nav>
    <div class="sidebar-footer">
        <a class="back-shop-link" href="${pageContext.request.contextPath}/Patisserie">← 返回店铺首页</a>
        <a class="back-shop-link" href="${pageContext.request.contextPath}/welcome" style="color: rgba(255,255,255,0.85); font-weight: 600;">🏠 返回欢迎页</a>
        <a class="logout-btn" href="${pageContext.request.contextPath}/logout"><i class="fa fa-sign-out"></i> 安全退出</a>
    </div>
</aside>

<header class="admin-header">
    <div class="header-left">
        <button class="menu-toggle" onclick="toggleSidebar()"><i class="fa fa-bars"></i></button>
        <h3 id="pageTitle">商业智能仪表盘</h3>
        <span class="breadcrumb-text" id="breadcrumbText">Dashboard / Overview</span>
    </div>
    <div class="header-right">
        <div class="admin-avatar-wrap">
            <span class="admin-name">${sessionScope.user.username}</span>
            <span class="admin-role-badge">管理员</span>
        </div>
    </div>
</header>

<main class="admin-content" id="mainContent">
    <div style="display:flex;justify-content:center;align-items:center;height:400px;">
        <div style="text-align:center;color:#79aec1;">
            <i class="fa fa-spinner fa-spin" style="font-size:32px;"></i>
            <p style="margin-top:12px;">加载中...</p>
        </div>
    </div>
</main>

<script>
var ctx = '${pageContext.request.contextPath}';
window.ctx = ctx; // 暴露给子页面

var pageTitles = {
    'dashboard': { title: '商业智能仪表盘', breadcrumb: 'Dashboard / Overview' },
    'category':  { title: '商品类型管理', breadcrumb: '商品 / 类型树形结构' },
    'goods':     { title: '商品管理中心', breadcrumb: '商品 / 列表与编辑' },
    'users':     { title: '消费者管理', breadcrumb: '用户 / 账号管理' }
};

var servletMap = {
    'dashboard': '/adminDashboard',
    'category':  '/adminCategory',
    'goods':     '/adminGoods',
    'users':     '/adminUser'
};

var currentPage = '${not empty activePage ? activePage : "dashboard"}';

/** 侧边栏导航点击 */
function navigateTo(page) {
    currentPage = page;
    document.querySelectorAll('.nav-item').forEach(function(el){ el.classList.remove('active'); });
    var nav = document.querySelector('.nav-item[data-page="' + page + '"]');
    if (nav) nav.classList.add('active');

    var info = pageTitles[page] || pageTitles['dashboard'];
    document.getElementById('pageTitle').textContent = info.title;
    document.getElementById('breadcrumbText').textContent = info.breadcrumb;

    var url = ctx + (servletMap[page] || '/admin') + '?action=list';
    loadContent(url);
}

/** 子页面可调用的内容刷新函数 */
function loadPageContent(url) {
    loadContent(url);
}
window.loadPageContent = loadPageContent;

function loadContent(url) {
    var container = document.getElementById('mainContent');
    container.innerHTML = '<div style="display:flex;justify-content:center;align-items:center;height:400px;"><div style="text-align:center;color:#79aec1;"><i class="fa fa-spinner fa-spin" style="font-size:32px;"></i><p style="margin-top:12px;">加载中...</p></div></div>';

    fetch(url)
        .then(function(r){ return r.text(); })
        .then(function(html){
            container.innerHTML = html;
            var scripts = container.querySelectorAll('script');
            for (var i = 0; i < scripts.length; i++) {
                try { eval(scripts[i].textContent); } catch(e){ console.error('Script eval error:', e); }
            }
        })
        .catch(function(err){
            container.innerHTML = '<div style="text-align:center;padding:60px;color:#d86c7b;"><i class="fa fa-exclamation-triangle" style="font-size:36px;"></i><p style="margin-top:12px;">页面加载失败，请检查网络连接</p><p style="font-size:12px;color:#94a7b7;margin-top:4px;">URL: ' + url + '</p></div>';
        });
}

function toggleSidebar() {
    document.getElementById('sidebar').classList.toggle('show');
}

// 全局暴露 navigateTo 给子页面调用
window.navigateTo = navigateTo;
window.loadContent = loadContent;

// 解析 URL 参数确定初始页面，优先读取服务端设置的 activePage
window.onload = function() {
    var params = new URLSearchParams(window.location.search);
    var page = params.get('page') || currentPage;
    navigateTo(page);
};
</script>
</body>
</html>
