<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人中心 - Stella's Patisserie</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/res/css/bootstrap.min.css">
    <style>
        body {
            font-family: 'PingFang SC', 'Segoe UI', 'Microsoft YaHei', sans-serif;
            background-color: #f2f7fb;
            color: #3b5266;
            padding-bottom: 60px;
        }
        :root {
            --primary: #558296;
            --primary-light: #79aec1;
            --accent: #d86c7b;
            --accent-light: #e89fa9;
            --bg-card: #ffffff;
            --border-color: #e1ecf2;
        }
        .page-header {
            border-bottom: 2px dashed #b9d2de !important;
            color: #558296 !important;
            margin-top: 30px;
            font-weight: 600;
        }
        .page-header small { color: #9ab4c2 !important; font-weight: normal; }

        /* ===== 导航栏 ===== */
        .navbar-default {
            background-color: #ffffff;
            border: none;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(84,126,158,0.05);
            margin-bottom: 30px;
            padding: 5px 10px;
        }
        .navbar-brand { font-weight: bold; color: #558296 !important; font-size: 18px; }
        .navbar-default .navbar-nav > li > a { color: #6992a5; transition: all 0.2s ease; }
        .navbar-default .navbar-nav > li > a:hover { color: #558296; background: #eaf3f8; border-radius: 8px; }
        .navbar-default .navbar-nav > .active > a {
            background: linear-gradient(135deg, #79aec1 0%, #558296 100%) !important;
            color: white !important;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(85,130,150,0.2);
        }
        .user-welcome-wrap {
            display: flex; align-items: center; gap: 8px; padding: 6px 0; cursor: pointer;
        }
        .user-welcome-wrap .mini-avatar {
            width: 28px; height: 28px; border-radius: 50%; border: 2px solid #e1ecf2;
            vertical-align: middle; object-fit: cover;
        }
        .user-welcome-wrap .welcome-text {
            color: #558296; font-size: 13px; font-weight: 500; margin-left: 5px;
        }
        .user-dropdown { position: relative; display: inline-block; }
        .user-dropdown-menu {
            display: none; position: absolute; right: 0; top: 100%; z-index: 999;
            background: #fff; border-radius: 10px; box-shadow: 0 8px 30px rgba(0,0,0,0.1);
            min-width: 140px; padding: 6px 0; margin-top: 4px;
        }
        .user-dropdown:hover .user-dropdown-menu { display: block; }
        .user-dropdown-menu a {
            display: block; padding: 8px 18px; color: #4a6d7c; font-size: 13px; text-decoration: none;
        }
        .user-dropdown-menu a:hover { background: #eaf3f8; color: #558296; }

        /* ===== 卡片 ===== */
        .profile-card {
            background: #ffffff; padding: 35px 25px; border-radius: 20px;
            box-shadow: 0 15px 35px rgba(84,126,158,0.06); margin-top: 10px;
            border: 1px solid rgba(255,255,255,0.8); transition: transform 0.3s ease;
        }
        .avatar-container { position: relative; display: inline-block; margin-bottom: 5px; }
        .user-avatar {
            width: 110px; height: 110px; border-radius: 50%; border: 4px solid #fafdfc;
            box-shadow: 0 8px 20px rgba(121,174,193,0.25); background: #fff; transition: all 0.3s ease;
            object-fit: cover;
        }
        .user-avatar:hover { transform: scale(1.03); }
        .btn-change-avatar {
            font-size: 12px; color: #79aec1; display: block; margin: 8px auto 15px auto;
            text-decoration: none; cursor: pointer; font-weight: 500; transition: color 0.2s;
        }
        .btn-change-avatar:hover { color: #558296; text-decoration: none; }
        .badge-vip {
            background: linear-gradient(135deg, #e89fa9 0%, #d86c7b 100%); color: #fff;
            padding: 6px 16px; border-radius: 20px; font-size: 12px; cursor: pointer;
            display: inline-block; transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(216,108,123,0.25); border: none;
        }
        .badge-vip:hover { transform: translateY(-2px); box-shadow: 0 6px 16px rgba(216,108,123,0.35); }

        /* 个人信息行 */
        .profile-info-text {
            color: #4a6d7c; text-align: left; padding: 10px 15px 0 15px;
            line-height: 2.4; font-size: 14px;
        }
        .profile-info-text a { text-decoration: none; font-weight: 600; }
        .info-edit-btn {
            font-size: 12px; color: #e89fa9; cursor: pointer; margin-left: 4px;
            font-weight: 600; border: none; background: none; padding: 0;
        }
        .info-edit-btn:hover { color: #d86c7b; text-decoration: underline; }

        /* 资产面板 */
        .asset-panel {
            border-radius: 16px !important; border: 1px solid #e1ecf2 !important;
            box-shadow: 0 4px 15px rgba(84,126,158,0.02) !important; overflow: hidden;
        }
        .asset-panel-heading {
            background-color: #fafdfc !important; color: #4a6d7c !important;
            font-weight: 600; border-bottom: 1px solid #e1ecf2 !important; padding: 12px 20px !important;
        }
        .asset-panel-body { background: #fafdfc; padding: 25px 15px !important; }
        .asset-value { font-size: 28px; font-weight: 800; margin: 8px 0 15px 0; }
        .btn-asset-action {
            background: #eaf3f8; color: #558296; border: 1px solid #b9d2de;
            border-radius: 20px; padding: 5px 18px; font-weight: 600; transition: all 0.2s;
        }
        .btn-asset-action:hover { background: #79aec1; color: white; border-color: #79aec1; }

        .section-sub-title {
            font-weight: bold; color: #4a6d7c; margin-top: 0; margin-bottom: 22px;
            border-left: 4px solid #79aec1; padding-left: 12px; font-size: 16px;
        }

        /* ===== 订单Tab样式 ===== */
        .order-tabs {
            display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 18px;
            border-bottom: 2px solid #e1ecf2; padding-bottom: 10px;
        }
        .order-tab {
            padding: 6px 14px; border-radius: 18px; font-size: 13px; cursor: pointer;
            border: 1px solid #cfdbe2; background: #fff; color: #6992a5; transition: all 0.2s;
            position: relative; font-weight: 500;
        }
        .order-tab:hover { background: #eaf3f8; color: #558296; }
        .order-tab.active {
            background: #558296; color: #fff; border-color: #558296;
            box-shadow: 0 3px 10px rgba(85,130,150,0.2);
        }

        /* 订单行 */
        .order-row {
            border: 1px solid #e1ecf2; border-radius: 12px; margin-bottom: 10px;
            overflow: hidden; transition: all 0.2s; background: #fff;
        }
        .order-row:hover { box-shadow: 0 4px 12px rgba(84,126,158,0.08); }
        .order-row-header {
            display: flex; align-items: center; justify-content: space-between;
            padding: 14px 18px; cursor: pointer; background: #fafdfc; transition: background 0.2s;
        }
        .order-row-header:hover { background: #eaf3f8; }
        .order-row-header .order-no { font-weight: bold; color: #558296; font-size: 13px; }
        .order-row-header .order-amount { color: #d86c7b; font-weight: bold; font-size: 14px; }
        .order-row-header .order-time { color: #9ab4c2; font-size: 12px; }
        .order-row-header .order-status-label {
            padding: 3px 10px; border-radius: 12px; font-size: 11px; font-weight: bold; color: #fff;
        }
        .order-row-header .expand-icon {
            color: #9ab4c2; font-size: 14px; transition: transform 0.3s;
        }
        .order-row-header.expanded .expand-icon { transform: rotate(180deg); }

        /* 订单详情展开区 */
        .order-row-detail {
            display: none; padding: 20px; border-top: 1px solid #e1ecf2; background: #fafdfc;
        }
        .detail-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; margin-bottom: 16px; }
        @media(max-width: 767px) { .detail-grid { grid-template-columns: 1fr; } }
        .detail-info-card {
            background: #fff; border-radius: 12px; padding: 14px 16px;
            border: 1px solid #e8f1f5; transition: all 0.2s;
        }
        .detail-info-card:hover { box-shadow: 0 3px 12px rgba(84,126,158,0.07); }
        .detail-info-card .card-label {
            font-size: 11px; color: #9ab4c2; text-transform: uppercase; letter-spacing: 1px;
            margin-bottom: 5px; font-weight: 600;
        }
        .detail-info-card .card-value { font-size: 14px; color: #3b5266; font-weight: 600; }
        .detail-info-card.card-highlight {
            background: linear-gradient(135deg, #fff5f7 0%, #fff 100%); border-color: #fde8ee;
            display: flex; align-items: center; justify-content: space-between;
        }
        .detail-info-card.card-highlight .card-value { color: #d86c7b; font-size: 20px; }
        .detail-info-card.card-address { grid-column: 1 / -1; background: linear-gradient(135deg, #f6fafd 0%, #fff 100%); border-color: #d4e5ed; }

        /* ===== 地址管理 ===== */
        .addr-card {
            border: 1px solid #e1ecf2; border-radius: 12px; padding: 15px 18px;
            margin-bottom: 12px; background: #fafdfc; position: relative; transition: all 0.2s;
        }
        .addr-card:hover { box-shadow: 0 4px 12px rgba(84,126,158,0.08); }
        .addr-card .addr-default-tag {
            position: absolute; top: 0; right: 0; background: #558296; color: #fff;
            font-size: 10px; padding: 2px 10px; border-radius: 0 12px 0 10px;
        }
        .addr-card .addr-name { font-weight: bold; color: #3b5266; font-size: 14px; }
        .addr-card .addr-phone { color: #6992a5; font-size: 13px; margin-left: 10px; }
        .addr-card .addr-detail { color: #6992a5; font-size: 13px; margin-top: 6px; }
        .addr-card .addr-actions { margin-top: 10px; display: flex; gap: 8px; }
        .addr-card .addr-actions a {
            font-size: 12px; color: #79aec1; cursor: pointer; text-decoration: none;
            border: 1px solid #cfdbe2; border-radius: 10px; padding: 2px 10px; transition: 0.2s;
        }
        .addr-card .addr-actions a:hover { background: #79aec1; color: #fff; border-color: #79aec1; }
        .addr-card .addr-actions a.addr-del { color: #d86c7b; border-color: #f0c5ca; }
        .addr-card .addr-actions a.addr-del:hover { background: #d86c7b; color: #fff; border-color: #d86c7b; }

        /* 模态弹窗美化 */
        .modal-content {
            border-radius: 20px !important; border: none !important;
            box-shadow: 0 15px 45px rgba(43,67,84,0.15) !important;
        }
        .modal-header { border-bottom: 1px dashed #e1ecf2 !important; padding: 20px !important; }
        .modal-footer { border-top: none !important; padding: 15px 20px 25px 20px !important; }
        .form-control { border-radius: 8px; border-color: #cfdbe2; }
        .form-control:focus { border-color: #79aec1; box-shadow: 0 0 0 3px rgba(121,174,193,0.15); }

        .recharge-btn {
            margin-bottom: 10px; border-radius: 10px !important; padding: 12px !important;
            border: 1px solid #cfdbe2 !important; background: #fafdfc !important;
            transition: all 0.2s ease !important; color: #3b5266 !important; width: 100%; text-align: center;
        }
        .recharge-btn:hover, .recharge-btn.active { border-color: #79aec1 !important; background: #eaf3f8 !important; color: #558296 !important; font-weight: bold; }

        /* 右栏Tab导航 */
        .content-tabs {
            display: flex; gap: 4px; margin-bottom: 20px; border-bottom: 2px solid #e1ecf2;
        }
        .content-tab {
            padding: 10px 20px; cursor: pointer; font-size: 14px; color: #6992a5;
            border-bottom: 3px solid transparent; transition: all 0.2s; font-weight: 500;
        }
        .content-tab:hover { color: #558296; }
        .content-tab.active { color: #558296; border-bottom-color: #558296; font-weight: bold; }
        .tab-panel { display: none; }
        .tab-panel.active { display: block; }

        .avatar-group-title {
            font-size: 12px; color: #558296; font-weight: bold; margin: 15px 0 8px 6px;
            text-align: left; border-left: 3px solid #79aec1; padding-left: 8px;
        }
        .avatar-row-box {
            display: flex; justify-content: center; flex-wrap: wrap; gap: 4px;
            padding: 8px 6px; background: #fafdfc; border-radius: 14px;
            border: 1px solid #e8f1f5; margin-bottom: 4px;
        }
        .avatar-option-img {
            width: 70px; height: 70px; border-radius: 50%; border: 2px solid #e1ecf2;
            cursor: pointer; transition: all 0.25s; padding: 3px; background: #fff;
            object-fit: cover;
        }
        .avatar-option-img:hover, .avatar-option-img.active { border-color: #e89fa9; transform: scale(1.1); background: #fff5f7; box-shadow: 0 4px 14px rgba(232,159,169,0.25); }
    </style>
</head>
<body>

<div class="container">
        <h2 class="page-header">
            个人中心 <small>Stella's Patisserie</small>
        </h2>

    <nav class="navbar navbar-default" role="navigation">
        <div class="navbar-header">
            <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#nav">
                <span class="icon-bar"></span><span class="icon-bar"></span><span class="icon-bar"></span>
            </button>
            <a class="navbar-brand" href="${pageContext.request.contextPath}/Patisserie">Stella's Cake</a>
        </div>
        <div class="collapse navbar-collapse" id="nav">
            <ul class="nav navbar-nav">
                <li><a href="${pageContext.request.contextPath}/Patisserie">主页</a></li>
                <li><a href="${pageContext.request.contextPath}/Patisserie">所有甜点</a></li>
            </ul>
            <ul class="nav navbar-nav navbar-right" style="margin-right: 10px;">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="user-dropdown" style="padding-top:8px;">
                            <div class="user-welcome-wrap">
                                <img id="navAvatar"
                                     src="${not empty sessionScope.user.avatar ? sessionScope.user.avatar : 'data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%270 0 100 100%27%3E%3Ccircle cx=%2750%27 cy=%2750%27 r=%2750%27 fill=%27%2379aec1%27/%3E%3Ctext x=%2750%27 y=%2765%27 text-anchor=%27middle%27 font-size=%2742%27 fill=%27white%27%3ES%3C/text%3E%3C/svg%3E'}"
                                     class="mini-avatar" alt=""
                                     onerror="this.onerror=null;this.src=avatarFallback('${sessionScope.user.username}')">
                                <span class="welcome-text">${sessionScope.user.username}</span>
                                <span class="caret" style="color:#9ab4c2;"></span>
                            </div>
                            <div class="user-dropdown-menu">
                                <a href="${pageContext.request.contextPath}/profile"><span class="glyphicon glyphicon-user"></span> 个人中心</a>
                                <a href="${pageContext.request.contextPath}/logout" style="color:#d86c7b;"><span class="glyphicon glyphicon-log-out"></span> 退出登录</a>
                            </div>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="login" style="color: #79aec1;"><span class="glyphicon glyphicon-ice-lolly-tasted"></span> 登 录</a></li>
                        <li><a href="reg" style="color: #6992a5;"><span class="glyphicon glyphicon-plus"></span> 新客注册</a></li>
                    </c:otherwise>
                </c:choose>
                <li>
                    <a href="${pageContext.request.contextPath}/shopping" style="color: #558296;">
                        <span class="glyphicon glyphicon-shopping-cart"></span> 购物车
                    </a>
                </li>
            </ul>
        </div>
    </nav>

    <div class="row">
        <div class="col-md-4">
            <div class="profile-card text-center">
                <div class="avatar-container">
                    <c:choose>
                        <c:when test="${not empty sessionScope.user.avatar}">
                            <img id="mainAvatar" src="${sessionScope.user.avatar}" class="user-avatar" alt="头像"
                                 onerror="this.onerror=null;this.src=avatarFallback('${sessionScope.user.username}')">
                        </c:when>
                        <c:otherwise>
                            <img id="mainAvatar" class="user-avatar" alt="头像"
                                 src="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Cdefs%3E%3ClinearGradient id='g' x1='0%25' y1='0%25' x2='100%25' y2='100%25'%3E%3Cstop offset='0%25' style='stop-color:%2379aec1'/%3E%3Cstop offset='100%25' style='stop-color:%23558296'/%3E%3C/linearGradient%3E%3C/defs%3E%3Ccircle cx='50' cy='50' r='50' fill='url(%23g)'/%3E%3Ctext x='50' y='65' text-anchor='middle' font-family='Arial,sans-serif' font-size='42' font-weight='bold' fill='white'%3E${fn:toUpperCase(fn:substring(sessionScope.user.username,0,1))}%3C/text%3E%3C/svg%3E">
                        </c:otherwise>
                    </c:choose>
                </div>
                <button type="button" id="btnChangeAvatar" class="btn-change-avatar" onclick="$('#avatarModal').modal('show')" style="background:none;border:none;cursor:pointer;font-size:13px;color:#9ab4c2;">
                    <span class="glyphicon glyphicon-refresh"></span> 更换随心头像
                </button>

                <h3 style="font-weight: bold; margin-top: 5px; color: #3b5266;">${sessionScope.user.username}</h3>
                <p style="margin-bottom: 18px;">
                    <span class="badge-vip" data-toggle="modal" data-target="#vipInfoModal">
                        <span class="glyphicon glyphicon-queen"></span> ${not empty sessionScope.user.memberLevel ? sessionScope.user.memberLevel : '标准黄金会员'}
                    </span>
                </p>
                <hr style="margin: 15px 0; border-top: 1px solid #e1ecf2;">

                <div class="profile-info-text">
                    <span class="glyphicon glyphicon-envelope" style="color:#79aec1;"></span> <strong>邮箱：</strong>
                    <span id="displayEmail">${not empty sessionScope.user.email ? sessionScope.user.email : '未绑定'}</span>
                    <button class="info-edit-btn" onclick="$('#editEmailModal').modal('show')">[修改]</button><br>

                    <span class="glyphicon glyphicon-phone" style="color:#79aec1;"></span> <strong>电话：</strong>
                    <span id="displayPhone">${not empty sessionScope.user.phone ? sessionScope.user.phone : '未绑定'}</span>
                    <button class="info-edit-btn" onclick="$('#editPhoneModal').modal('show')">[修改]</button><br>

                    <span class="glyphicon glyphicon-user" style="color:#79aec1;"></span> <strong>性别：</strong>
                    <span id="displayGender">
                        <c:choose>
                            <c:when test="${sessionScope.user.gender eq '1'}">男</c:when>
                            <c:when test="${sessionScope.user.gender eq '2'}">女</c:when>
                            <c:otherwise>保密</c:otherwise>
                        </c:choose>
                    </span>
                    <button class="info-edit-btn" onclick="$('#editGenderModal').modal('show')">[修改]</button><br>

                    <span class="glyphicon glyphicon-gift" style="color:#e89fa9;"></span> <strong>生日：</strong>
                    <span id="displayBirthday">${not empty sessionScope.user.birthday ? sessionScope.user.birthday : '未设置'}</span>
                    <button class="info-edit-btn" onclick="$('#birthdayModal').modal('show')">[修改]</button><br>

                    <span class="glyphicon glyphicon-time" style="color:#79aec1;"></span> <strong>注册时间：</strong> ${sessionScope.user.createTime}<br>

                    <span class="glyphicon glyphicon-lock" style="color:#e89fa9;"></span> <strong>密码：</strong> ******
                    <button class="info-edit-btn" onclick="$('#changePwdModal').modal('show')">[修改]</button><br>

                    <span class="glyphicon glyphicon-map-marker" style="color:#79aec1;"></span> <strong>我的地址：</strong>
                    <span>${not empty sessionScope.defaultAddress ? sessionScope.defaultAddress.detailAddress : ''}</span>
                    <button class="info-edit-btn" onclick="switchToTab('tab-address')">[管理]</button>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="profile-card">
                <div class="content-tabs">
                    <div class="content-tab active" data-tab="tab-asset"><span class="glyphicon glyphicon-piggy-bank"></span> 我的资产</div>
                    <div class="content-tab" data-tab="tab-order"><span class="glyphicon glyphicon-inbox"></span> 我的订单</div>
                    <div class="content-tab" data-tab="tab-address"><span class="glyphicon glyphicon-map-marker"></span> 收货地址</div>
                </div>

                <div class="tab-panel active" id="tab-asset">
                    <div class="panel panel-default asset-panel">
                        <div class="panel-heading asset-panel-heading">
                            <span class="glyphicon glyphicon-piggy-bank" style="color: #79aec1;"></span> 我的资产中心
                        </div>
                        <div class="panel-body text-center asset-panel-body">
                            <div class="row">
                                <div class="col-xs-6" style="border-right: 1px solid #e1ecf2;">
                                    <h5 style="color: #6992a5; font-weight: 500;"><span class="glyphicon glyphicon-credit-card"></span> 账户可用余额</h5>
                                    <p class="asset-value" style="color: #3b5266;">￥${not empty sessionScope.user.balance ? sessionScope.user.balance : '0.00'}</p>
                                    <button class="btn btn-xs btn-asset-action" data-toggle="modal" data-target="#rechargeModal">
                                        <span class="glyphicon glyphicon-plus"></span> 立即储值
                                    </button>
                                </div>
                                <div class="col-xs-6">
                                    <h5 style="color: #6992a5; font-weight: 500;"><span class="glyphicon glyphicon-gift"></span> 可用会员积分</h5>
                                    <p class="asset-value" style="color: #79aec1;">${not empty sessionScope.user.points ? sessionScope.user.points : '0'} <small style="font-size: 14px; color:#79aec1; font-weight: bold;">分</small></p>
                                    <button class="btn btn-xs btn-asset-action" data-toggle="modal" data-target="#pointsModal">
                                        <span class="glyphicon glyphicon-tags"></span> 积分兑换
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="tab-panel" id="tab-order">
                    <div class="order-tabs" id="orderTabs">
                        <span class="order-tab active" data-status="all">全部</span>
                        <span class="order-tab" data-status="未支付">未支付</span>
                        <span class="order-tab" data-status="已支付">已支付</span>
                        <span class="order-tab" data-status="未发货">未发货</span>
                        <span class="order-tab" data-status="已发货">已发货</span>
                        <span class="order-tab" data-status="已完成">已完成</span>
                    </div>

                    <div id="orderList">
                        <c:forEach items="${requestScope.userOrders}" var="ord">
                            <c:set var="statusText" value="${ord.status}" />
                            <c:if test="${ord.status eq '1'}"><c:set var="statusText" value="未支付"/></c:if>
                            <c:if test="${ord.status eq '2'}"><c:set var="statusText" value="已支付"/></c:if>
                            <c:if test="${ord.status eq '5'}"><c:set var="statusText" value="未发货"/></c:if>
                            <c:if test="${ord.status eq '6'}"><c:set var="statusText" value="已发货"/></c:if>
                            <c:if test="${ord.status eq '7'}"><c:set var="statusText" value="已完成"/></c:if>

                            <c:set var="statusColor" value="#829cb0"/>
                            <c:if test="${statusText eq '未支付'}"><c:set var="statusColor" value="#f0ad4e"/></c:if>
                            <c:if test="${statusText eq '已支付'}"><c:set var="statusColor" value="#79aec1"/></c:if>
                            <c:if test="${statusText eq '未发货'}"><c:set var="statusColor" value="#e89fa9"/></c:if>
                            <c:if test="${statusText eq '已发货'}"><c:set var="statusColor" value="#5cb85c"/></c:if>
                            <c:if test="${statusText eq '已完成'}"><c:set var="statusColor" value="#558296"/></c:if>

                            <div class="order-row" data-status="${statusText}">
                                <div class="order-row-header" onclick="toggleOrderDetail(this)">
                                    <div>
                                        <span class="order-no">#${not empty ord.orderId ? ord.orderId : ord.id}</span>
                                        <span class="order-time" style="margin-left:12px;">${ord.createTime}</span>
                                    </div>
                                    <div style="display:flex;align-items:center;gap:12px;">
                                        <span class="order-amount">￥${ord.totalPrice}</span>
                                        <span class="order-status-label" style="background:${statusColor};">${statusText}</span>
                                        <span class="expand-icon glyphicon glyphicon-chevron-down"></span>
                                    </div>
                                </div>
                                <div class="order-row-detail">
                                    <div class="detail-grid">
                                        <div class="detail-info-card">
                                            <div class="card-label"><span class="glyphicon glyphicon-list-alt"></span> 订单编号</div>
                                            <div class="card-value">#${not empty ord.orderId ? ord.orderId : ord.id}</div>
                                        </div>
                                        <div class="detail-info-card">
                                            <div class="card-label"><span class="glyphicon glyphicon-time"></span> 下单时间</div>
                                            <div class="card-value">${ord.createTime}</div>
                                        </div>
                                        <div class="detail-info-card">
                                            <div class="card-label"><span class="glyphicon glyphicon-credit-card"></span> 支付方式</div>
                                            <div class="card-value">${not empty ord.payType ? ord.payType : '余额支付'}</div>
                                        </div>
                                        <div class="detail-info-card card-highlight">
                                            <div>
                                                <div class="card-label">实付金额</div>
                                                <div class="card-value">￥${ord.totalPrice}</div>
                                            </div>
                                            <span class="glyphicon glyphicon-heart" style="font-size:24px; color:#d86c7b;"></span>
                                        </div>
                                        <div class="detail-info-card card-address">
                                            <div class="card-label"><span class="glyphicon glyphicon-map-marker"></span> 收货详情</div>
                                            <div class="card-value">${not empty ord.address ? ord.address : '使用默认注册地址发货'}</div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>

                        <c:if test="${empty requestScope.userOrders}">
                            <div class="text-center" style="padding: 40px 0; color: #9ab4c2;">
                                <p><span class="glyphicon glyphicon-folder-open" style="font-size: 28px;"></span></p>
                                <p style="font-size: 13px;">还没有在这里订购过小甜品哦~</p>
                            </div>
                        </c:if>
                    </div>
                </div>

                <div class="tab-panel" id="tab-address">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px;">
                        <h4 class="section-sub-title" style="margin-bottom: 0;">我的收货地址</h4>
                        <button class="btn btn-sm btn-asset-action" style="padding: 4px 14px; font-size: 12px;" onclick="window.location.href='${pageContext.request.contextPath}/address'">
                            <span class="glyphicon glyphicon-plus"></span> 新增地址
                        </button>
                    </div>

                    <div id="addressList">
                        <c:forEach items="${sessionScope.addressList}" var="addr">
                            <div class="addr-card">
                                <c:if var="isDefault" test="${addr.isDefault == 1 || addr.id == sessionScope.defaultAddress.id}">
                                    <span class="addr-default-tag">默认地址</span>
                                </c:if>
                                <span class="addr-name">${addr.consignee}</span>
                                <span class="addr-phone">${addr.phone}</span>
                                <div class="addr-detail">${addr.province} ${addr.city} ${addr.district} ${addr.detailAddress}</div>
                                <div class="addr-actions">
                                    <a href="javascript:void(0);" onclick="deleteAddress(${addr.id})" class="addr-del">删除</a>
                                </div>
                            </div>
                        </c:forEach>

                        <c:if test="${empty sessionScope.addressList}">
                            <div class="addr-card text-center" style="padding: 30px; color: #9ab4c2;">
                                <span class="glyphicon glyphicon-map-marker" style="font-size:24px; margin-bottom:8px;"></span>
                                <p style="font-size:13px; margin:0;">暂无保存的收货地址，点击右上方按钮添加一个吧！</p>
                            </div>
                        </c:if>
                    </div>
                </div>

            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="editEmailModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <form action="${pageContext.request.contextPath}/profile" method="post" class="modal-content">
            <input type="hidden" name="action" value="updateEmail">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--primary); font-weight:600;">修改绑定邮箱</h4>
            </div>
            <div class="modal-body">
                <div class="form-group">
                    <label style="font-size:12px; color:#6992a5;">新邮箱地址</label>
                    <input type="email" name="email" class="form-control" required placeholder="example@mail.com" value="${sessionScope.user.email}">
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">取消</button>
                <button type="submit" class="btn btn-sm" style="background:var(--primary); color:#fff;">确认保存</button>
            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="editPhoneModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <form action="${pageContext.request.contextPath}/profile" method="post" class="modal-content">
            <input type="hidden" name="action" value="updatePhone">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--primary); font-weight:600;">修改电话号码</h4>
            </div>
            <div class="modal-body">
                <div class="form-group">
                    <label style="font-size:12px; color:#6992a5;">新手机号</label>
                    <input type="text" name="phone" class="form-control" required pattern="^1[3-9]\d{9}$" placeholder="输入11位手机号" value="${sessionScope.user.phone}">
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">取消</button>
                <button type="submit" class="btn btn-sm" style="background:var(--primary); color:#fff;">确认保存</button>
            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="editGenderModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <form action="${pageContext.request.contextPath}/profile" method="post" class="modal-content">
            <input type="hidden" name="action" value="updateGender">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--primary); font-weight:600;">设置性别偏好</h4>
            </div>
            <div class="modal-body text-center" style="padding: 25px;">
                <label class="radio-inline">
                    <input type="radio" name="gender" value="1" ${sessionScope.user.gender eq '1' ? 'checked':''}> 男生
                </label>
                <label class="radio-inline" style="margin-left: 30px;">
                    <input type="radio" name="gender" value="2" ${sessionScope.user.gender eq '2' ? 'checked':''}> 女生
                </label>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">取消</button>
                <button type="submit" class="btn btn-sm" style="background:var(--primary); color:#fff;">保存修改</button>
            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="birthdayModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <form action="${pageContext.request.contextPath}/profile" method="post" class="modal-content">
            <input type="hidden" name="action" value="updateBirthday">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--primary); font-weight:600;">设置我的生日</h4>
            </div>
            <div class="modal-body">
                <div class="form-group">
                    <label style="font-size:12px; color:#6992a5;">生日日期</label>
                    <input type="date" name="birthday" class="form-control" required value="${sessionScope.user.birthday}">
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">取消</button>
                <button type="submit" class="btn btn-sm" style="background:var(--primary); color:#fff;">确认保存</button>
            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="changePwdModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <form action="${pageContext.request.contextPath}/profile" method="post" class="modal-content">
            <input type="hidden" name="action" value="updatePassword">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--accent); font-weight:600;">修改账户密码</h4>
            </div>
            <div class="modal-body">
                <div class="form-group">
                    <label style="font-size:12px;">原密码</label>
                    <input type="password" name="oldPwd" class="form-control" required placeholder="请输入旧密码">
                </div>
                <div class="form-group">
                    <label style="font-size:12px;">新密码</label>
                    <input type="password" name="newPwd" class="form-control" required placeholder="请输入新密码">
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">取消</button>
                <button type="submit" class="btn btn-sm" style="background:var(--accent); color:#fff;">确认重置</button>
            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="rechargeModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <form action="${pageContext.request.contextPath}/profile" method="post" class="modal-content">
            <input type="hidden" name="action" value="recharge">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--primary); font-weight:600;">账户快捷储值</h4>
            </div>
            <div class="modal-body">
                <div class="row" style="margin-bottom: 10px;">
                    <div class="col-xs-6"><div class="recharge-btn active" data-amount="50">￥50</div></div>
                    <div class="col-xs-6"><div class="recharge-btn" data-amount="100">￥100</div></div>
                    <div class="col-xs-6"><div class="recharge-btn" data-amount="200">￥200</div></div>
                    <div class="col-xs-6"><div class="recharge-btn" data-amount="500">￥500</div></div>
                </div>
                <input type="hidden" id="rechargeAmount" name="amount" value="50">
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">再想想</button>
                <button type="submit" class="btn btn-sm" style="background:var(--primary); color:#fff;">立即支付</button>
            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="pointsModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--primary); font-weight:600;">积分好礼兑换</h4>
            </div>
            <div class="modal-body text-center" style="padding: 20px 15px;">
                <p style="font-size:13px; color:#4a6d7c;">当前可用积分：<b>${not empty sessionScope.user.points ? sessionScope.user.points : 0}</b> 分</p>
                <hr style="margin:10px 0;">
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:10px;">
                    <span style="font-size:12px;"><span class="glyphicon glyphicon-gift"></span> ￥5 无门槛甜品券</span>
                    <button class="btn btn-xs btn-danger" onclick="alert('兑换成功！券已发放到您的账户')">100 积分</button>
                </div>
                <div style="display:flex; justify-content:space-between; align-items:center;">
                    <span style="font-size:12px;"><span class="glyphicon glyphicon-gift"></span> 精致小马卡龙单只</span>
                    <button class="btn btn-xs btn-danger" onclick="alert('积分不足或暂未开放线下领取')">300 积分</button>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">关闭</button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="vipInfoModal" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--accent); font-weight:600;"><span class="glyphicon glyphicon-queen"></span> Stella's 会员尊享特权</h4>
            </div>
            <div class="modal-body" style="line-height: 1.8; color:#4a6d7c;">
                <h5><b>标准黄金会员权益：</b></h5>
                <ul>
                    <li>每一笔线上订单均可获得 1:1 的专属会员购物积分。</li>
                    <li>独享生日前夕优先派单与精美烘焙贺卡赠送服务。</li>
                    <li>新品免费试吃名额的优先抽取权限。</li>
                </ul>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">知道啦</button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="avatarModal" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <form action="${pageContext.request.contextPath}/profile" method="post" class="modal-content">
            <input type="hidden" name="action" value="updateAvatar">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--primary); font-weight:600;">更换随心头像</h4>
            </div>
            <div class="modal-body text-center">
                <p style="font-size:12px; color:#9ab4c2; margin-bottom:15px; text-align: left; padding-left: 6px;">
                    <span class="glyphicon glyphicon-info-sign"></span> 点击选择一款你喜欢的预设头像：
                </p>

                <div class="avatar-group-title"><span class="glyphicon glyphicon-globe"></span> 勇敢冒险家系列</div>
                <div class="avatar-row-box">
                    <img class="avatar-option-img" src="https://api.dicebear.com/7.x/adventurer/svg?seed=Felix" data-src="https://api.dicebear.com/7.x/adventurer/svg?seed=Felix" alt="无畏探险家">
                    <img class="avatar-option-img" src="https://api.dicebear.com/7.x/adventurer/svg?seed=Aria" data-src="https://api.dicebear.com/7.x/adventurer/svg?seed=Aria" alt="神秘游侠">
                    <img class="avatar-option-img" src="https://api.dicebear.com/7.x/adventurer/svg?seed=Leo" data-src="https://api.dicebear.com/7.x/adventurer/svg?seed=Leo" alt="星际领航员">
                </div>

                <div class="avatar-group-title"><span class="glyphicon glyphicon-heart"></span> 可爱萌趣水果系列</div>
                <div class="avatar-row-box">
                    <img class="avatar-option-img" src="${pageContext.request.contextPath}/static/images/avatar_fruit_strawberry.svg" data-src="/static/images/avatar_fruit_strawberry.svg" alt="草莓甜心">
                    <img class="avatar-option-img" src="${pageContext.request.contextPath}/static/images/avatar_fruit_peach.svg" data-src="/static/images/avatar_fruit_peach.svg" alt="水蜜桃子">
                    <img class="avatar-option-img" src="${pageContext.request.contextPath}/static/images/avatar_fruit_avocado.svg" data-src="/static/images/avatar_fruit_avocado.svg" alt="开心牛油果">
                </div>

                <input type="hidden" id="selectedAvatarPath" name="avatarPath" value="">
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">取消</button>
                <button type="submit" class="btn btn-sm" style="background:var(--primary); color:#fff;">替换头像</button>
            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="addAddressModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <form action="${pageContext.request.contextPath}/profile" method="post" class="modal-content">
            <input type="hidden" name="action" value="addAddress">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title" style="color:var(--primary); font-weight:600;">新增收货地址</h4>
            </div>
            <div class="modal-body">
                <div class="form-group">
                    <label style="font-size:12px;">收货人姓名</label>
                    <input type="text" name="consignee" class="form-control input-sm" required>
                </div>
                <div class="form-group">
                    <label style="font-size:12px;">联系电话</label>
                    <input type="text" name="phone" class="form-control input-sm" required pattern="^1[3-9]\d{9}$">
                </div>
                <div class="form-group">
                    <label style="font-size:12px;">省市区省份</label>
                    <input type="text" name="region" class="form-control input-sm" placeholder="例如：广东省广州市天河区" required>
                </div>
                <div class="form-group">
                    <label style="font-size:12px;">详细地址</label>
                    <input type="text" name="detail" class="form-control input-sm" placeholder="路名、门牌号等" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">取消</button>
                <button type="submit" class="btn btn-sm" style="background:var(--primary); color:#fff;">确认保存</button>
            </div>
        </form>
    </div>
</div>


<script src="${pageContext.request.contextPath}/res/js/jquery-2.1.1.min.js"></script>
<script src="${pageContext.request.contextPath}/res/js/bootstrap.min.js"></script>

<script>
    $(document).ready(function() {

        // ====== [交互1] 右侧大 Tab 面板切换 ======
        $('.content-tab').on('click', function() {
            var targetTab = $(this).data('tab');

            // 切换头状态
            $('.content-tab').removeClass('active');
            $(this).addClass('active');

            // 切换下方卡片显示
            $('.tab-panel').removeClass('active');
            $('#' + targetTab).addClass('active');
        });

        // ====== [交互2] 订单列表内部状态条件过滤 ======
        $('.order-tab').on('click', function() {
            var status = $(this).data('status');

            $('.order-tab').removeClass('active');
            $(this).addClass('active');

            if (status === 'all') {
                $('.order-row').fadeIn(150);
            } else {
                $('.order-row').each(function() {
                    if ($(this).data('status') === status) {
                        $(this).fadeIn(150);
                    } else {
                        $(this).fadeOut(150);
                    }
                });
            }
        });

        // ====== [交互3] 储值金额方块按钮高亮点击切换 ======
        $('.recharge-btn').on('click', function() {
            $('.recharge-btn').removeClass('active');
            $(this).addClass('active');

            // 将选中的金额赋给隐藏域传给后台
            $('#rechargeAmount').val($(this).data('amount'));
        });

        // ====== [交互4] 系统预设头像选中特效 ======
        $('.avatar-option-img').on('click', function() {
            $('.avatar-option-img').removeClass('active');
            $(this).addClass('active');

            // 将选中的头像路径记录到隐藏输入框中
            $('#selectedAvatarPath').val($(this).data('src'));
        });
    });

    // ====== [交互5] 左栏个人卡片上的跨页一键跳转到地址栏功能 ======
    function switchToTab(tabId) {
        $('.content-tab[data-tab="' + tabId + '"]').click();
        $('html, body').animate({
            scrollTop: $('.content-tabs').offset().top - 15
        }, 300);
    }

    // ====== [交互6] 订单记录手风琴抽屉伸缩效果 ======
    function toggleOrderDetail(headerElement) {
        var $header = $(headerElement);
        var $detail = $header.next('.order-row-detail');

        $header.toggleClass('expanded');
        $detail.slideToggle(250);

        var $icon = $header.find('.expand-icon');
        if ($header.hasClass('expanded')) {
            $icon.removeClass('glyphicon-chevron-down').addClass('glyphicon-chevron-up');
        } else {
            $icon.removeClass('glyphicon-chevron-up').addClass('glyphicon-chevron-down');
        }
    }

    // ====== [交互7] 头像加载失败时的内联占位动态图库 ======
    function avatarFallback(username) {
        var firstChar = username ? username.charAt(0).toUpperCase() : 'S';
        return "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Ccircle cx='50' cy='50' r='50' fill='%2379aec1'/%3E%3Ctext x='50' y='65' text-anchor='middle' font-size='42' fill='white' font-family='Arial'%3E" + firstChar + "%3C/text%3E%3C/svg%3E";
    }

    // ====== [交互8] 模拟删除地址的前端调用 ======
    function deleteAddress(id) {
        if(confirm("确定要删除这个收货地址吗？")) {
            window.location.href = '${pageContext.request.contextPath}/profile?action=deleteAddress&id=' + id;
        }
    }
</script>
</body>
</html>