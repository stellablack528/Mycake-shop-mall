<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!-- ==================== 消费者管理 ==================== -->
<div class="user-manage-container">

    <!-- 工具栏 -->
    <div class="user-toolbar">
        <div class="toolbar-left">
            <h4><i class="fa fa-users"></i> 消费者账号管理</h4>
            <span class="user-count">共 <strong>${totalUsers}</strong> 位注册用户</span>
            <span class="user-count frozen-count"><i class="fa fa-lock"></i> 冻结 ${frozenCount != null ? frozenCount : 0}</span>
        </div>
        <div class="toolbar-right">
            <div class="search-box">
                <i class="fa fa-search"></i>
                <input type="text" id="userSearch" placeholder="搜索用户名/邮箱/手机..." value="${keyword}" onkeypress="if(event.key==='Enter')doUserSearch()">
                <button onclick="doUserSearch()" class="btn-search">搜索</button>
            </div>
            <select id="userStatusFilter" onchange="doUserSearchWithStatus()" style="padding:8px 12px;border:1.5px solid #dde8ef;border-radius:10px;font-size:13px;color:#3b5266;outline:none;background:#fff;min-width:110px;">
                <option value="">全部状态</option>
                <option value="1" ${param.status == '1' ? 'selected' : ''}>正常账号</option>
                <option value="0" ${param.status == '0' ? 'selected' : ''}>已冻结</option>
            </select>
        </div>
    </div>

    <!-- 用户列表 -->
    <div class="user-list-wrap">
        <table class="user-table">
            <thead>
                <tr>
                    <th style="width:55px;">ID</th>
                    <th>用户信息</th>
                    <th style="width:140px;">联系方式</th>
                    <th style="width:70px;">性别</th>
                    <th style="width:80px;">地址</th>
                    <th style="width:90px;">余额/积分</th>
                    <th style="width:85px;">注册时间</th>
                    <th style="width:80px;">状态</th>
                    <th style="width:150px;" class="text-center">操作</th>
                </tr>
            </thead>
            <tbody>
                <c:if test="${empty userList}">
                <tr><td colspan="9" class="table-empty"><i class="fa fa-users-slash"></i>暂无用户数据</td></tr>
                </c:if>
                <c:forEach items="${userList}" var="u">
                <tr class="${u.status == 0 ? 'row-frozen' : ''}">
                    <td>#${u.id}</td>
                    <td>
                        <div class="user-profile-cell">
                            <img src="${u.avatar}" class="user-avatar-sm" alt="" onerror="this.onerror=null;this.style.display='none';var s=document.createElement('span');s.style.cssText='width:42px;height:42px;border-radius:50%;display:inline-flex;align-items:center;justify-content:center;font-weight:bold;color:white;font-size:16px;background:linear-gradient(135deg,#79aec1,#558296);border:2px solid #8ab4d6;flex-shrink:0';s.textContent='${u.username}'.charAt(0).toUpperCase();this.parentNode.insertBefore(s,this)">
                            <div>
                                <strong class="username">${u.username}</strong>
                                <span class="user-email">${u.email}</span>
                            </div>
                        </div>
                    </td>
                    <td>
                        <c:choose>
                        <c:when test="${u.phone != null && u.phone.length() > 0}">
                        <span class="phone-num">${u.phone}</span>
                        </c:when>
                        <c:otherwise><span style="color:#ccc;">--</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                        <c:when test="${u.gender == '1'}"><span class="gender-tag gender-male"><i class="fa fa-mars"></i> 男</span></c:when>
                        <c:when test="${u.gender == '2'}"><span class="gender-tag gender-female"><i class="fa fa-venus"></i> 女</span></c:when>
                        <c:otherwise><span class="gender-tag gender-unknown">保密</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                        <c:when test="${u.address != null && u.address.length() > 0}">
                        <span class="region-tag"><i class="fa fa-map-marker"></i> ${u.address}</span>
                        </c:when>
                        <c:otherwise><span style="color:#ccc;">--</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <div class="balance-cell">
                            <span class="balance-val">¥<fmt:formatNumber value="${u.balance}" pattern="#,##0.00"/></span>
                            <span class="points-val"><i class="fa fa-diamond"></i> ${u.points}积分</span>
                        </div>
                    </td>
                    <td><span class="reg-time">${u.createTime}</span></td>
                    <td>
                        <c:choose>
                        <c:when test="${u.status == 1}">
                        <span class="status-badge status-normal"><i class="fa fa-check-circle"></i> 正常</span>
                        </c:when>
                        <c:otherwise>
                        <span class="status-badge status-frozen"><i class="fa fa-lock"></i> 冻结</span>
                        </c:otherwise>
                        </c:choose>
                    </td>
                    <td class="actions-col text-center">
                        <c:choose>
                        <c:when test="${u.status == 1}">
                        <button class="act-btn act-freeze" title="冻结账号" onclick="freezeUser(${u.id}, '${u.username}')">
                            <i class="fa fa-ban"></i> 冻结
                        </button>
                        </c:when>
                        <c:otherwise>
                        <button class="act-btn act-unfreeze" title="解冻账号" onclick="unfreezeUser(${u.id}, '${u.username}')">
                            <i class="fa fa-unlock-alt"></i> 解冻
                        </button>
                        </c:otherwise>
                        </c:choose>
                        <button class="act-btn act-view" title="查看详情" onclick="alert('正在开发中...\n用户：${u.username}\n邮箱：${u.email}\n余额：¥${u.balance}\n积分：${u.points}')">
                            <i class="fa fa-eye"></i> 详情
                        </button>
                    </td>
                </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- 分页 -->
    <div class="pagination-wrap">
        <c:if test="${totalPages > 1}">
        <div class="pagination-info">共 <strong>${totalUsers}</strong> 位用户，第 ${currentPage}/${totalPages} 页</div>
        <ul class="pagination-custom">
            <li class="${currentPage<=1?'disabled':''}" onclick="${currentPage>1?'goUserPage('+(currentPage-1)+')':''}"><i class="fa fa-angle-left"></i></li>
            <c:forEach begin="1" end="${totalPages}" var="p">
            <li class="${p==currentPage?'active':''}" onclick="goUserPage(${p})">${p}</li>
            </c:forEach>
            <li class="${currentPage>=totalPages?'disabled':''}" onclick="${currentPage<totalPages?'goUserPage('+(currentPage+1)+')':''}"><i class="fa fa-angle-right"></i></li>
        </ul>
        </c:if>
    </div>

    <!-- 统计摘要 -->
    <div class="summary-cards">
        <div class="sum-card sum-blue">
            <div class="sum-icon"><i class="fa fa-users"></i></div>
            <div class="sum-num">${totalUsers}</div>
            <div class="sum-label">总注册数</div>
        </div>
        <div class="sum-card sum-pink">
            <div class="sum-icon"><i class="fa fa-check-circle"></i></div>
            <div class="sum-num">${totalUsers - (frozenCount != null ? frozenCount : 0)}</div>
            <div class="sum-label">活跃用户</div>
        </div>
        <div class="sum-card sum-warn-card">
            <div class="sum-icon"><i class="fa fa-lock"></i></div>
            <div class="sum-num">${frozenCount != null ? frozenCount : 0}</div>
            <div class="sum-label">冻结账号</div>
        </div>
        <div class="sum-card sum-warm">
            <div class="sum-icon"><i class="fa fa-calendar-plus-o"></i></div>
            <div class="sum-num">${todayNewUsers}</div>
            <div class="sum-label">今日新增</div>
        </div>
    </div>
