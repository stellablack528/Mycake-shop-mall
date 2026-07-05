<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>${cake.name} - 详情介绍 - Stella's Patisserie</title>
    <link rel="stylesheet" href="https://cdn.staticfile.org/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <style>
        body { font-family: "Helvetica Neue", Arial, sans-serif; background-color: #fffafb; }
        .navbar-default { background-color: #ffffff; border-color: #fce4ec; }
        .navbar-brand { font-weight: bold; color: #819bc7 !important; }

        .detail-container { background: #fff; border-radius: 20px; padding: 40px; box-shadow: 0 4px 20px rgba(0,0,0,0.02); margin-top: 30px; }
        .cake-large-img { width: 100%; max-height: 400px; object-fit: cover; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }

        .price-tag { font-size: 28px; color: #ff80ab; font-weight: bold; margin: 15px 0; }
        .meta-box { background: #fbf5f7; padding: 15px; border-radius: 10px; margin-bottom: 20px; font-size: 13px; line-height: 2; color: #555; }
        .taste-badge { background: #e1f5fe; color: #039be5; padding: 3px 10px; border-radius: 12px; font-size: 12px; display: inline-block; margin-bottom: 15px; }

        .btn-add-cart { background: #ff80ab; color: white; font-weight: bold; border-radius: 25px; padding: 10px 40px; font-size: 16px; border: none; transition: 0.3s; }
        .btn-add-cart:hover { background: #ad1457; color: white; transform: translateY(-2px); }
    </style>
</head>
<body>

<div class="container">
    <h2 class="page-header" style="border-bottom: 2px solid #ff80ab; color: #ad1457; margin-bottom: 20px;">
        品味南法纯手工艺术 ✨ <small>Stella's Patisserie</small>
    </h2>

    <nav class="navbar navbar-default">
        <div class="navbar-header">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/Patisserie">Stella's Cake</a>
        </div>
        <div class="collapse navbar-collapse">
            <ul class="nav navbar-nav">
                <li><a href="${pageContext.request.contextPath}/Patisserie">返回大厅主页</a></li>
            </ul>
        </div>
    </nav>

    <div class="row detail-container">
        <div class="col-md-6">
            <img class="cake-large-img" src="${pageContext.request.contextPath}/${cake.image}" alt="${cake.name}">
        </div>

        <div class="col-md-6" style="padding-left: 40px;">
            <h2 style="font-weight: bold; color: #333; margin-top: 0;">${cake.name}</h2>
            <div class="taste-badge"><span class="glyphicon glyphicon-tags"></span> ${cake.taste}</div>

            <p style="color: #666; font-size: 15px; line-height: 1.6; margin-bottom: 20px;">
                ${cake.intro}
            </p>

            <div class="price-tag">￥${cake.price} <span style="font-size:14px; color:#999; font-weight:normal;">/ 标配磅数</span></div>

            <div class="meta-box">
                <div><span class="glyphicon glyphicon-grain" style="color: #89d5bf;"></span> <strong>严选配料：</strong> ${cake.material}</div>
                <div><span class="glyphicon glyphicon-fire" style="color: #ff80ab;"></span> <strong>累积人气：</strong> 已售出 ${cake.sales} 份</div>
                <div><span class="glyphicon glyphicon-hourglass" style="color: #819bc7;"></span> <strong>当前库存：</strong> 仅剩 ${cake.stock} 个（新鲜现做）</div>
            </div>

            <form action="${pageContext.request.contextPath}/shopping" method="get" class="form-inline">
                <input type="hidden" name="action" value="add">
                <input type="hidden" name="name" value="${cake.name}">
                <input type="hidden" name="price" value="${cake.price}">

                <div class="form-group" style="margin-right: 15px;">
                    <label for="qty" style="color:#555;">数量：</label>
                    <input type="number" id="qty" name="quantity" class="form-control" value="1" min="1" max="10" style="width: 70px; border-radius: 8px;">
                </div>

                <button type="submit" class="btn btn-add-cart">
                    <span class="glyphicon glyphicon-shopping-cart"></span> 加入我的购物车
                </button>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.staticfile.org/jquery/2.1.1/jquery.min.js"></script>
<script src="https://cdn.staticfile.org/twitter-bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>