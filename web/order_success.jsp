<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>支付成功 - Stella's Patisserie</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            background: linear-gradient(160deg, #fdf6f0 0%, #f5ede2 30%, #faf5ef 60%, #fdf8f4 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: "PingFang SC", "Microsoft YaHei", "Helvetica Neue", sans-serif;
            padding: 30px;
        }

        /* 小票容器 — 复古精致风 */
        .receipt {
            position: relative;
            width: 420px;
            max-width: 100%;
            background: #fffffc;
            padding: 38px 32px 28px;
            border-radius: 4px;
            box-shadow:
                0 2px 6px rgba(140,98,57,0.06),
                0 8px 28px rgba(140,98,57,0.1),
                0 20px 50px rgba(140,98,57,0.08);
        }

        /* 顶部撕边锯齿 */
        .receipt::before {
            content: "";
            position: absolute;
            top: 0; left: 16px; right: 16px;
            height: 10px;
            background:
                repeating-linear-gradient(90deg, transparent, transparent 6px, #f5ede2 6px, #f5ede2 7px);
        }

        /* 店名 */
        .brand {
            text-align: center;
            margin-bottom: 8px;
            padding-top: 6px;
        }
        .brand h1 {
            font-size: 22px;
            font-weight: 800;
            color: #5d4037;
            letter-spacing: 2px;
        }
        .brand .tagline {
            font-size: 11px;
            color: #bcaaa4;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-top: 4px;
        }

        /* 成功标记 */
        .success-mark {
            text-align: center;
            margin: 18px 0 10px;
        }
        .success-mark .circle {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 52px;
            height: 52px;
            border-radius: 50%;
            background: linear-gradient(135deg, #66bb6a, #43a047);
            box-shadow: 0 4px 14px rgba(76,175,80,0.3);
            margin-bottom: 10px;
        }
        .success-mark .circle svg { width: 28px; height: 28px; }
        .success-mark .text {
            font-size: 17px;
            font-weight: 700;
            color: #2e7d32;
            letter-spacing: 1px;
        }

        /* 分割线 */
        .divider {
            border: none;
            border-top: 1.5px dashed #e0d0b8;
            margin: 16px 0;
        }
        .divider.double {
            border-top-style: double;
            border-top-width: 3px;
            border-color: #d7c4a8;
        }

        /* 信息行 */
        .info-row {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            padding: 6px 0;
            font-size: 13.5px;
            color: #555;
        }
        .info-row .label {
            color: #9e8c7e;
            flex-shrink: 0;
            margin-right: 16px;
        }
        .info-row .value {
            font-weight: 600;
            color: #4a3b32;
            text-align: right;
            word-break: break-all;
            line-height: 1.4;
        }
        .info-row .order-id {
            font-family: "SF Mono", "Consolas", "Monaco", monospace;
            font-size: 12px;
            color: #8c6239;
        }

        /* 金额突出 */
        .price-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            margin-top: 4px;
        }
        .price-row .label {
            font-size: 16px;
            font-weight: 700;
            color: #3e2723;
        }
        .price-row .value {
            font-size: 26px;
            font-weight: 800;
            color: #c62828;
        }

        /* 积分卡片 */
        .points-card {
            background: linear-gradient(135deg, #fff8e1, #fff3e0);
            border: 1.5px dashed #ffb74d;
            border-radius: 10px;
            padding: 14px 18px;
            text-align: center;
            margin: 18px 0;
        }
        .points-card .points-icon { font-size: 20px; margin-bottom: 4px; }
        .points-card .points-text { font-size: 14px; color: #5d4037; }
        .points-card .points-num { font-size: 22px; font-weight: 800; color: #e65100; }

        /* 按钮区 */
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 22px;
        }
        .btn {
            flex: 1;
            display: block;
            text-align: center;
            padding: 13px 0;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            text-decoration: none;
            letter-spacing: 0.5px;
            transition: all 0.3s;
            cursor: pointer;
        }
        .btn-primary {
            background: linear-gradient(135deg, #8c6239, #a0774a);
            color: #fff;
            box-shadow: 0 4px 14px rgba(140,98,57,0.3);
        }
        .btn-primary:hover {
            background: linear-gradient(135deg, #7a5530, #8c6239);
            box-shadow: 0 6px 20px rgba(140,98,57,0.4);
            transform: translateY(-1px);
            color: #fff;
            text-decoration: none;
        }
        .btn-outline {
            background: #fff;
            color: #8c6239;
            border: 1.5px solid #d7c4a8;
        }
        .btn-outline:hover {
            background: #fdf7f0;
            border-color: #8c6239;
            color: #5d4037;
            text-decoration: none;
        }

        /* 底章 */
        .stamp {
            text-align: center;
            margin-top: 20px;
            font-size: 10px;
            color: #d7ccc8;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        /* 蛋糕emoji装饰 */
        .cake-deco {
            text-align: center;
            font-size: 28px;
            margin-top: -6px;
            opacity: 0.7;
        }
    </style>
</head>
<body>

<div class="receipt">
    <!-- 店名 -->
    <div class="brand">
        <h1>STELLA'S PATISSERIE</h1>
        <p class="tagline">Handcrafted Desserts</p>
    </div>

    <!-- 成功标记 -->
    <div class="success-mark">
        <div class="circle">
            <svg viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="20 6 9 17 4 12"></polyline>
            </svg>
        </div>
        <p class="text">支付成功</p>
    </div>

    <hr class="divider double">

    <!-- 订单信息 -->
    <div class="info-row">
        <span class="label">订单编号</span>
        <span class="value order-id">${sessionScope.orderSuccess_orderId}</span>
    </div>
    <div class="info-row">
        <span class="label">支付方式</span>
        <span class="value">${sessionScope.orderSuccess_payMethod}</span>
    </div>
    <div class="info-row">
        <span class="label">收货人</span>
        <span class="value">${sessionScope.orderSuccess_receiverName}</span>
    </div>
    <div class="info-row">
        <span class="label">联系电话</span>
        <span class="value">${sessionScope.orderSuccess_receiverPhone}</span>
    </div>
    <div class="info-row">
        <span class="label">配送地址</span>
        <span class="value">${sessionScope.orderSuccess_receiverAddr}</span>
    </div>

    <hr class="divider">

    <!-- 实付金额 -->
    <div class="price-row">
        <span class="label">实付金额</span>
        <span class="value">￥${sessionScope.orderSuccess_finalPay}</span>
    </div>

    <!-- 积分 -->
    <div class="points-card">
        <div class="points-icon">🌟</div>
        <p class="points-text">本次消费累积</p>
        <p class="points-num">+${sessionScope.orderSuccess_earnedPoints}</p>
        <p class="points-text" style="font-size:12px;margin-top:2px;">臻选会员积分</p>
    </div>

    <p class="cake-deco"><span class="glyphicon glyphicon-heart" style="color:#d86c7b;"></span></p>

    <!-- 按钮区 -->
    <div class="btn-group">
        <a href="${pageContext.request.contextPath}/Patisserie" class="btn btn-outline">继续逛逛</a>
        <a href="${pageContext.request.contextPath}/Patisserie" class="btn btn-primary">返回主页</a>
    </div>

    <p class="stamp">Thank You · 感谢惠顾</p>
</div>

</body>
</html>
