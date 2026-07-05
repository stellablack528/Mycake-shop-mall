<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>会员登录 - Stella's Cake</title>
    <link rel="stylesheet" href="https://cdn.staticfile.org/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <style>
        body { font-family: "Helvetica Neue", Arial, sans-serif; background-color: #fffafb; }
        .login-container { margin-top: 100px; }
        .login-card {
            background: #ffffff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(255, 128, 171, 0.1);
            border: 1px solid #fce4ec;
        }
        .login-title { color: #819bc7; font-weight: bold; margin-bottom: 30px; text-align: center; }
        .form-control { border-radius: 20px; border: 1px solid #f8bbd0; }
        .form-control:focus { border-color: #ff80ab; box-shadow: none; }
        .btn-login {
            background-color: #ff80ab; color: white; border-radius: 20px;
            width: 100%; font-size: 16px; margin-top: 15px; transition: 0.3s;
            border: none; padding: 10px;
        }
        .btn-login:hover { background-color: #f06292; color: white; transform: translateY(-2px); }
        .reg-link { text-align: center; margin-top: 20px; color: #819bc7; }
        .forgot-wrapper { text-align: right; margin-top: 5px; margin-bottom: 15px; }
        .forgot-link { color: #b0bec5; font-size: 12px; text-decoration: none; }
        .forgot-link:hover { color: #ff80ab; text-decoration: underline; }

        /* 身份切换开关 */
        .role-switch { display: flex; justify-content: center; margin-bottom: 20px; gap: 12px; }
        .role-btn {
            flex: 1; max-width: 130px; padding: 10px 0; border-radius: 20px;
            border: 2px solid #fce4ec; background: #fff; color: #999;
            font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.3s;
            text-align: center;
        }
        .role-btn:hover { border-color: #ff80ab; color: #ff80ab; }
        .role-btn.active {
            background: linear-gradient(135deg, #ff80ab, #f06292);
            color: #fff; border-color: transparent;
            box-shadow: 0 4px 14px rgba(255, 128, 171, 0.35);
        }
        .role-btn .role-icon { display: block; font-size: 22px; margin-bottom: 4px; }
        .role-hint { text-align: center; font-size: 12px; color: #999; margin-top: -10px; margin-bottom: 20px; }
        .role-hint strong { color: #ff80ab; }
    </style>
</head>
<body>
<div class="container login-container">
    <div class="row">
        <div class="col-md-4 col-md-offset-4 login-card">
            <h3 class="login-title">欢迎回来 🌼</h3>

            <c:if test="${not empty msg}">
                <div style="color: #ff80ab; text-align: center; margin-bottom: 15px; font-weight: bold;">
                        ${msg}
                </div>
            </c:if>

            <!-- 身份选择 -->
            <div class="role-switch">
                <div class="role-btn active" data-role="user">
                    <span class="role-icon">👤</span>我是顾客
                </div>
                <div class="role-btn" data-role="admin">
                    <span class="role-icon">🔑</span>我是管理员
                </div>
            </div>
            <div class="role-hint" id="roleHint">当前身份：<strong>普通顾客</strong></div>
            <input type="hidden" id="loginRole" name="loginRole" value="user">

            <form action="login" method="post" onsubmit="return setRole()">
                <div class="form-group">
                    <label>用户名</label>
                    <input type="text" name="username" class="form-control" placeholder="请输入您的账号" required>
                </div>
                <div class="form-group" style="margin-bottom: 5px;">
                    <label>密码</label>
                    <input type="password" name="password" class="form-control" placeholder="请输入密码" required>
                </div>

                <div class="forgot-wrapper">
                    <a href="forgotPassword" class="forgot-link">忘记密码？</a>
                </div>

                <button type="submit" class="btn btn-login" id="loginBtn">开启甜点之旅</button>
            </form>
            <div class="reg-link">
                还没有账号？<a href="reg" style="color: #ff80ab;">立即注册</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.staticfile.org/jquery/2.1.1/jquery.min.js"></script>
<script>
    // 身份切换
    $('.role-btn').on('click', function() {
        $('.role-btn').removeClass('active');
        $(this).addClass('active');
        var role = $(this).data('role');
        $('#loginRole').val(role);
        var roleText = role === 'admin' ? '管理员' : '普通顾客';
        $('#roleHint').html('当前身份：<strong>' + roleText + '</strong>');
        // 动态切换登录按钮文案
        $('#loginBtn').text(role === 'admin' ? '进入管理后台' : '开启甜点之旅');
    });

    // 从 URL 参数自动选择角色（欢迎页管理员入口跳转过来时 ?role=admin）
    (function() {
        var params = new URLSearchParams(window.location.search);
        if (params.get('role') === 'admin') {
            $('.role-btn').removeClass('active');
            $('.role-btn[data-role="admin"]').addClass('active');
            $('#loginRole').val('admin');
            $('#roleHint').html('当前身份：<strong>管理员</strong>');
            $('#loginBtn').text('进入管理后台');
        }
    })();

    function setRole() {
        // 将角色参数追加到表单action
        var role = $('#loginRole').val();
        $('form').attr('action', 'login');
        // 通过原生方式在提交前把角色信息附加到表单
        var roleInput = $('<input>').attr('type', 'hidden').attr('name', 'loginRole').val(role);
        $('form').append(roleInput);
        return true;
    }
</script>
</body>
</html>
