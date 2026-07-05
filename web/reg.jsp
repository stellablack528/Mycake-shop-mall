<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>加入会员 - Stella's Cake</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/res/css/bootstrap.min.css">
    <style>
        body { font-family: "Helvetica Neue", Arial, sans-serif; background-color: #fffafb; }
        .reg-container { margin-top: 40px; }
        .reg-card {
            background: #ffffff;
            padding: 25px 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(129, 155, 199, 0.1);
            border: 1px solid #fce4ec;
        }
        .reg-title { color: #ad1457; font-weight: bold; margin-bottom: 20px; text-align: center; }
        .form-control { border-radius: 20px; border: 1px solid #f8bbd0; }

        .password-wrapper { position: relative; }
        .eye-icon {
            position: absolute;
            right: 15px;
            top: 10px;
            cursor: pointer;
            color: #333;
            z-index: 10;
        }

        .btn-reg {
            background-color: #819bc7; color: white; border-radius: 20px;
            width: 100%; font-size: 16px; margin-top: 10px; border: none; padding: 10px;
        }
        .btn-reg:hover { background-color: #6a85b3; color: white; }

        .msg-tip { color: #819bc7; font-size: 11px; margin: 2px 0 6px 12px; min-height: 15px; font-weight: bold; }
        .error-top { color: #e91e63; font-size: 13px; text-align: center; margin-bottom: 8px; }

        .form-group { margin-bottom: 10px; }
        .back-link { text-align: center; margin-top: 15px; }
    </style>
</head>
<body>
<div class="container reg-container">
    <div class="row">
        <div class="col-md-4 col-md-offset-4 reg-card">
            <h3 class="reg-title">加入 Stella 的工坊</h3>

            <div id="top-error" class="error-top">
                <c:if test="${not empty msg}">${msg}</c:if>
            </div>

            <form action="reg" method="post" onsubmit="return validateForm()">
                <div class="form-group">
                    <label style="font-size: 13px;">设置用户名</label>
                    <input type="text" id="username" name="username" class="form-control" placeholder="想个好听的名字" required onblur="ajaxCheck('username')">
                    <div id="user-msg" class="msg-tip"></div>
                </div>

                <div class="form-group">
                    <label style="font-size: 13px;">电子邮箱</label>
                    <input type="email" id="email" name="email" class="form-control" placeholder="用于找回密码" list="email-list" required onblur="ajaxCheck('email')">
                    <datalist id="email-list">
                        <option value="@qq.com"><option value="@gmail.com"><option value="@163.com">
                    </datalist>
                    <div id="email-msg" class="msg-tip"></div>
                </div>

                <div class="form-group">
                    <label style="font-size: 13px;">手机号码</label>
                    <input type="tel" id="phone" name="phone" class="form-control" placeholder="请输入11位有效手机号" required maxlength="11" oninput="this.value=this.value.replace(/\D/g,'')">
                    <div id="phone-msg" class="msg-tip"></div>
                </div>

                <div class="form-group">
                    <label style="font-size: 13px;">注册身份</label>
                    <div style="display: flex; gap: 20px; padding: 8px 0;">
                        <label style="font-weight: normal; cursor: pointer; display: flex; align-items: center; gap: 6px;">
                            <input type="radio" name="role" value="0" checked style="accent-color: #819bc7;">
                            👤 普通用户
                        </label>
                        <label style="font-weight: normal; cursor: pointer; display: flex; align-items: center; gap: 6px;">
                            <input type="radio" name="role" value="1" style="accent-color: #ad1457;">
                            <span class="glyphicon glyphicon-queen"></span> 管理员
                        </label>
                    </div>
                </div>

                <div class="form-group">
                    <label style="font-size: 13px;">设置密码</label>
                    <div class="password-wrapper">
                        <input type="password" id="password" name="password" class="form-control" placeholder="密码要记牢哦" required>
                        <span class="glyphicon glyphicon-eye-close eye-icon" onclick="togglePwd('password', this)"></span>
                    </div>
                </div>

                <div id="pwd-msg" class="msg-tip"></div>

                <div class="form-group">
                    <label style="font-size: 13px;">确认密码</label>
                    <div class="password-wrapper">
                        <input type="password" id="repassword" name="repassword" class="form-control" placeholder="再次输入密码" required oninput="checkMatch()">
                        <span class="glyphicon glyphicon-eye-close eye-icon" onclick="togglePwd('repassword', this)"></span>
                    </div>
                </div>

                <button type="submit" class="btn btn-reg">确认注册</button>
            </form>

            <div class="back-link">
                <a href="login" style="color: #819bc7; font-size: 13px;">返回登录</a>
            </div>
        </div>
    </div>
</div>

<script>
    function togglePwd(id, icon) {
        const input = document.getElementById(id);
        if (input.type === "password") {
            input.type = "text";
            icon.classList.remove("glyphicon-eye-close");
            icon.classList.add("glyphicon-eye-open");
        } else {
            input.type = "password";
            icon.classList.remove("glyphicon-eye-open");
            icon.classList.add("glyphicon-eye-close");
        }
    }

    function checkMatch() {
        const pwd = document.getElementById("password").value;
        const repwd = document.getElementById("repassword").value;
        const msgDiv = document.getElementById("pwd-msg");

        if (repwd !== "" && pwd !== repwd) {
            msgDiv.innerText = "⚠️ 两次输入的密码不一致哦";
        } else {
            msgDiv.innerText = "";
        }
    }

    function validateForm() {
        const pwd = document.getElementById("password").value;
        const repwd = document.getElementById("repassword").value;
        const phone = document.getElementById("phone").value;
        const phoneMsg = document.getElementById("phone-msg");

        if (pwd !== repwd) {
            document.getElementById("pwd-msg").innerText = "⚠️ 请确保两次密码一致再提交";
            return false;
        }

        // 严格的大陆手机格式校验
        const phoneReg = /^1[3-9]\d{9}$/;
        if (!phoneReg.test(phone)) {
            phoneMsg.innerText = "⚠️ 请输入正确的11位手机号码";
            phoneMsg.style.color = "#e91e63";
            return false;
        }

        return true;
    }

    function ajaxCheck(type) {
        const val = document.getElementById(type).value;
        const msgDiv = document.getElementById(type === 'username' ? 'user-msg' : 'email-msg');

        if (val.trim() === "") {
            msgDiv.innerText = "";
            return;
        }

        const xhr = new XMLHttpRequest();
        xhr.open("GET", "checkUser?" + type + "=" + encodeURIComponent(val), true);

        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4 && xhr.status === 200) {
                if (xhr.responseText === "true") {
                    msgDiv.innerText = "⚠️ 该" + (type === "username" ? "账号" : "邮箱") + "已被注册，换一个吧~";
                    msgDiv.style.color = "rgba(233,30,99,0.74)";
                } else {
                    msgDiv.innerText = "✅ 该" + (type === "username" ? "账号" : "邮箱") + "可以使用";
                    msgDiv.style.color = "#819bc7";
                }
            }
        };
        xhr.send();
    }
</script>
</body>
</html>
