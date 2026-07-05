<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
// 预加载分类名映射表
java.util.Map<Integer,String> catNameMap = new java.util.HashMap<>();
Object catListObj = request.getAttribute("categoryList");
if (catListObj instanceof java.util.List) {
    for (Object o : (java.util.List) catListObj) {
        if (o instanceof pojo.Category) {
            pojo.Category c = (pojo.Category) o;
            catNameMap.put(c.getId(), c.getName());
        }
    }
}
request.setAttribute("catNameMap", catNameMap);
%>
<style>
    .goods-manager-container {
        padding: 24px;
        background: #f4f8fb;
        animation: fadeIn 0.35s ease-in-out;
    }
    .table-tool-bar {
        background: #fff;
        padding: 16px 20px;
        border-radius: 12px;
        border: 1px solid #dde8ef;
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
        box-shadow: 0 4px 12px rgba(84,126,158,0.02);
    }
    .search-box-wrap { display: flex; gap: 10px; max-width: 550px; width: 100%; }
    .modern-input {
        height: 38px; border: 1px solid #dde8ef; border-radius: 8px;
        padding: 0 12px; color: #3b5266; font-size: 13px;
        transition: all 0.2s; background: #fff;
    }
    .modern-input:focus {
        border-color: #8ab4d6; outline: none;
        box-shadow: 0 0 0 3px rgba(138,180,214,0.15);
    }
    .modern-btn {
        height: 38px; padding: 0 16px; border: none; border-radius: 8px;
        font-size: 13px; font-weight: 600; cursor: pointer;
        display: inline-flex; align-items: center; gap: 6px;
        transition: all 0.25s; white-space: nowrap;
    }
    .btn-primary-theme { background: #547e9e; color: #fff; }
    .btn-primary-theme:hover { background: #3d6280; transform: translateY(-1px); }
    .btn-accent-theme { background: #d86c7b; color: #fff; }
    .btn-accent-theme:hover { background: #c55b6a; transform: translateY(-1px); box-shadow: 0 4px 12px rgba(216,108,123,0.2); }
    .btn-mint-theme { background: #7ecfc0; color: #fff; }
    .btn-mint-theme:hover { background: #5ab8a8; transform: translateY(-1px); }

    .goods-table-card {
        background: #fff; border-radius: 14px; border: 1px solid #dde8ef;
        box-shadow: 0 4px 16px rgba(84,126,158,0.03); overflow: hidden;
    }
    .modern-table { width: 100%; border-collapse: collapse; text-align: left; }
    .modern-table th {
        background: #f7fafc; color: #79aec1; font-weight: 600; font-size: 13px;
        padding: 14px 20px; border-bottom: 2px solid #dde8ef;
    }
    .modern-table td {
        padding: 14px 20px; border-bottom: 1px solid #edf2f6;
        color: #4a5d6e; font-size: 13px; vertical-align: middle;
    }
    .modern-table tr:hover td { background: #f8fbfe; }

    .status-badge {
        font-size: 11px; padding: 4px 12px; border-radius: 20px;
        font-weight: 600; display: inline-block; cursor: pointer;
        transition: all 0.2s;
    }
    .status-badge.on-sale { background: #e6f7f4; color: #7ecfc0; }
    .status-badge.off-sale { background: #fdf0f2; color: #d86c7b; }
    .status-badge:hover { transform: scale(1.05); }

    .action-icon-btn {
        width: 32px; height: 32px; border-radius: 8px;
        display: inline-flex; align-items: center; justify-content: center;
        border: 1px solid #dde8ef; background: #fff; color: #79aec1;
        cursor: pointer; transition: all 0.2s; text-decoration: none; margin: 0 3px;
    }
    .action-icon-btn:hover { background: #8ab4d6; color: #fff; border-color: #8ab4d6; }
    .action-icon-btn.toggle-off:hover { background: #d86c7b; color: #fff; border-color: #d86c7b; }
    .action-icon-btn.toggle-on:hover { background: #7ecfc0; color: #fff; border-color: #7ecfc0; }

    .table-pagination {
        padding: 16px 20px; display: flex; justify-content: space-between;
        align-items: center; border-top: 1px solid #edf2f6; background: #fcfdfe;
    }
    .pagination-info { font-size: 12px; color: #94a7b7; }

    /* 商品复选框——与购物车风格统一 */
    .goods-checkbox {
        transform: scale(1.3);
        accent-color: #79aec1;
        cursor: pointer;
        margin: 0;
        vertical-align: middle;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to   { opacity: 1; transform: translateY(0); }
    }
</style>

<div class="goods-manager-container">
    <!-- 顶部工具栏 -->
    <div class="table-tool-bar">
        <div class="search-box-wrap">
            <select id="categoryFilter" class="modern-input" style="width:130px;" onchange="doSearch()">
                <option value="">全部类型</option>
                <c:forEach var="cat" items="${categoryList}">
                    <option value="${cat.id}" ${filterCategoryId != null && filterCategoryId == cat.id ? 'selected' : ''}>${cat.name}</option>
                </c:forEach>
            </select>
            <select id="statusFilter" class="modern-input" style="width:110px;" onchange="doSearch()">
                <option value="">全部状态</option>
                <option value="1" ${filterStatus != null && filterStatus == 1 ? 'selected' : ''}>在售中</option>
                <option value="0" ${filterStatus != null && filterStatus == 0 ? 'selected' : ''}>已下架</option>
            </select>
            <input type="text" id="keywordInput" class="modern-input" placeholder="搜索商品关键词..." value="${keyword}" style="flex:1;" onkeypress="if(event.key==='Enter')doSearch()">
            <button type="button" onclick="doSearch()" class="modern-btn btn-primary-theme">
                <i class="fa fa-search"></i> 筛选
            </button>
        </div>

        <div style="display:flex; gap:10px;">
            <button type="button" onclick="batchOnSale()" class="modern-btn btn-mint-theme">
                <i class="fa fa-toggle-on"></i> 批量上架
            </button>
            <button type="button" onclick="batchOffSale()" class="modern-btn btn-accent-theme">
                <i class="fa fa-toggle-off"></i> 批量下架
            </button>
        </div>
    </div>

    <!-- 商品表格 -->
    <div class="goods-table-card">
        <table class="modern-table">
            <thead>
            <tr>
                <th style="width:44px;text-align:center;">
                    <input type="checkbox" id="selectAll" class="goods-checkbox" onclick="toggleAll(this)" title="全选/取消全选">
                </th>
                <th style="width:70px;">编号</th>
                <th>商品名称</th>
                <th style="width:100px;">分类</th>
                <th style="width:90px;">单价</th>
                <th style="width:70px;">销量</th>
                <th style="width:70px;">库存</th>
                <th style="width:90px;">运营状态</th>
                <th style="width:110px;text-align:center;">操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="item" items="${goodsList}">
                <c:set var="catName" value="${catNameMap[item.categoryId]}"/>
                <tr>
                    <td style="text-align:center;">
                        <input type="checkbox" class="goods-checkbox item-select" value="${item.id}">
                    </td>
                    <td>#${item.id}</td>
                    <td style="font-weight:600;color:#3b5266;">${item.keywords}</td>
                    <td><span class="badge" style="background:#dde8ef;color:#547e9e;font-size:11px;">${not empty catName ? catName : item.categoryId}</span></td>
                    <td style="color:#d86c7b;font-weight:700;">￥${item.price}</td>
                    <td>${item.sales}</td>
                    <td>${item.stock}</td>
                    <td>
                        <c:choose>
                            <c:when test="${item.status == 1}">
                                <span class="status-badge on-sale" onclick="toggleStatus(${item.id}, 'off')" title="点击下架">在售中</span>
                            </c:when>
                            <c:otherwise>
                                <span class="status-badge off-sale" onclick="toggleStatus(${item.id}, 'on')" title="点击上架">已下架</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="text-align:center;">
                        <a class="action-icon-btn" title="编辑" href="javascript:void(0)" onclick="editGoods(${item.id})"><i class="fa fa-edit"></i></a>
                        <c:choose>
                            <c:when test="${item.status == 1}">
                                <a class="action-icon-btn toggle-off" title="下架" href="javascript:void(0)" onclick="toggleStatus(${item.id}, 'off')"><i class="fa fa-toggle-on"></i></a>
                            </c:when>
                            <c:otherwise>
                                <a class="action-icon-btn toggle-on" title="上架" href="javascript:void(0)" onclick="toggleStatus(${item.id}, 'on')"><i class="fa fa-toggle-off"></i></a>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty goodsList}">
                <tr>
                    <td colspan="9" style="text-align:center;padding:50px 0;color:#94a7b7;">
                        <i class="fa fa-folder-open-o" style="font-size:32px;margin-bottom:10px;display:block;"></i>
                        暂无符合条件的商品
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>

        <div class="table-pagination">
            <div class="pagination-info">
                共 <b>${totalGoods != null ? totalGoods : 0}</b> 款商品
            </div>
        </div>
    </div>

    <!-- Toast 提示 -->
    <div id="goodsToast" style="position:fixed;top:20px;right:20px;z-index:9999;display:none;padding:12px 20px;border-radius:10px;color:#fff;font-size:14px;font-weight:600;box-shadow:0 4px 16px rgba(0,0,0,0.15);"></div>
</div>

<script>
(function() {
    var ctx = '${pageContext.request.contextPath}';

    function showToast(msg, type) {
        var t = document.getElementById('goodsToast');
        t.textContent = msg;
        t.style.display = 'block';
        t.style.background = type === 'success' ? '#7ecfc0' : type === 'error' ? '#d86c7b' : '#547e9e';
        setTimeout(function(){ t.style.display = 'none'; }, 2500);
    }

    window.doSearch = function() {
        var kw   = document.getElementById('keywordInput').value;
        var cat  = document.getElementById('categoryFilter').value;
        var stat = document.getElementById('statusFilter').value;
        var url  = ctx + '/adminGoods?action=list&keyword=' + encodeURIComponent(kw) + '&categoryId=' + cat + '&status=' + stat;
        // 直接用 fetch 加载搜索结果，不走 loadContent 链以避免 eval 上下文导致的 404
        var container = document.getElementById('mainContent');
        if (!container) { window.location.href = url; return; }
        container.innerHTML = '<div style="display:flex;justify-content:center;align-items:center;height:300px;"><div style="text-align:center;color:#79aec1;"><i class="fa fa-spinner fa-spin" style="font-size:32px;"></i><p style="margin-top:12px;">搜索中...</p></div></div>';
        fetch(url)
            .then(function(r) {
                if (!r.ok) throw new Error('HTTP ' + r.status);
                return r.text();
            })
            .then(function(html) {
                container.innerHTML = html;
                var scripts = container.querySelectorAll('script');
                for (var i = 0; i < scripts.length; i++) {
                    try { eval(scripts[i].textContent); } catch(e) { console.error('Script eval:', e); }
                }
            })
            .catch(function(err) {
                container.innerHTML = '<div style="text-align:center;padding:60px;color:#d86c7b;"><i class="fa fa-exclamation-triangle" style="font-size:36px;"></i><p style="margin-top:12px;">搜索请求失败: ' + err.message + '</p><p style="font-size:12px;color:#94a7b7;margin-top:4px;">URL: ' + url + '</p></div>';
            });
    };

    window.toggleStatus = function(id, action) {
        var act = action === 'on' ? 'onSale' : 'offSale';
        var msg = action === 'on' ? '确定要上架该商品吗？' : '确定要下架该商品吗？';
        if (!confirm(msg)) return;

        fetch(ctx + '/adminGoods', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'action=' + act + '&id=' + id
        })
        .then(function(r){
            if (!r.ok) throw new Error('HTTP ' + r.status);
            var ct = r.headers.get('content-type') || '';
            if (ct.indexOf('application/json') === -1) throw new Error('非JSON响应');
            return r.json();
        })
        .then(function(data){
            showToast(data.msg, data.success ? 'success' : 'error');
            if (data.success) setTimeout(function(){ doSearch(); }, 600);
        })
        .catch(function(e){ showToast('操作失败: ' + e.message, 'error'); });
    };

    window.editGoods = function(id) {
        showToast('编辑功能开发中 (ID:' + id + ')', 'info');
    };

    // 全选 / 取消全选
    window.toggleAll = function(selectAllCheckbox) {
        var checkboxes = document.querySelectorAll('.item-select');
        for (var i = 0; i < checkboxes.length; i++) {
            checkboxes[i].checked = selectAllCheckbox.checked;
        }
    };

    // 获取所有勾选的商品 ID
    function getSelectedIds() {
        var checked = document.querySelectorAll('.item-select:checked');
        var ids = [];
        for (var i = 0; i < checked.length; i++) {
            ids.push(checked[i].value);
        }
        return ids;
    }

    // 同步全选复选框状态
    function syncSelectAll() {
        var allCheckboxes = document.querySelectorAll('.item-select');
        var checkedCount = document.querySelectorAll('.item-select:checked').length;
        var selectAll = document.getElementById('selectAll');
        if (selectAll) {
            selectAll.checked = (allCheckboxes.length > 0 && checkedCount === allCheckboxes.length);
        }
    }

    // 绑定每个复选框的事件来同步全选按钮
    (function bindCheckboxEvents() {
        setTimeout(function() {
            var checkboxes = document.querySelectorAll('.item-select');
            for (var i = 0; i < checkboxes.length; i++) {
                checkboxes[i].addEventListener('change', syncSelectAll);
            }
        }, 100);
    })();

    // 批量上架
    window.batchOnSale = function() {
        var ids = getSelectedIds();
        if (ids.length === 0) {
            alert('请先勾选需要上架的商品！');
            return;
        }
        if (!confirm('确定要将已勾选的 ' + ids.length + ' 件商品批量上架吗？')) return;

        fetch(ctx + '/adminGoods', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'action=batchOnSale&ids=' + ids.join(',')
        })
        .then(function(r){
            if (!r.ok) throw new Error('HTTP ' + r.status);
            var ct = r.headers.get('content-type') || '';
            if (ct.indexOf('application/json') === -1) throw new Error('非JSON响应');
            return r.json();
        })
        .then(function(data){
            showToast(data.msg, data.success ? 'success' : 'error');
            if (data.success) setTimeout(function(){ doSearch(); }, 800);
        })
        .catch(function(e){ showToast('批量上架失败: ' + e.message, 'error'); });
    };

    // 批量下架
    window.batchOffSale = function() {
        var ids = getSelectedIds();
        if (ids.length === 0) {
            alert('请先勾选需要下架的商品！');
            return;
        }
        if (!confirm('确定要将已勾选的 ' + ids.length + ' 件商品批量下架吗？')) return;

        fetch(ctx + '/adminGoods', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'action=batchOffSale&ids=' + ids.join(',')
        })
        .then(function(r){
            if (!r.ok) throw new Error('HTTP ' + r.status);
            var ct = r.headers.get('content-type') || '';
            if (ct.indexOf('application/json') === -1) throw new Error('非JSON响应');
            return r.json();
        })
        .then(function(data){
            showToast(data.msg, data.success ? 'success' : 'error');
            if (data.success) setTimeout(function(){ doSearch(); }, 800);
        })
        .catch(function(e){ showToast('批量下架失败: ' + e.message, 'error'); });
    };
})();
</script>
