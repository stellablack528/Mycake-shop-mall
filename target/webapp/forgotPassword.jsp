<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <title>找回密码 - Stella's Cake</title>
  <link rel="stylesheet" href="https://cdn.staticfile.org/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
  <style>
    body { font-family: "Helvetica Neue", Arial, sans-serif; background-color: #fffafb; }
    .forgot-container { margin-top: 80px; }
    .forgot-card {
      background: #ffffff;
      padding: 40px;
      border-radius: 15px;
      box-shadow: 0 10px 25px rgba(255, 128, 171, 0.1);
      border: 1px solid #fce4ec;
    }
    .forgot-title { color: #819bc7; font-weight: bold; margin-bottom: 25px; text-align: center; }
    .form-control { border-radius: 20px; border: 1px solid #f8bbd0; }
    .form-control:focus { border-color: #ff80ab; box-shadow: none; }

    .btn-action {
      background-color: #ff80ab; color: white; border-radius: 20px;
      width: 100%; font-size: 16px; margin-top: 15px; border: none; padding: 10px; transition: 0.3s;
    }
    .btn-action:hover { background-color: #f06292; transform: translateY(-2px); }

    .btn-code {
      background-color: #819bc7; color: white; border-radius: 20px;
      border: none; padding: 6px 15px; transition: 0.3s; font-size: 12px;
    }
    .btn-code:hover { background-color: #6a85b3; }
    .btn-code:disabled { background-color: #cfd8dc; color: #90a4ae; cursor: not-allowed; }

    .back-link { text-align: center; margin-top: 20px; }
    .back-link a { color: #819bc7; text-decoration: none; font-size: 13px; }
    .back-link a:hover { color: #ff80ab; text-decoration: underline; }

    .tip-box { color: #e91e63; font-size: 12px; margin-top: 5px; min-height: 18px; font-weight: bold; padding-left: 5px; }
  </style>
</head>
<body>
<div class="container forgot-container">
  <div class="row">
    <div class="col-md-4 col-md-offset-4 forgot-card">
      <h3 class="forgot-title">找回密码 🗝️</h3>

      <form id="forgotForm" onsubmit="return handleResetSubmit(event)">
        <div class="form-group">
          <label>选择验证方式</label>
          <select id="searchType" class="form-control" onchange="switchInputPlaceHolder()">
            <option value="phone">绑定手机号找回</option>
            <option value="email">绑定电子邮箱找回</option>
          </select>
        </div>

        <div class="form-group">
          <label id="inputLabel">手机号码</label>
          <input type="text" id="accountInput" class="form-control" placeholder="请输入绑定的11位手机号" required>
        </div>

        <div class="form-group">
          <label>验证码</label>
          <div class="input-group">
            <input type="text" id="verifyCode" class="form-control" placeholder="请输入验证码" required maxlength="6">
            <span class="input-group-btn">
                            <button type="button" id="sendCodeBtn" class="btn btn-code" onclick="simulateSendCode()">获取验证码</button>
                        </span>
          </div>
          <div id="tipMessage" class="tip-box"></div>
        </div>

        <div class="form-group">
          <label>设置新密码</label>
          <input type="password" id="newPassword" class="form-control" placeholder="请输入新密码" required>
        </div>

        <button type="submit" class="btn btn-action">确认重置密码</button>
      </form>

      <div class="back-link">
        <a href="login">← 返回会员登录</a>
      </div>
    </div>
  </div>
</div>

<script>
  // 动态根据下拉菜单切换文本描述
  function switchInputPlaceHolder() {
    const type = document.getElementById("searchType").value;
    const label = document.getElementById("inputLabel");
    const input = document.getElementById("accountInput");

    if (type === "phone") {
      label.innerText = "手机号码";
      input.placeholder = "请输入绑定的11位手机号";
      input.type = "tel";
    } else {
      label.innerText = "电子邮箱";
      input.placeholder = "请输入绑定的邮箱地址";
      input.type = "email";
    }
    document.getElementById("tipMessage").innerText = "";
  }

  // 模拟发送验证码，带 60s 冷却倒计时机制
  function simulateSendCode() {
    const account = document.getElementById("accountInput").value.trim();
    const type = document.getElementById("searchType").value;
    const tip = document.getElementById("tipMessage");

    if (account === "") {
      tip.style.color = "#e91e63";
      tip.innerText = "⚠️ 请先填写接收信息哦！";
      return;
    }

    // 简易格式拦截
    if (type === "phone" && !/^1[3-9]\d{9}$/.test(account)) {
      tip.style.color = "#e91e63";
      tip.innerText = "⚠️ 手机号格式看起来不对哦";
      return;
    }

    // 开始倒计时逻辑
    const btn = document.getElementById("sendCodeBtn");
    let countdown = 60;

    btn.disabled = true;
    btn.innerText = countdown + "s 后重试";

    tip.style.color = "#819bc7";
    tip.innerText = "✨ [模拟系统] 验证码已下发，请注意查收！";

    // 制造一串有趣的随机验证码弹窗提示，增强真实感
    const mockCode = Math.floor(100000 + Math.random() * 900000);
    alert("【Stella 工坊提示】您的模拟动态验证码为：" + mockCode + " 并在3分钟内有效。");

    const timer = setInterval(function() {
      countdown--;
      if (countdown <= 0) {
        clearInterval(timer);
        btn.disabled = false;
        btn.innerText = "获取验证码";
        tip.innerText = "";
      } else {
        btn.innerText = countdown + "s 后重试";
      }
    }, 1000);
  }

  // 拦截表单提交，完成模拟闭环
  function handleResetSubmit(event) {
    event.preventDefault(); // 阻止页面刷新

    const code = document.getElementById("verifyCode").value.trim();
    const tip = document.getElementById("tipMessage");

    if(code.length < 4) {
      tip.style.color = "#e91e63";
      tip.innerText = "⚠️ 请输入正确的验证码";
      return false;
    }

    alert("🎉 密码重置成功！新密码已生效，正在为您跳转回登录页面。");
    window.location.href = "login";
  }
</script>
</body>
</html>
