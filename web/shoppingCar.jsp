<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Stella's Patisserie - 购物车</title>
    <style>
        /* 全局轻盈海盐蓝背景 */
        body {
            font-family: 'PingFang SC', 'Segoe UI', 'Microsoft YaHei', sans-serif;
            background-color: #f2f7fb;
            color: #3b5266;
            margin: 0;
            padding: 40px 20px;
        }

        /* 核心卡片容器：增加毛玻璃悬浮感 */
        .container {
            max-width: 1050px;
            margin: 0 auto;
            background: #ffffff;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(84, 126, 158, 0.08);
        }

        /* 标题区美化 */
        h2 {
            color: #558296;
            border-bottom: 2px dashed #e1ecf2;
            padding-bottom: 15px;
            margin-top: 0;
            font-weight: 600;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 24px;
        }

        /* 返回按钮 */
        .btn-back {
            background-color: #f2f7fb;
            color: #558296;
            border: 1.5px solid #cfdbe2;
            padding: 7px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s ease;
            margin-bottom: 16px;
        }
        .btn-back:hover {
            background-color: #79aec1;
            color: white;
            border-color: #79aec1;
            text-decoration: none;
        }
        .btn-back svg {
            width: 15px;
            height: 15px;
            fill: currentColor;
        }

        /* 现代无边框表格设计 */
        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 15px;
            margin-top: 10px;
        }

        th {
            background-color: #eaf3f8;
            color: #6992a5;
            padding: 16px;
            text-align: left;
            font-weight: 600;
            font-size: 15px;
            letter-spacing: 1px;
        }
        th:first-child { border-radius: 12px 0 0 12px; }
        th:last-child { border-radius: 0 12px 12px 0; }

        td {
            padding: 20px 16px;
            background-color: #fafdfc;
            vertical-align: middle;
            border-top: 1px solid #f0f5f8;
            border-bottom: 1px solid #f0f5f8;
        }
        td:first-child { border-left: 1px solid #f0f5f8; border-radius: 12px 0 0 12px; }
        td:last-child { border-right: 1px solid #f0f5f8; border-radius: 0 12px 12px 0; }

        /* 复选框美化：使用强调色 */
        .cart-checkbox {
            transform: scale(1.4);
            accent-color: #79aec1;
            cursor: pointer;
            margin-right: 15px;
            vertical-align: middle;
        }

        .product-info {
            font-weight: 600;
            color: #4a6d7c;
            vertical-align: middle;
            font-size: 16px;
        }

        /* 输入框精细化 */
        .quantity-input {
            width: 55px;
            padding: 8px;
            text-align: center;
            border: 1px solid #cfdbe2;
            border-radius: 8px;
            color: #3b5266;
            font-weight: 600;
            outline: none;
            transition: all 0.3s;
        }
        .quantity-input:focus { border-color: #79aec1; box-shadow: 0 0 0 3px rgba(121, 174, 193, 0.2); }

        /* 统一按钮样式，加入悬浮动效 */
        .btn {
            padding: 8px 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
        }
        .btn:active { transform: scale(0.96); }

        /* 操作按钮色系重构 */
        .btn-update { background-color: #eaf3f8; color: #558296; }
        .btn-update:hover { background-color: #79aec1; color: white; }

        .btn-delete { background-color: #fdf2f2; color: #e57373; }
        .btn-delete:hover { background-color: #e57373; color: white; }

        .btn-clear { background-color: #f4f6f8; color: #8e9ca6; font-size: 14px; padding: 8px 16px; border-radius: 20px; }
        .btn-clear:hover { background-color: #ffeff0; color: #e57373; }

        /* 结账大按钮：流光海盐蓝 */
        .btn-checkout {
            background: linear-gradient(135deg, #79aec1 0%, #558296 100%);
            color: white;
            font-size: 17px;
            padding: 14px 40px;
            float: right;
            margin-top: 25px;
            border-radius: 30px;
            border: none;
            cursor: pointer;
            font-weight: bold;
            box-shadow: 0 6px 15px rgba(85, 130, 150, 0.3);
            transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
        }
        .btn-checkout:hover {
            box-shadow: 0 8px 20px rgba(85, 130, 150, 0.4);
            transform: translateY(-2px);
        }

        /* 禁用状态样式完美保留 */
        .btn-checkout.disabled {
            background: #d4e0e5 !important;
            color: #9ab4c2 !important;
            box-shadow: none;
            cursor: not-allowed;
            transform: none;
        }

        /* 底部结算汇总区域 */
        .cart-summary {
            text-align: right;
            margin-top: 35px;
            font-size: 18px;
            color: #6992a5;
            background: #fafdfc;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid #f0f5f8;
            display: inline-block;
            float: right;
            width: 100%;
            box-sizing: border-box;
        }
        #totalPriceDisplay {
            color: #d86c7b; /* 价格用柔和的玫瑰色突出 */
            font-size: 28px;
            font-weight: 800;
            margin-left: 10px;
        }

        .clear { clear: both; }

        .empty-cart {
            text-align: center;
            padding: 80px 0;
            color: #9ab4c2;
            font-size: 18px;
            background: #fafdfc;
            border-radius: 16px;
            border: 2px dashed #e1ecf2;
            margin-top: 20px;
        }

        .empty-cart p { margin-bottom: 20px; }
        .empty-cart .btn-update {
            background-color: #79aec1;
            color: white;
            padding: 12px 30px;
            border-radius: 30px;
            font-size: 16px;
        }
        .empty-cart .btn-update:hover { background-color: #558296; }

    </style>
</head>
<body>
<div class="container">
    <!-- 返回按钮 -->
    <a href="javascript:history.back();" class="btn-back">
        <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path d="M20 11H7.83l5.59-5.59L12 4l-8 8 8 8 1.41-1.41L7.83 13H20v-2z"/></svg>
        返回
    </a>
    <h2>
        <span><span class="glyphicon glyphicon-heart" style="color:#d86c7b;"></span> 您的购物车</span>
        <c:if test="${not empty sessionScope.cart}">
            <a href="shopping?action=clear" class="btn btn-clear" onclick="return confirm('确定要清空购物车里的所有美味吗？')"><span class="glyphicon glyphicon-trash"></span> 清空购物车</a>
        </c:if>
    </h2>

    <c:choose>
        <c:when test="${empty sessionScope.cart}">
            <div class="empty-cart">
                <p>购物车里还是空空的，快去主页逛一逛吧~</p>
                <a href="${pageContext.request.contextPath}/Patisserie" class="btn btn-update">去店里逛逛</a>
            </div>
        </c:when>

        <c:otherwise>
            <c:set var="totalPrice" value="0" />

            <form action="checkout" method="post" onsubmit="return validateCheckout()">
                <table>
                    <thead>
                    <tr>
                        <th>商品信息</th>
                        <th>单价</th>
                        <th>数量</th>
                        <th>小计</th>
                        <th>操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${sessionScope.cart}" var="entry">
                        <c:set var="item" value="${entry.value}" />
                        <c:set var="totalPrice" value="${totalPrice + item.subtotal}" />
                        <tr>
                            <td>
                                <input type="checkbox" name="selectedNames" value="${item.name}"
                                       class="cart-checkbox item-select" data-subtotal="${item.subtotal}"
                                       checked onchange="updateTotalPrice()">
                                <span class="product-info">${item.name}</span>
                            </td>
                            <td style="color: #6992a5; font-weight: 500;">￥${item.price}</td>
                            <td>
                                <div style="margin:0; display:inline-flex; align-items:center; gap:8px;">
                                    <input type="number" id="qty_${item.name}" value="${item.count}" min="1" class="quantity-input">
                                    <button type="button" class="btn btn-update" onclick="submitUpdate('${item.name}')">修改</button>
                                </div>
                            </td>
                            <td style="font-weight: 700; color: #558296;">￥${item.subtotal}</td>
                            <td>
                                <a href="shopping?action=remove&name=${item.name}" class="btn btn-delete" onclick="return confirm('确定要移除这件美味吗？')">删除</a>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>

                <div class="cart-summary">
                    总计金额: <span id="totalPriceDisplay">￥${totalPrice}</span>
                </div>

                <div>
                    <button type="submit" id="checkoutBtn" class="btn btn-checkout">前往结账 ➔</button>
                </div>
                <div class="clear"></div>
            </form>
        </c:otherwise>
    </c:choose>
</div>

<script>
    // 1. 动态计算选中商品的总价，并控制结账按钮的外观状态
    function updateTotalPrice() {
        let total = 0;
        const checkboxes = document.querySelectorAll('.item-select');
        let checkedCount = 0;

        checkboxes.forEach(cb => {
            if (cb.checked) {
                total += parseFloat(cb.getAttribute('data-subtotal'));
                checkedCount++;
            }
        });

        // 更新总价显示
        document.getElementById('totalPriceDisplay').innerText = '￥' + total.toFixed(2);

        // 控制按钮变灰或恢复
        const checkoutBtn = document.getElementById('checkoutBtn');
        if (checkoutBtn) {
            if (checkedCount === 0) {
                checkoutBtn.classList.add('disabled');
            } else {
                checkoutBtn.classList.remove('disabled');
            }
        }
    }

    // 2. 核心拦截：如果未勾选商品，弹出标准的系统警告并拦截跳转
    function validateCheckout() {
        const checkedBoxes = document.querySelectorAll('.item-select:checked');
        if (checkedBoxes.length === 0) {
            alert('❌ 提示：您的购物车内暂无勾选的商品，请至少选择一件商品后再前往结账。');
            return false;
        }
        return true;
    }

    // 3. 辅助方法：动态组装并提交修改数量的请求
    function submitUpdate(itemName) {
        const qty = document.getElementById('qty_' + itemName).value;
        const form = document.createElement('form');
        form.action = 'shopping?action=update';
        form.method = 'post';

        const nameInput = document.createElement('input');
        nameInput.type = 'hidden';
        nameInput.name = 'name';
        nameInput.value = itemName;

        const qtyInput = document.createElement('input');
        qtyInput.type = 'hidden';
        qtyInput.name = 'quantity';
        qtyInput.value = qty;

        form.appendChild(nameInput);
        form.appendChild(qtyInput);
        document.body.appendChild(form);
        form.submit();
    }

    // 4. 页面首次加载时自动执行一次样式校验，防止一进页面就是错的
    window.onload = function() {
        updateTotalPrice();
    };
</script>
</body>
</html>
