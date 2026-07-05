<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Stella's Sweet Cake - 纯手工甜点</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/res/css/bootstrap.min.css">
    <style>
        body { font-family: "Helvetica Neue", Helvetica, Arial, sans-serif; background-color: #fffafb; color: #4a3b32; }

        /* 导航栏精致样式 */
        .navbar-default { background-color: #ffffff; border-color: #fce4ec; box-shadow: 0 2px 10px rgba(255, 128, 171, 0.05); }
        .navbar-brand { font-weight: bold; color: #819bc7 !important; font-size: 20px; }

        /* 蛋糕卡片梦幻流沙感样式 */
        .cake-card {
            margin-bottom: 40px;
            text-align: center;
            background: #fff;
            padding: 20px;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.03);
            transition: all 0.3s ease;
            border: 1px solid rgba(252, 228, 236, 0.6);
        }
        .cake-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(255, 128, 171, 0.15);
            border-color: #ff80ab;
        }

        .column img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            border-radius: 12px;
            transition: 0.3s;
        }
        .column img:hover { transform: scale(1.03); }

        .price-text { color: #ff80ab; font-weight: bold; margin-top: 12px; font-size: 20px; }
        .size-select { margin: 10px auto; width: 85%; border-radius: 6px; border: 1px solid #fce4ec; }

        /* 详情与微章 */
        .cake-intro { font-size: 13px; color: #776e65; margin: 10px 0; min-height: 40px; line-height: 1.5; }
        .cake-meta { font-size: 12px; color: #5d4037; background: #fff1f5; padding: 6px; border-radius: 6px; margin-bottom: 12px; }
        .taste-tag { display: inline-block; background: #e1f5fe; color: #039be5; padding: 2px 10px; border-radius: 12px; font-size: 11px; margin-bottom: 10px; font-weight: 500; }

        /* 按钮双子星组合 */
        .button-group { display: flex; justify-content: center; gap: 10px; margin-top: 10px; }
        .btn-detail { border: 1px solid #e0a96d; color: #e0a96d; border-radius: 20px; padding: 6px 18px; background: white; transition: 0.3s; text-decoration: none; font-size: 13px; }
        .btn-detail:hover { background-color: #e0a96d; color: white; }

        .btn-add-cart { border: 1px solid #ff80ab; color: #ff80ab; border-radius: 20px; padding: 6px 18px; background: white; transition: 0.3s; text-decoration: none; font-size: 13px; font-weight: bold; }
        .btn-add-cart:hover { background-color: #ff80ab; color: white; }

        /* 页脚定制 */
        .footer-list h4 { font-weight: bold; font-size: 16px; margin-bottom: 15px; color: #ad1457; border-left: 3px solid #ff80ab; padding-left: 10px; }
        .footer-list p { color: #777; font-size: 13px; margin-bottom: 8px; }
        .footer-list p:hover { color: #ff80ab; cursor: pointer; }

        .service-badge {
            background: #fff;
            border: 1px solid #fce4ec;
            border-radius: 10px;
            padding: 10px 15px;
            display: inline-block;
            margin-top: 15px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.02);
        }

        /* Chrome 专属强迫症修饰：去除输入框上下小箭头 */
        input[type=number]::-webkit-inner-spin-button,
        input[type=number]::-webkit-outer-spin-button {
            -webkit-appearance: none;
            margin: 0;
        }
    </style>
</head>
<body>

<div class="container">

    <h2 class="page-header" style="border-bottom: 2px solid #ff80ab; color: #ad1457; margin-top: 30px;">
        挑选您喜欢的蛋糕！ <small style="color: #e0a96d;">Stella's Patisserie</small>
    </h2>

    <nav class="navbar navbar-default" role="navigation">
        <div class="navbar-header">
            <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#nav">
                <span class="icon-bar"></span><span class="icon-bar"></span><span class="icon-bar"></span>
            </button>
            <a class="navbar-brand" href="#">Stella's Cake</a>
        </div>

        <div class="collapse navbar-collapse" id="nav">
            <ul class="nav navbar-nav">
                <li class="active"><a href="${pageContext.request.contextPath}/Patisserie">主页</a></li>
                <li><a href="${pageContext.request.contextPath}/Patisserie">所有甜点</a></li>
                <li class="dropdown">
                    <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                        分类选择 <span class="caret"></span>
                    </a>
                    <ul class="dropdown-menu">
                        <c:forEach items="${categoryList}" var="cat">
                            <li><a href="${pageContext.request.contextPath}/Patisserie?categoryId=${cat.id}">${cat.name}</a></li>
                        </c:forEach>
                        <li class="divider"></li>
                        <li><a href="${pageContext.request.contextPath}/Patisserie">显示全部</a></li>
                    </ul>
                </li>
            </ul>

            <ul class="nav navbar-nav navbar-right" style="margin-right: 5px;">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li>
                            <a href="${pageContext.request.contextPath}/profile" style="color: #819bc7; font-weight: bold; display: flex; align-items: center; gap: 6px;">
                                <img src="${sessionScope.user.avatar}" style="width: 24px; height: 24px; border-radius: 50%; border: 2px solid #ff80ab; object-fit: cover;" alt="" onerror="this.onerror=null;this.style.background='linear-gradient(135deg,#79aec1,#558296)';this.style.display='inline-flex';this.style.alignItems='center';this.style.justifyContent='center';this.style.fontWeight='bold';this.style.color='white';this.style.fontSize='11px'">
                                欢迎您，${sessionScope.user.username}
                            </a>
                        </li>
                        <li>
                            <a href="${pageContext.request.contextPath}/logout">
                                <span class="glyphicon glyphicon-log-out"></span> 退出
                            </a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="login" style="color: #ff80ab;"><span class="glyphicon glyphicon-user"></span> 登 录</a></li>
                        <li><a href="reg" style="color: #89d5bf;"><span class="glyphicon glyphicon-plus"></span> 新客注册</a></li>
                    </c:otherwise>
                </c:choose>

                <li>
                    <a href="${pageContext.request.contextPath}/shopping?action=show" style="color: #819bc7; font-weight: bold;">
                        <span class="glyphicon glyphicon-shopping-cart"></span> 购物车
                        <c:if test="${not empty sessionScope.cart}">
                            <c:set var="totalItems" value="0" />
                            <c:forEach items="${sessionScope.cart}" var="entry">
                                <c:set var="totalItems" value="${totalItems + entry.value.count}" />
                            </c:forEach>
                            <span class="badge" style="background-color: #ff80ab; color: white; margin-left: 3px;">${totalItems}</span>
                        </c:if>
                    </a>
                </li>
            </ul> <form class="navbar-form navbar-right" action="${pageContext.request.contextPath}/Patisserie" method="get" style="margin-right: 10px;">
            <div class="form-group">
                <input type="text" name="searchName" class="form-control" placeholder="搜搜想吃的..." value="${lastKeyword}" />
            </div>
            <button type="submit" class="btn btn-default">搜索</button>
        </form>
        </div>
    </nav>

    <%-- 核心商品卡片展示区域 --%>
    <div class="row">
        <c:forEach items="${cakeList}" var="cake">
            <div class="col-md-4 column">
                <div class="cake-card">
                    <img src="${pageContext.request.contextPath}/${cake.image}" alt="${cake.name}">
                    <h3 style="font-weight: bold; font-size: 18px; color: #4a3b32; margin-top: 15px;">${cake.name}</h3>

                    <div class="taste-tag">${cake.taste}</div>
                    <p class="cake-intro">${cake.intro}</p>

                    <div class="cake-meta">
                        <span class="glyphicon glyphicon-leaf" style="color: #81c784;"></span> 主材：${cake.material}
                    </div>

                    <div class="price-text">￥${cake.price} <small style="font-size: 12px; color: #999;">起</small></div>

                    <select class="form-control size-select">
                        <option>1.0磅 (适合2-3人)</option>
                        <option>2.0磅 (适合5-8人)</option>
                    </select>

                    <div class="button-group">
                        <a class="btn btn-detail" href="${pageContext.request.contextPath}/cakeDetail?id=${cake.id}">
                            查看详情
                        </a>
                        <a class="btn btn-add-cart" href="${pageContext.request.contextPath}/shopping?action=add&name=${cake.name}&price=${cake.price}">
                            <span class="glyphicon glyphicon-shopping-cart"></span> 加购物车
                        </a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <%-- 翻页组件 --%>
    <div class="text-center">
        <ul class="pagination">
            <li class="${currentPage == 1 ? 'disabled' : ''}">
                <a href="${pageContext.request.contextPath}/Patisserie?page=${currentPage - 1}">上一页</a>
            </li>
            <c:forEach begin="1" end="${totalPages}" var="i">
                <li class="${currentPage == i ? 'active' : ''}">
                    <a href="${pageContext.request.contextPath}/Patisserie?page=${i}">${i}</a>
                </li>
            </c:forEach>
            <li class="${currentPage == totalPages ? 'disabled' : ''}">
                <a href="${pageContext.request.contextPath}/Patisserie?page=${currentPage + 1}">下一页</a>
            </li>
        </ul>
    </div>

    <div class="row" style="margin-top: 40px; padding-bottom: 50px; border-top: 1px solid #fce4ec; padding-top: 30px;">
        <div class="col-md-4 footer-list">
            <h4>品牌故事</h4>
            <p>Stella 的初衷</p>
            <p>纯手工工艺流程</p>
            <p>全球原材料溯源</p>
            <p>加入我们的工坊</p>
        </div>
        <div class="col-md-4 footer-list">
            <h4>臻选材料</h4>
            <p>法国进口乳脂奶油</p>
            <p>马达加斯加香草籽</p>
            <p>当季有机水果采摘点</p>
            <p>定制配送范围说明</p>
        </div>
        <div class="col-md-4 text-center">
            <div style="background:#fff;width:120px;height:120px;margin:auto;border:2px solid #fce4ec;
            line-height:120px;color:#ff80ab;border-radius:10px; font-weight: bold; box-shadow: 0 4px 10px rgba(0,0,0,0.02);">
                Stella's QR
            </div>
            <div class="service-badge">
                <p style="margin:0;font-size:12px;color:#777;"><span class="glyphicon glyphicon-phone-alt" style="color: #ff80ab;"></span> 甜点热线: 400-820-8820</p>
            </div>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/res/js/jquery-2.1.1.min.js"></script>
<script src="${pageContext.request.contextPath}/res/js/bootstrap.min.js"></script>
<script>
// 修复空头像
(function() {
    var imgs = document.querySelectorAll('img[src=""]');
    for (var i = 0; i < imgs.length; i++) {
        var el = imgs[i];
        if (el.style.borderRadius && el.style.borderRadius.indexOf('50%') !== -1) {
            // 圆形头像 → 替换为带名字首字母的彩圈
            var parent = el.parentElement;
            var nameText = (parent.textContent || '').replace(/欢迎您，|退出|\s/g, '').trim();
            if (!nameText) nameText = '?';
            var initial = nameText.charAt(0).toUpperCase();
            var span = document.createElement('span');
            span.style.cssText = 'width:24px;height:24px;border-radius:50%;display:inline-flex;align-items:center;justify-content:center;font-weight:bold;color:white;font-size:11px;background:linear-gradient(135deg,#79aec1,#558296);border:2px solid #ff80ab;flex-shrink:0;';
            span.textContent = initial;
            el.parentNode.insertBefore(span, el);
            el.parentNode.removeChild(el);
        }
    }
})();
</script>

</body>
</html>