</div>

<style>
.user-manage-container { padding: 24px; max-width: 1500px; margin: 0 auto; }

/* 工具栏 */
.user-toolbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; flex-wrap: wrap; gap: 12px; }
.toolbar-left { display: flex; align-items: center; gap: 14px; }
.toolbar-left h4 { font-size: 17px; font-weight: 700; color: #3b5266; margin: 0; display: flex; align-items: center; gap: 8px; }
.toolbar-left h4 i { color: #547e9e; }
.user-count { font-size: 13px; color: #9ab4c2; background: #f4f8fb; padding: 5px 14px; border-radius: 12px; }
.user-count strong { color: #547e9e; }
.frozen-count { background: #fff3e0; color: #e65100; }
.frozen-count i { margin-right: 4px; }
.toolbar-right { display: flex; align-items: center; gap: 8px; }

.search-box { display: flex; align-items: center; background: #fff; border: 1.5px solid #dde8ef; border-radius: 10px; padding: 0 12px; gap: 6px; transition: border-color 0.2s; }
.search-box:focus-within { border-color: #547e9e; box-shadow: 0 0 0 3px rgba(84,126,158,0.08); }
.search-box input { border: none; outline: none; padding: 8px 4px; font-size: 13px; width: 200px; color: #3b5266; background: transparent; }
.search-box i { color: #b9c9d4; font-size: 13px; }
.btn-search { background: none; border: none; color: #547e9e; font-size: 13px; font-weight: 600; cursor: pointer; }

/* 用户表 */
.user-list-wrap { background: #fff; border-radius: 16px; box-shadow: 0 4px 16px rgba(84,126,158,0.06); border: 1px solid #e8f1f6; overflow-x: auto; margin-bottom: 20px; }
.user-table { width: 100%; border-collapse: collapse; min-width: 1050px; }
.user-table th { padding: 12px 14px; text-align: left; font-size: 11px; color: #9ab4c2; font-weight: 600; text-transform: uppercase; background: #fafdfc; border-bottom: 2px solid #e8f1f6; letter-spacing: 0.5px; }
.user-table td { padding: 12px 14px; border-bottom: 1px solid #f5f8fb; font-size: 13px; color: #4a6d7c; vertical-align: middle; }
.user-table tbody tr:hover { background: #fafffe; }
.row-frozen { opacity: 0.5; background: #fdfafa !important; }
.row-frozen .username { text-decoration: line-through; color: #ccc; }
.table-empty { text-align: center; padding: 50px 20px; color: #ccc; }
.table-empty i { font-size: 36px; display: block; margin-bottom: 10px; }
.text-center { text-align: center; }

/* 用户信息 */
.user-profile-cell { display: flex; align-items: center; gap: 12px; }
.user-avatar-sm { width: 42px; height: 42px; border-radius: 50%; border: 2px solid #8ab4d6; object-fit: cover; flex-shrink: 0; }
.username { font-size: 14px; font-weight: 600; color: #3b5266; display: block; }
.user-email { font-size: 11px; color: #9ab4c2; display: block; margin-top: 2px; }
.phone-num { font-size: 13px; color: #4a6d7c; }

/* 性别标签 */
.gender-tag { display: inline-flex; align-items: center; gap: 4px; padding: 4px 10px; border-radius: 8px; font-size: 11px; font-weight: 600; }
.gender-male { background: #eaf3fb; color: #547e9e; }
.gender-female { background: #fef5f5; color: #d86c7b; }
.gender-unknown { background: #f4f8fb; color: #9ab4c2; }

/* 地区 */
.region-tag { display: inline-flex; align-items: center; gap: 4px; font-size: 12px; color: #6992a5; padding: 3px 10px; background: #f0faf8; border-radius: 8px; }
.region-tag i { color: #7ecfc0; font-size: 10px; }

/* 余额 */
.balance-cell { display: flex; flex-direction: column; gap: 2px; }
.balance-val { font-weight: 700; color: #d86c7b; font-size: 14px; }
.points-val { font-size: 11px; color: #9ab4c2; }
.points-val i { color: #f5a623; }

.reg-time { font-size: 11px; color: #9ab4c2; white-space: nowrap; }

/* 状态标签 */
.status-badge { display: inline-flex; align-items: center; gap: 5px; padding: 4px 12px; border-radius: 12px; font-size: 11px; font-weight: 600; white-space: nowrap; }
.status-normal { background: #e8f8f0; color: #389e6c; }
.status-frozen { background: #fff3e0; color: #e65100; }

/* 操作按钮 */
.actions-col { text-align: center; }
.act-btn { display: inline-flex; align-items: center; gap: 4px; padding: 6px 12px; border: none; border-radius: 8px; cursor: pointer; font-size: 12px; font-weight: 600; transition: all 0.2s; margin: 0 2px; }
.act-freeze { background: #fff3e0; color: #e65100; } .act-freeze:hover { background: #e65100; color: #fff; transform: translateY(-1px); }
.act-unfreeze { background: #e8f8f0; color: #389e6c; } .act-unfreeze:hover { background: #389e6c; color: #fff; transform: translateY(-1px); }
.act-view { background: #eaf3fb; color: #547e9e; } .act-view:hover { background: #547e9e; color: #fff; transform: translateY(-1px); }

/* 分页 */
.pagination-wrap { display: flex; justify-content: space-between; align-items: center; margin-top: 16px; flex-wrap: wrap; gap: 12px; }
.pagination-info { font-size: 13px; color: #9ab4c2; }
.pagination-custom { display: flex; gap: 4px; }
.pagination-custom li { min-width: 34px; height: 34px; display: flex; align-items: center; justify-content: center; border-radius: 8px; cursor: pointer; font-size: 13px; font-weight: 600; color: #547e9e; background: #fff; border: 1px solid #dde8ef; transition: all 0.2s; }
.pagination-custom li:hover:not(.disabled):not(.active) { background: #eaf3fb; border-color: #8ab4d6; }
.pagination-custom li.active { background: #547e9e; color: #fff; border-color: #547e9e; }
.pagination-custom li.disabled { color: #ccc; cursor: not-allowed; opacity: 0.5; }

/* 统计卡片 */
.summary-cards { display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px; margin-top: 24px; }
.sum-card { background: #fff; border-radius: 14px; padding: 20px; text-align: center; box-shadow: 0 4px 12px rgba(84,126,158,0.05); border: 1px solid #e8f1f6; position: relative; overflow: hidden; }
.sum-card::before { content:'';position:absolute;top:0;left:0;right:0;height:3px; }
.sum-blue::before { background: linear-gradient(90deg,#547e9e,#8ab4d6); }
.sum-pink::before { background: linear-gradient(90deg,#d86c7b,#f2a0ab); }
.sum-warn-card::before { background: linear-gradient(90deg,#f5a623,#f7c04a); }
.sum-warm::before { background: linear-gradient(90deg,#7ecfc0,#b5ebe2); }
.sum-icon { width: 42px; height: 42px; border-radius: 12px; display: inline-flex; align-items: center; justify-content: center; font-size: 18px; color: #fff; margin-bottom: 10px; }
.sum-blue .sum-icon { background: linear-gradient(135deg,#547e9e,#6a9bbd); }
.sum-pink .sum-icon { background: linear-gradient(135deg,#d86c7b,#e89fa9); }
.sum-warn-card .sum-icon { background: linear-gradient(135deg,#f5a623,#f7c04a); }
.sum-warm .sum-icon { background: linear-gradient(135deg,#7ecfc0,#9eddd1); }
.sum-num { font-size: 28px; font-weight: 800; color: #3b5266; line-height: 1.2; }
.sum-label { font-size: 12px; color: #9ab4c2; margin-top: 4px; }

@media (max-width: 800px) { .summary-cards { grid-template-columns: 1fr 1fr; } }
@media (max-width: 500px) { .summary-cards { grid-template-columns: 1fr; } }
</style>

<script>
(function(){
var ctx = '${pageContext.request.contextPath}';

function doUserSearch() {
    var kw = document.getElementById('userSearch').value.trim();
    var url = ctx + '/adminUser?action=list';
    if (kw) url += '&keyword=' + encodeURIComponent(kw);
    location.href = url;
}

function doUserSearchWithStatus() {
    var kw = document.getElementById('userSearch').value.trim();
    var st = document.getElementById('userStatusFilter').value;
    var url = ctx + '/adminUser?action=list';
    if (kw) url += '&keyword=' + encodeURIComponent(kw);
    if (st) url += '&status=' + st;
    location.href = url;
}

function goUserPage(page) {
    var kw = (document.getElementById('userSearch')||{}).value||'';
    var url = ctx + '/adminUser?action=list&page=' + page;
    if (kw) url += '&keyword=' + encodeURIComponent(kw);
    location.href = url;
}

async function freezeUser(userId, username) {
    if (!confirm('确定要冻结用户「' + username + '」的账号吗？\n\n冻结后该用户将无法登录系统，但历史订单数据保留。')) return;
    var res = await fetch(ctx + '/adminUser', {
        method: 'POST',
        headers: {'Content-Type':'application/x-www-form-urlencoded'},
        body: 'action=freeze&userId=' + userId
    });
    var r = await res.json(); alert(r.msg); if (r.success) location.reload();
}

async function unfreezeUser(userId, username) {
    if (!confirm('确定要解冻用户「' + username + '」的账号吗？\n\n解冻后该用户可正常登录和使用所有功能。')) return;
    var res = await fetch(ctx + '/adminUser', {
        method: 'POST',
        headers: {'Content-Type':'application/x-www-form-urlencoded'},
        body: 'action=unfreeze&userId=' + userId
    });
    var r = await res.json(); alert(r.msg); if (r.success) location.reload();
}
})();
</script>
