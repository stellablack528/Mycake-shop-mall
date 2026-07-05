<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单结账 - Stella's Patisserie</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: "PingFang SC", "Microsoft YaHei", "Helvetica Neue", sans-serif;
            background: linear-gradient(135deg, #faf5ef 0%, #f5ede2 40%, #fdf8f0 100%);
            color: #4a3b32;
            min-height: 100vh;
            padding: 40px 20px;
        }

        .wrapper {
            max-width: 1100px;
            margin: 0 auto;
            display: flex;
            gap: 30px;
            align-items: flex-start;
        }

        /* 左侧表单卡片 — 温暖棕色系 */
        .checkout-card {
            flex: 1.2;
            background: #fffff5;
            border-radius: 20px;
            padding: 36px 32px;
            box-shadow: 0 12px 30px rgba(100, 70, 40, 0.08);
            border: 1px solid #e8d8c8;
        }

        /* 右侧订单摘要 */
        .summary-card {
            flex: 0.8;
            background: #fffff5;
            border-radius: 20px;
            padding: 30px 28px;
            box-shadow: 0 12px 30px rgba(100, 70, 40, 0.08);
            border: 1px solid #e8d8c8;
            position: sticky;
            top: 20px;
        }

        h2 {
            color: #7a5a4a;
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 28px;
            padding-bottom: 14px;
            border-bottom: 2px solid #eeddcc;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        h2::before { content: ""; }

        .summary-card h3 {
            color: #7a5a4a;
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 2px solid #eeddcc;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .summary-card h3::before { content: ""; }

        .form-group { margin-bottom: 22px; }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #9b7b64;
            margin-bottom: 7px;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 12px 16px;
            border: 1.5px solid #e0cfbf;
            border-radius: 12px;
            font-size: 15px;
            color: #4a3b32;
            background: #fefcf7;
            transition: all 0.25s;
            outline: none;
        }
        .form-group input:focus, .form-group select:focus {
            border-color: #c4a27a;
            box-shadow: 0 0 0 3px rgba(165, 115, 70, 0.1);
            background: #fff;
        }
        .clickable-address { cursor: pointer; }
        .clickable-address:hover { background: #fdf3e8 !important; border-color: #c4a27a !important; }

        /* 支付方式 — 棕色卡片式 */
        .pay-methods { display: flex; gap: 12px; margin-top: 4px; }
        .pay-option {
            flex: 1; display: flex; flex-direction: column; align-items: center; gap: 8px;
            padding: 16px 10px; border: 2px solid #e0cfbf; border-radius: 14px;
            cursor: pointer; transition: all 0.3s; background: #fefcf7; text-align: center;
        }
        .pay-option:hover {
            border-color: #c4a27a; background: #fdf3e8;
            transform: translateY(-2px); box-shadow: 0 4px 12px rgba(100, 70, 40, 0.1);
        }
        .pay-option input[type="radio"] { display: none; }
        .pay-option:has(input:checked) {
            border-color: #b88b5a; background: #fdf0e2;
            box-shadow: 0 4px 16px rgba(100, 70, 40, 0.15); transform: translateY(-2px);
        }
        .pay-option:has(input:checked) .pay-name { color: #8b5a3c; font-weight: 700; }
        .pay-icon-img { width: 32px; height: 32px; object-fit: contain; }
        .pay-icon-emoji { font-size: 32px; line-height: 1; }
        .pay-name { font-size: 13px; color: #aa8a70; font-weight: 500; }

        .btn-submit {
            display: block; width: 100%; padding: 15px;
            background: linear-gradient(135deg, #b88b5a, #9a6e48);
            color: #fff; border: none; border-radius: 30px;
            font-size: 16px; font-weight: 700; cursor: pointer;
            letter-spacing: 1px; margin-top: 10px;
            transition: all 0.3s; box-shadow: 0 4px 15px rgba(120, 80, 50, 0.25);
        }
        .btn-submit:hover {
            background: linear-gradient(135deg, #a87a4a, #8a5e3a);
            box-shadow: 0 6px 20px rgba(120, 80, 50, 0.35); transform: translateY(-1px);
        }
        .btn-submit:disabled { background: #d4c0a8; box-shadow: none; cursor: not-allowed; transform: none; }

        .btn-loading { position: relative; pointer-events: none; opacity: 0.7; }
        .btn-loading::after {
            content: ""; display: inline-block; width: 16px; height: 16px;
            border: 2px solid #fff; border-top-color: transparent; border-radius: 50%;
            animation: spin 0.8s linear infinite; margin-left: 10px; vertical-align: middle;
        }
        @keyframes spin { to { transform: rotate(360deg); } }

        .error-tip {
            display: none; background: #fff5f0; border: 1px solid #f0cfc0; color: #c47a5a;
            padding: 12px 18px; border-radius: 12px; margin-bottom: 20px; font-size: 14px;
        }

        /* 订单摘要样式 */
        .order-item {
            display: flex; justify-content: space-between; align-items: center;
            padding: 12px 0; border-bottom: 1px dashed #eeddcc; font-size: 14px;
        }
        .order-item .item-name { color: #7a5a4a; }
        .order-item .item-subtotal { font-weight: 600; color: #9a6e48; }
        .empty-cart { text-align: center; padding: 40px 10px; color: #c4aa8e; }
        .empty-cart a {
            display: inline-block; margin-top: 12px; color: #b88b5a;
            text-decoration: none; font-weight: 600;
        }
        .empty-cart a:hover { text-decoration: underline; }

        .price-section { margin-top: 18px; padding-top: 14px; border-top: 1.5px solid #eeddcc; }
        .old-price {
            font-size: 13px; color: #c4aa8e; text-decoration: line-through;
            text-align: right; margin-bottom: 4px; display: none;
        }
        .final-price { text-align: right; font-size: 24px; font-weight: 800; color: #c4713a; }
        .final-price .currency { font-size: 16px; }

        /* 地址弹窗 — 棕色系风格 */
        .modal-mask {
            display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(60, 40, 25, 0.4); backdrop-filter: blur(4px);
            z-index: 1000; justify-content: center; align-items: center;
        }
        .modal-container {
            background: #fffff5; width: 460px; border-radius: 20px; padding: 28px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.15); animation: modalPop 0.3s ease;
        }
        @keyframes modalPop { from { transform: scale(0.95); opacity: 0; } to { transform: scale(1); opacity: 1; } }
        .modal-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 18px; }
        .modal-header h4 { margin: 0; color: #7a5a4a; font-size: 17px; }
        .btn-add-addr {
            background: #f0e2d4; color: #8a5e3a; text-decoration: none;
            padding: 7px 16px; border-radius: 20px; font-size: 13px; font-weight: 600; transition: 0.2s;
        }
        .btn-add-addr:hover { background: #e0c8b0; color: #5a3a22; text-decoration: none; }
        .close-modal {
            cursor: pointer; font-size: 24px; color: #c4aa8e; line-height: 1;
            transition: 0.2s; position: absolute; top: 16px; right: 20px;
        }
        .close-modal:hover { color: #8a5e3a; }

        .address-option {
            padding: 14px 16px; border: 1.5px solid #e0cfbf; border-radius: 12px;
            margin-bottom: 10px; cursor: pointer; transition: all 0.25s; background: #fefcf7;
        }
        .address-option:hover {
            background: #fdf0e2; border-color: #c4a27a; transform: translateX(4px);
        }
        .badge-default {
            display: inline-block; background: linear-gradient(135deg, #d4946a, #c47a52);
            color: #fff; font-size: 11px; padding: 2px 7px; border-radius: 6px;
            margin-left: 6px; font-weight: 600; vertical-align: middle;
        }
        .empty-tip { text-align: center; color: #c4aa8e; padding: 30px 10px; font-size: 14px; }

        @media (max-width: 768px) {
            .wrapper { flex-direction: column; }
            .summary-card { position: static; }
            .pay-methods { flex-direction: column; }
            .pay-option { flex-direction: row; justify-content: center; gap: 10px; }
        }
    </style>
</head>
<body>

<div class="wrapper">
    <!-- ====== 左侧：配送信息 ====== -->
    <div class="checkout-card">
        <h2>填写配送信息</h2>

        <div class="error-tip" id="errorTip"></div>

        <form id="checkoutForm" onsubmit="return submitOrder(event)">
            <div class="form-group">
                <label for="username">收货人姓名</label>
                <input type="text" id="username" name="username" placeholder="请输入收货人姓名" required>
            </div>

            <div class="form-group">
                <label for="phone">手机号码</label>
                <input type="text" id="phone" name="phone" placeholder="请输入11位手机号码" required maxlength="11" pattern="\d{11}">
            </div>

            <div class="form-group">
                <label for="address">详细收货地址</label>
                <input type="text" id="address" name="address" class="clickable-address" placeholder="📮 点击选择已有地址" readonly onclick="openAddressModal()" required>
            </div>

            <div class="form-group">
                <label for="coupon">使用优惠券</label>
                <select id="coupon" name="coupon" onchange="applyCoupon()">
                    <option value="0" data-discount="0">不使用优惠券</option>
                    <option value="5" data-discount="5">🎟️ 新客专享无门槛直减 — ￥5</option>
                    <option value="20" data-discount="20">🎟️ 本月会员特惠 — ￥20</option>
                </select>
            </div>

            <div class="form-group">
                <label>支付方式</label>
                <div class="pay-methods">
                    <label class="pay-option">
                        <input type="radio" name="payMethod" value="微信支付" checked>
                        <img src="${pageContext.request.contextPath}/res/images/微信支付.png" alt="微信支付" class="pay-icon-img">
                        <span class="pay-name">微信支付</span>
                    </label>
                    <label class="pay-option">
                        <input type="radio" name="payMethod" value="支付宝">
                        <img src="${pageContext.request.contextPath}/res/images/支付宝.png" alt="支付宝" class="pay-icon-img">
                        <span class="pay-name">支付宝</span>
                    </label>
                    <label class="pay-option">
                        <input type="radio" name="payMethod" value="账户余额">
                        <span class="pay-icon-emoji"><span class="glyphicon glyphicon-credit-card"></span></span>
                        <span class="pay-name">储值卡</span>
                    </label>
                </div>
            </div>

            <button type="submit" class="btn-submit" id="submitBtn">确认下单并支付</button>
        </form>
    </div>

    <!-- ====== 右侧：订单摘要 ====== -->
    <div class="summary-card">
        <h3>订单摘要</h3>

        <c:choose>
            <c:when test="${empty sessionScope.cart}">
                <div class="empty-cart">
                    <p><span class="glyphicon glyphicon-shopping-cart"></span> 购物车还没有甜品哦~</p>
                    <a href="${pageContext.request.contextPath}/shopping?action=show">返回购物车选购</a>
                </div>
            </c:when>
            <c:otherwise>
                <c:set var="checkoutTotal" value="0" />
                <c:set var="itemNames" value="" />
                <c:forEach items="${sessionScope.cart}" var="entry" varStatus="status">
                    <c:set var="item" value="${entry.value}" />
                    <c:set var="checkoutTotal" value="${checkoutTotal + item.subtotal}" />
                    <c:set var="itemNames" value="${itemNames}${status.first ? '' : ','}${item.name}" />
                    <div class="order-item">
                        <span class="item-name">${item.name} ×${item.count}</span>
                        <span class="item-subtotal">￥${item.subtotal}</span>
                    </div>
                </c:forEach>

                <div class="price-section">
                    <div class="old-price" id="oldPriceBox">
                        原价：<span id="oldPriceText">${checkoutTotal}</span>
                    </div>
                    <div class="final-price">
                        <span class="currency">￥</span><span id="finalPriceText">${checkoutTotal}</span>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- 地址弹窗 -->
<div id="addressModal" class="modal-mask" onclick="closeModalOutside(event)">
    <div class="modal-container">
        <div class="modal-header">
            <h4>选择收货地址</h4>
            <a href="${pageContext.request.contextPath}/address" class="btn-add-addr">＋ 添加新地址</a>
        </div>
        <span class="close-modal" onclick="closeAddressModal()">&times;</span>

        <div style="max-height:300px;overflow-y:auto;padding-right:4px;">
            <c:choose>
                <c:when test="${empty sessionScope.addressList}">
                    <div class="empty-tip">
                        📭 暂无保存的收货地址<br>
                        <span style="font-size:12px;">点击上方【添加新地址】进行创建</span>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach items="${sessionScope.addressList}" var="addr">
                        <div class="address-option" onclick="selectAddress('${addr.receiverName}', '${addr.receiverPhone}', '${addr.province}${addr.city}${addr.district}${addr.detailAddress}')">
                            <strong>${addr.receiverName}</strong> ${addr.receiverPhone}
                            <c:if test="${addr.isDefault == 1}"><span class="badge-default">默认</span></c:if>
                            <div style="font-size:13px;color:#aa8a70;margin-top:5px;">
                                    ${addr.province}${addr.city}${addr.district} ${addr.detailAddress}
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<%-- ============ 隐藏数据（供 JS 使用） ============ --%>
<input type="hidden" id="rawTotal" value="${not empty checkoutTotal ? checkoutTotal : 0}">
<input type="hidden" id="selectedNames" value="${itemNames}">

<script>
    // ====== 地址弹窗 ======
    function openAddressModal() { document.getElementById('addressModal').style.display = 'flex'; }
    function closeAddressModal() { document.getElementById('addressModal').style.display = 'none'; }
    function closeModalOutside(e) { if (e.target.id === 'addressModal') closeAddressModal(); }

    function selectAddress(name, phone, fullAddr) {
        document.getElementById('username').value = name;
        document.getElementById('phone').value = phone;
        document.getElementById('address').value = fullAddr;
        closeAddressModal();
    }

    // ====== 优惠券计算 ======
    function getFinalPrice() {
        var raw = parseFloat(document.getElementById('rawTotal').value) || 0;
        var sel = document.getElementById('coupon');
        var discount = parseFloat(sel.options[sel.selectedIndex].getAttribute('data-discount')) || 0;
        var final = raw - discount;
        return final < 0 ? 0 : final;
    }

    function applyCoupon() {
        var raw = parseFloat(document.getElementById('rawTotal').value) || 0;
        var sel = document.getElementById('coupon');
        var discount = parseFloat(sel.options[sel.selectedIndex].getAttribute('data-discount')) || 0;
        var final = raw - discount;
        if (final < 0) final = 0;

        if (discount > 0) {
            document.getElementById('oldPriceBox').style.display = 'block';
            document.getElementById('oldPriceText').innerText = raw.toFixed(2);
        } else {
            document.getElementById('oldPriceBox').style.display = 'none';
        }
        document.getElementById('finalPriceText').innerText = final.toFixed(2);
    }

    // ====== 下单提交 ======
    function submitOrder(e) {
        e.preventDefault();
        e.stopPropagation();

        var errTip = document.getElementById('errorTip');
        var btn = document.getElementById('submitBtn');

        var username = document.getElementById('username').value.trim();
        var phone = document.getElementById('phone').value.trim();
        var address = document.getElementById('address').value.trim();
        var selectedNames = document.getElementById('selectedNames').value;
        var payRadio = document.querySelector('input[name="payMethod"]:checked');
        var payMethod = payRadio ? payRadio.value : '微信支付';
        var totalPrice = getFinalPrice();

        // 校验
        if (!username || !phone || !address) {
            showError('请完整填写收货人姓名、手机号码和收货地址');
            return false;
        }
        if (!/^\d{11}$/.test(phone)) {
            showError('请输入正确的11位手机号码');
            return false;
        }
        if (!selectedNames) {
            showError('购物车为空，请先添加商品');
            return false;
        }

        errTip.style.display = 'none';
        btn.disabled = true;
        btn.classList.add('btn-loading');
        btn.innerHTML = '正在提交订单';

        var params = new URLSearchParams();
        params.append('payType', payMethod);
        params.append('totalPrice', totalPrice.toFixed(2));
        params.append('address', address);
        params.append('selectedNames', selectedNames);
        params.append('receiverName', username);
        params.append('receiverPhone', phone);

        fetch('${pageContext.request.contextPath}/order/create', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8' },
            body: params.toString()
        })
            .then(function(resp) {
                if (!resp.ok) throw new Error('服务器返回状态 ' + resp.status);
                return resp.json();
            })
            .then(function(data) {
                if (data.success) {
                    window.location.href = '${pageContext.request.contextPath}/order_success';
                } else {
                    showError(data.message || '订单提交失败，请稍后重试');
                    resetButton();
                }
            })
            .catch(function(err) {
                showError('网络异常或服务器错误，请稍后重试');
                console.error('Order submit error:', err);
                resetButton();
            });

        return false;
    }

    function showError(msg) {
        var el = document.getElementById('errorTip');
        el.style.display = 'block';
        el.textContent = msg;
    }

    function resetButton() {
        var btn = document.getElementById('submitBtn');
        btn.disabled = false;
        btn.classList.remove('btn-loading');
        btn.innerHTML = '确认下单并支付';
    }

    // ====== 自动回填默认地址 ======
    (function() {
        <c:if test="${not empty sessionScope.defaultAddress}">
        document.getElementById('username').value = '${sessionScope.defaultAddress.receiverName}';
        document.getElementById('phone').value = '${sessionScope.defaultAddress.receiverPhone}';
        document.getElementById('address').value = '${sessionScope.defaultAddress.province}${sessionScope.defaultAddress.city}${sessionScope.defaultAddress.district}${sessionScope.defaultAddress.detailAddress}';
        </c:if>
    })();
</script>
</body>
</html>