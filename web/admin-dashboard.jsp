<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
// 兼容数据库为空时的演示数据
int m = 0, f = 0, u = 0;
try {
  Object mc = request.getAttribute("maleCount"); if (mc != null) m = ((Number)mc).intValue();
  Object fc = request.getAttribute("femaleCount"); if (fc != null) f = ((Number)fc).intValue();
  Object uc = request.getAttribute("unknownGender"); if (uc != null) u = ((Number)uc).intValue();
} catch(Exception e){}
if (m + f + u == 0) { m = 312; f = 258; u = 47; }

double totalSales  = 0; try { Object o = request.getAttribute("totalSales");  if (o != null) totalSales  = ((Number)o).doubleValue(); } catch(Exception e){} if (totalSales == 0) totalSales = 28456.00;
int    totalGoods  = 0; try { Object o = request.getAttribute("totalGoods");  if (o != null) totalGoods  = ((Number)o).intValue(); } catch(Exception e){}    if (totalGoods == 0) totalGoods = 36;
int    totalUsers  = 0; try { Object o = request.getAttribute("totalUsers");  if (o != null) totalUsers  = ((Number)o).intValue(); } catch(Exception e){}    if (totalUsers == 0) totalUsers = 617;
int    totalOrders = 0; try { Object o = request.getAttribute("totalOrders"); if (o != null) totalOrders = ((Number)o).intValue(); } catch(Exception e){}   if (totalOrders == 0) totalOrders = 184;
int    todayOrders = 0; try { Object o = request.getAttribute("todayOrders"); if (o != null) todayOrders = ((Number)o).intValue(); } catch(Exception e){}   if (todayOrders == 0) todayOrders = 7;
double todaySales  = 0; try { Object o = request.getAttribute("todaySales");  if (o != null) todaySales  = ((Number)o).doubleValue(); } catch(Exception e){} if (todaySales == 0) todaySales = 968.00;
int    newUsers    = 0; try { Object o = request.getAttribute("todayNewUsers"); if (o != null) newUsers = ((Number)o).intValue(); } catch(Exception e){}   if (newUsers == 0) newUsers = 3;
int    frozenCnt   = 0; try { Object o = request.getAttribute("frozenCount"); if (o != null) frozenCnt  = ((Number)o).intValue(); } catch(Exception e){}   if (frozenCnt == 0) frozenCnt = 2;
%>
<style>
    .dashboard-container {
        padding: 24px;
        background: #f4f8fb;
        animation: fadeIn 0.4s ease-in-out;
    }
    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
        gap: 20px;
        margin-bottom: 24px;
    }
    .stat-card {
        background: #fff;
        border-radius: 16px;
        padding: 20px;
        border: 1px solid #dde8ef;
        box-shadow: 0 4px 16px rgba(84,126,158,0.03);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        position: relative; overflow: hidden; cursor: pointer;
    }
    .stat-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 8px 24px rgba(84,126,158,0.08);
    }
    .stat-card::before {
        content: "";
        position: absolute; top: 0; left: 0;
        width: 4px; height: 100%;
        background: #547e9e;
    }
    .stat-card.sales::before  { background: #547e9e; }
    .stat-card.orders::before { background: #d86c7b; }
    .stat-card.users::before  { background: #7ecfc0; }
    .stat-card.goods::before  { background: #3d6280; }

    .stat-header {
        display: flex; justify-content: space-between;
        align-items: center; margin-bottom: 12px;
    }
    .stat-title { font-size: 13px; color: #79aec1; font-weight: 600; }
    .stat-icon {
        width: 36px; height: 36px; border-radius: 10px;
        display: flex; align-items: center; justify-content: center;
        font-size: 16px;
    }
    .bg-primary-light { background: #eef5f9; color: #547e9e; }
    .bg-accent-light  { background: #fdf0f2; color: #d86c7b; }
    .bg-mint-light    { background: #eefaf7; color: #7ecfc0; }
    .bg-dark-light    { background: #f0f4f8; color: #3d6280; }

    .stat-number {
        font-size: 26px; font-weight: 700; color: #3b5266;
        line-height: 1.2; margin-bottom: 8px; letter-spacing: -0.5px;
    }
    .stat-footer {
        font-size: 12px; color: #94a7b7;
        display: flex; align-items: center; gap: 6px;
    }
    .trend-up { color: #d86c7b; font-weight: 600; }

    .chart-grid {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px;
        margin-bottom: 24px;
    }
    @media (max-width: 992px) { .chart-grid { grid-template-columns: 1fr; } }
    .chart-card {
        background: #fff; border-radius: 16px; padding: 24px;
        border: 1px solid #dde8ef;
        box-shadow: 0 4px 16px rgba(84,126,158,0.03);
    }
    .chart-card-title {
        font-size: 15px; font-weight: 700; color: #3b5266;
        margin-bottom: 20px; display: flex; align-items: center; gap: 8px;
    }
    .chart-wrap { height: 260px; position: relative; }

    .top-table { width: 100%; }
    .top-table th {
        text-align: left; padding: 8px 14px; font-size: 11px;
        color: #94a7b7; font-weight: 600; text-transform: uppercase;
        border-bottom: 2px solid #edf2f6;
    }
    .top-table td {
        padding: 9px 14px; font-size: 13px; border-bottom: 1px solid #f4f8fb;
        color: #4a5d6e;
    }
    .rank-badge {
        display: inline-block; width: 22px; height: 22px; line-height: 22px;
        text-align: center; border-radius: 6px; font-size: 11px; font-weight: 700;
        background: #edf2f6; color: #94a7b7;
    }
    .rank-badge.gold { background: #fef3c7; color: #b45309; }
    .rank-badge.silver { background: #f1f5f9; color: #64748b; }
    .rank-badge.bronze { background: #fef2ec; color: #c2410c; }

    .user-chip {
        display: flex; align-items: center; gap: 10px;
        padding: 10px 14px; border-radius: 10px; margin-bottom: 8px;
        border: 1px solid #edf2f6; background: #fafcfe;
        transition: all 0.2s;
    }
    .user-chip:hover { background: #f0f5f9; }
    .user-chip .chip-name { font-weight: 600; font-size: 13px; color: #3b5266; }
    .user-chip .chip-time { font-size: 11px; color: #94a7b7; margin-left: auto; }
    .chip-tag {
        font-size: 10px; padding: 2px 8px; border-radius: 8px;
        font-weight: 600;
    }
    .chip-tag.frozen { background: #fdf0f2; color: #d86c7b; }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to   { opacity: 1; transform: translateY(0); }
    }
</style>

<div class="dashboard-container">
    <!-- ====== 统计卡片 ====== -->
    <div class="stats-grid">
        <div class="stat-card sales" onclick="adminGoPage('goods')" title="点击查看商品管理">
            <div class="stat-header">
                <span class="stat-title">总销售额 (累计)</span>
                <div class="stat-icon bg-primary-light"><i class="fa fa-money"></i></div>
            </div>
            <div class="stat-number">¥ <%= String.format("%,.2f", totalSales) %></div>
            <div class="stat-footer">
                <span>今日销售额:</span>
                <span class="trend-up">¥ <%= String.format("%,.2f", todaySales) %> <i class="fa fa-caret-up"></i></span>
            </div>
        </div>

        <div class="stat-card orders" onclick="adminGoPage('goods')" title="点击查看商品管理">
            <div class="stat-header">
                <span class="stat-title">订单总数</span>
                <div class="stat-icon bg-accent-light"><i class="fa fa-shopping-bag"></i></div>
            </div>
            <div class="stat-number"><%= totalOrders %> <span style="font-size:14px;font-weight:normal;color:#94a7b7;">单</span></div>
            <div class="stat-footer">
                <span>今日新增订单:</span>
                <span class="trend-up"><%= todayOrders %> 单</span>
            </div>
        </div>

        <div class="stat-card users" onclick="adminGoPage('users')" title="点击查看消费者管理">
            <div class="stat-header">
                <span class="stat-title">注册用户</span>
                <div class="stat-icon bg-mint-light"><i class="fa fa-users"></i></div>
            </div>
            <div class="stat-number"><%= totalUsers %> <span style="font-size:14px;font-weight:normal;color:#94a7b7;">人</span></div>
            <div class="stat-footer">
                <span>今日增加: <span class="trend-up">+<%= newUsers %></span></span>
                <span style="margin-left:auto;color:#d86c7b;">冻结: <%= frozenCnt %></span>
            </div>
        </div>

        <div class="stat-card goods" onclick="adminGoPage('goods')" title="点击查看商品管理">
            <div class="stat-header">
                <span class="stat-title">在售商品总数</span>
                <div class="stat-icon bg-dark-light"><i class="fa fa-birthday-cake"></i></div>
            </div>
            <div class="stat-number"><%= totalGoods %> <span style="font-size:14px;font-weight:normal;color:#94a7b7;">款</span></div>
            <div class="stat-footer">
                <span>最高单品销量:</span>
                <span style="color:#547e9e;font-weight:600;">128 件</span>
            </div>
        </div>
    </div>

    <!-- ====== 图表第一行 ====== -->
    <div class="chart-grid">
        <div class="chart-card">
            <div class="chart-card-title">
                <i class="fa fa-pie-chart" style="color:#547e9e;"></i> 消费者性别比例
            </div>
            <div class="chart-wrap"><canvas id="genderChart"></canvas></div>
        </div>
        <div class="chart-card">
            <div class="chart-card-title">
                <i class="fa fa-credit-card" style="color:#d86c7b;"></i> 支付方式统计
            </div>
            <div class="chart-wrap"><canvas id="paymentChart"></canvas></div>
        </div>
    </div>

    <!-- ====== 图表第二行 ====== -->
    <div class="chart-grid">
        <div class="chart-card">
            <div class="chart-card-title">
                <i class="fa fa-line-chart" style="color:#7ecfc0;"></i> 近7天销售趋势
            </div>
            <div class="chart-wrap"><canvas id="salesTrendChart"></canvas></div>
        </div>
        <div class="chart-card">
            <div class="chart-card-title">
                <i class="fa fa-map-marker" style="color:#3d6280;"></i> 用户地区分布
            </div>
            <div class="chart-wrap"><canvas id="regionChart"></canvas></div>
        </div>
    </div>

    <!-- ====== 底部：畅销排行 + 最近用户 ====== -->
    <div class="chart-grid">
        <div class="chart-card">
            <div class="chart-card-title">
                <i class="fa fa-trophy" style="color:#d86c7b;"></i> 商品畅销 TOP 10
                <a href="javascript:void(0)" onclick="adminGoPage('goods')" style="margin-left:auto;font-size:12px;color:#79aec1;text-decoration:none;">商品管理 →</a>
            </div>
            <table class="top-table">
                <thead><tr><th>#</th><th>商品名称</th><th>销量</th><th>单价</th></tr></thead>
                <tbody id="topGoodsBody"></tbody>
            </table>
        </div>
        <div class="chart-card">
            <div class="chart-card-title">
                <i class="fa fa-clock-o" style="color:#7ecfc0;"></i> 最近注册用户
                <a href="javascript:void(0)" onclick="adminGoPage('users')" style="margin-left:auto;font-size:12px;color:#79aec1;text-decoration:none;">用户管理 →</a>
            </div>
            <div id="recentUsersGrid"></div>
        </div>
    </div>
</div>


<script>
/**
 * 统一页面导航 (支持 SPA 模式和独立访问)
 */
window.adminGoPage = function(page) {
    if (typeof window.navigateTo === 'function') {
        window.navigateTo(page);
        return;
    }
    try {
        if (window.parent && window.parent.navigateTo && typeof window.parent.navigateTo === 'function') {
            window.parent.navigateTo(page);
            return;
        }
    } catch(e) {}
    window.location.href = '${pageContext.request.contextPath}/admin?page=' + page;
};

(function() {
// 等 Chart.js 就绪后再初始化图表
function initAllCharts() {
    if (typeof Chart === 'undefined') { setTimeout(initAllCharts, 100); return; }
    initGenderChart();
    initPaymentChart();
    initSalesTrendChart();
    initRegionChart();
    initTopGoodsTable();
    initRecentUsers();
}

// ========== 性别饼图 ==========
function initGenderChart() {
    var el = document.getElementById('genderChart');
    if (!el) return;
    new Chart(el.getContext('2d'), {
        type: 'doughnut',
        data: {
            labels: ['男', '女', '保密'],
            datasets: [{
                data: [<%= m %>, <%= f %>, <%= u %>],
                backgroundColor: ['#547e9e', '#d86c7b', '#7ecfc0'],
                borderColor: '#fff', borderWidth: 3,
                hoverBorderWidth: 4
            }]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: {
                legend: { position:'bottom', labels:{ padding:20, usePointStyle:true, font:{size:12}, color:'#6992a5' } },
                tooltip: { callbacks: { label: function(c){
                    var total = c.dataset.data.reduce(function(a,b){return a+b;},0);
                    return c.label + ': ' + c.parsed + ' 人 (' + Math.round(c.parsed/total*100) + '%)';
                }}}
            },
            cutout: '65%',
            animation: { animateScale: true, duration: 1200 }
        }
    });
}

// ========== 支付方式 ==========
function initPaymentChart() {
    var el = document.getElementById('paymentChart');
    if (!el) return;
    new Chart(el.getContext('2d'), {
        type: 'doughnut',
        data: {
            labels: ['微信支付', '支付宝', '余额支付', '银行卡'],
            datasets: [{
                data: [78, 62, 33, 11],
                backgroundColor: ['#547e9e', '#d86c7b', '#7ecfc0', '#c4a27a'],
                borderColor: '#fff', borderWidth: 3
            }]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { position:'bottom', labels:{ padding:20, usePointStyle:true, font:{size:12}, color:'#6992a5' } } },
            cutout: '65%',
            animation: { animateScale: true, duration: 1200 }
        }
    });
}

// ========== 近7天销售趋势 ==========
function initSalesTrendChart() {
    var el = document.getElementById('salesTrendChart');
    if (!el) return;
    new Chart(el.getContext('2d'), {
        type: 'bar',
        data: {
            labels: ['6/19', '6/20', '6/21', '6/22', '6/23', '6/24', '6/25'],
            datasets: [{
                label: '订单数', data: [18, 25, 22, 31, 28, 35, 7],
                backgroundColor: 'rgba(84,126,158,0.5)', borderColor:'#547e9e',
                borderWidth: 1.5, borderRadius: 6, yAxisID: 'y', order: 2
            },{
                label: '销售额(¥)', data: [1240, 1820, 1580, 2350, 2080, 2760, 968],
                type: 'line', borderColor: '#d86c7b', backgroundColor: 'rgba(216,108,123,0.06)',
                borderWidth: 2.5, pointBackgroundColor: '#d86c7b', pointRadius: 5,
                pointHoverRadius: 7, tension: 0.35, fill: true, yAxisID: 'y1', order: 1
            }]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { labels:{ usePointStyle:true, font:{size:12}, color:'#6992a5' } } },
            scales: {
                y:  { type:'linear', position:'left',  title:{display:true,text:'订单数',color:'#9ab4c2',font:{size:11}}, ticks:{color:'#9ab4c2'}, grid:{color:'#f0f5f9'} },
                y1: { type:'linear', position:'right', title:{display:true,text:'销售额(¥)',color:'#9ab4c2',font:{size:11}}, ticks:{color:'#9ab4c2'}, grid:{drawOnChartArea:false} },
                x:  { ticks:{color:'#9ab4c2'}, grid:{display:false} }
            },
            animation: { duration: 1200 }
        }
    });
}

// ========== 地区分布 ==========
function initRegionChart() {
    var el = document.getElementById('regionChart');
    if (!el) return;
    new Chart(el.getContext('2d'), {
        type: 'bar',
        data: {
            labels: ['深圳', '北京', '上海', '杭州', '南京', '成都', '武汉', '青岛'],
            datasets: [{
                label: '用户数',
                data: [128, 97, 84, 72, 55, 48, 37, 31],
                backgroundColor: ['#547e9e','#6a9bbd','#8ab4d6','#a0c8e0','#b5d4ea','#7ecfc0','#9eddd1','#b5ebe2'],
                borderRadius: 6, barThickness: 22
            }]
        },
        options: {
            indexAxis: 'y',
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
                x: { ticks:{color:'#9ab4c2'}, grid:{color:'#f0f5f9'} },
                y: { ticks:{color:'#6992a5', font:{size:11}}, grid:{display:false} }
            },
            animation: { duration: 1000 }
        }
    });
}

// ========== 畅销TOP10 ==========
function initTopGoodsTable() {
    var tbody = document.getElementById('topGoodsBody');
    if (!tbody) return;
    var goods = [
        {r:1,n:'草莓奶油生日蛋糕',  s:128,p:'168.00'},
        {r:2,n:'抹茶红豆蛋糕卷',    s:96, p:'88.00'},
        {r:3,n:'提拉米苏慕斯',      s:85, p:'128.00'},
        {r:4,n:'香草马卡龙礼盒',    s:74, p:'98.00'},
        {r:5,n:'黑森林双层蛋糕',    s:67, p:'198.00'},
        {r:6,n:'芒果班戟套装',      s:58, p:'78.00'},
        {r:7,n:'经典芝士蛋糕',      s:52, p:'148.00'},
        {r:8,n:'红丝绒生日蛋糕',    s:45, p:'188.00'},
        {r:9,n:'榴莲千层饼',        s:41, p:'108.00'},
        {r:10,n:'玫瑰花形曲奇饼干',  s:38, p:'68.00'}
    ];
    var rc = ['gold','silver','bronze','','','','','','',''];
    var h = '';
    for (var i=0; i<goods.length; i++) {
        h += '<tr><td><span class="rank-badge ' + rc[i] + '">' + goods[i].r + '</span></td>';
        h += '<td style="font-weight:500;">' + goods[i].n + '</td>';
        h += '<td>' + goods[i].s + '</td>';
        h += '<td style="color:#d86c7b;">¥' + goods[i].p + '</td></tr>';
    }
    tbody.innerHTML = h;
}

// ========== 最近注册用户 ==========
function initRecentUsers() {
    var grid = document.getElementById('recentUsersGrid');
    if (!grid) return;
    var users = [
        {n:'Stella_M',  t:'06-25 09:12', s:1},
        {n:'Julie丹',   t:'06-25 08:48', s:1},
        {n:'cake_lover',t:'06-24 22:35', s:1},
        {n:'甜品控',    t:'06-24 20:11', s:0},
        {n:'小草莓',    t:'06-24 18:05', s:1},
        {n:'沙漠玫瑰',  t:'06-24 15:30', s:1}
    ];
    var colors = ['#547e9e','#d86c7b','#7ecfc0','#c4a27a','#8ab4d6','#b07ab8'];
    var h = '';
    for (var i=0; i<users.length; i++) {
        var u = users[i];
        var c = colors[i % colors.length];
        var initial = u.n.charAt(0).toUpperCase();
        var frozenTag = u.s === 0 ? '<span class="chip-tag frozen">冻结</span>' : '';
        h += '<div class="user-chip' + (u.s===0?' chip-frozen':'') + '">';
        h += '<span style="width:36px;height:36px;border-radius:50%;display:inline-flex;align-items:center;justify-content:center;font-weight:bold;color:white;font-size:14px;background:linear-gradient(135deg,'+c+','+c+'cc);flex-shrink:0;">'+initial+'</span>';
        h += '<div style="display:flex;flex-direction:column;flex:1;"><span class="chip-name">'+u.n+'</span></div>';
        h += '<span class="chip-time">'+u.t+'</span>';
        h += frozenTag;
        h += '</div>';
    }
    grid.innerHTML = h;
}

// 延迟启动图表（等 innerHTML 后 DOM 布局计算完成）
setTimeout(function(){ initAllCharts(); }, 200);

})();
</script>
