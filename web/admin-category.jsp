<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="pojo.Category, java.util.List" %>
<%!
private void renderCategory(javax.servlet.jsp.JspWriter out, Category node, int level) throws java.io.IOException {
    String lvTag = level <= 1 ? "tag-lv1" : (level == 2 ? "tag-lv2" : "tag-lv3");
    String iconCls = node.hasChildren() ? "icon-folder" : "icon-file";
    String lvName = level == 1 ? "一级" : (level == 2 ? "二级" : "三级");
    int childCount = node.hasChildren() && node.getChildren() != null ? node.getChildren().size() : 0;

    out.write("<div class=\"tree-node\" data-id=\"" + node.getId() + "\" data-pid=\"" + node.getParent_id() + "\" data-name=\"" + escapeHtml(node.getName()) + "\" data-level=\"" + level + "\" draggable=\"true\">");
    out.write("<div class=\"tree-node-row\" oncontextmenu=\"showContextMenu(event," + node.getId() + "," + node.getParent_id() + ",'" + escapeJs(node.getName()) + "'," + level + ")\">");
    if (node.hasChildren()) {
        out.write("<span class=\"tree-toggle\" onclick=\"toggleNode(this)\"><i class=\"fa fa-chevron-down\"></i></span>");
    } else {
        out.write("<span class=\"tree-toggle\" style=\"visibility:hidden;\"> </span>");
    }
    out.write("<span class=\"tree-icon " + iconCls + "\"><i class=\"fa fa-" + (node.hasChildren() ? "folder" : "file-text") + "\"></i></span>");
    out.write("<span class=\"tree-name\">" + escapeHtml(node.getName()) + "</span>");
    if (childCount > 0) {
        out.write("<span class=\"tree-child-count\">" + childCount + " 子分类</span>");
    }
    out.write("<span class=\"tree-level-tag " + lvTag + "\">" + lvName + "</span>");
    out.write("<span class=\"tree-actions\">");
    out.write("<button class=\"tree-action-btn add\" title=\"添加子分类\" onclick=\"event.stopPropagation();showAddModal(" + node.getId() + ")\"><i class=\"fa fa-plus\"></i></button>");
    out.write("<button class=\"tree-action-btn edit\" title=\"编辑\" onclick=\"event.stopPropagation();showEditModal(" + node.getId() + ",'" + escapeJs(node.getName()) + "'," + node.getParent_id() + ")\"><i class=\"fa fa-edit\"></i></button>");
    out.write("<button class=\"tree-action-btn del\" title=\"删除\" onclick=\"event.stopPropagation();deleteCategory(" + node.getId() + ",'" + escapeJs(node.getName()) + "')\"><i class=\"fa fa-trash\"></i></button>");
    out.write("</span></div>");

    if (node.hasChildren() && node.getChildren() != null) {
        out.write("<div class=\"tree-children\">");
        for (Category child : node.getChildren()) {
            renderCategory(out, child, level + 1);
        }
        out.write("</div>");
    }
    out.write("</div>");
}
private String escapeHtml(String s) {
    if (s == null) return "";
    return s.replace("&","&amp;").replace("<","&lt;").replace(">","&gt;").replace("\"","&quot;");
}
private String escapeJs(String s) {
    if (s == null) return "";
    return s.replace("\\","\\\\").replace("'","\\'").replace("\"","\\\"").replace("\n","\\n");
}
%>
<!-- ==================== 商品类型管理（增强版：拖拽+右键菜单） ==================== -->
<div class="cat-manage-container">

    <!-- 工具栏 -->
    <div class="cat-toolbar">
        <div class="toolbar-left">
            <button class="btn btn-primary btn-soft" onclick="showAddModal(0)">
                <i class="fa fa-plus"></i> 添加顶级分类
            </button>
            <button class="btn btn-mint btn-soft" onclick="expandAll()">
                <i class="fa fa-expand"></i> 展开全部
            </button>
            <button class="btn btn-default btn-soft" onclick="collapseAll()">
                <i class="fa fa-compress"></i> 折叠全部
            </button>
        </div>
        <div class="toolbar-right">
            <span class="tree-hint"><i class="fa fa-info-circle"></i> 拖拽节点可调整层级关系 · 右键显示快捷操作菜单</span>
        </div>
    </div>

    <!-- 树形展示区 -->
    <div class="tree-container">
        <div class="tree-header">
            <h4><i class="fa fa-sitemap"></i> 分类树形结构</h4>
            <span class="tree-count">共 <strong>${allCategories != null ? allCategories.size() : 0}</strong> 个分类节点</span>
        </div>

        <div class="tree-body" id="categoryTree">
            <c:choose>
            <c:when test="${not empty categoryTree}">
            <c:forEach items="${categoryTree}" var="root">
                <%
                    Category root = (Category) pageContext.getAttribute("root");
                    renderCategory(out, root, 1);
                %>
            </c:forEach>
            </c:when>
            <c:otherwise>
            <%-- 数据库无数据时渲染演示分类树 --%>
            <div id="demoCategoryTree"></div>
            </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- 操作说明 -->
    <div class="cat-guide">
        <h4><i class="fa fa-book"></i> 操作说明</h4>
        <ul>
            <li><strong>拖拽排序：</strong>按住节点拖动到目标分类上，即可调整层级关系</li>
            <li><strong>右键菜单：</strong>右键点击任意分类节点，弹出操作菜单（编辑/删除/添加子分类）</li>
            <li><strong>添加子分类：</strong>在选中节点下新增一个下级分类</li>
            <li><strong>编辑分类：</strong>修改分类名称和所属父级</li>
            <li><strong>删除限制：</strong>若该分类下有关联商品，禁止删除，需先处理商品关联</li>
        </ul>
    </div>
</div>

<!-- ========== 右键菜单 ========== -->
<div class="context-menu" id="contextMenu" style="display:none;">
    <div class="ctx-item" onclick="ctxAddChild()"><i class="fa fa-plus" style="color:#7ecfc0;"></i> 添加子分类</div>
    <div class="ctx-item" onclick="ctxEdit()"><i class="fa fa-edit" style="color:#547e9e;"></i> 编辑分类</div>
    <div class="ctx-divider"></div>
    <div class="ctx-item ctx-danger" onclick="ctxDelete()"><i class="fa fa-trash" style="color:#d86c7b;"></i> 删除分类</div>
</div>

<!-- ========== 添加/编辑模态框 ========== -->
<div class="modal-overlay" id="catModal" style="display:none;">
    <div class="modal-box modal-cat">
        <div class="modal-head">
            <h4 id="catModalTitle">添加分类</h4>
            <button class="modal-close" onclick="closeCatModal()">&times;</button>
        </div>
        <form id="catForm" onsubmit="submitCatForm(event)">
            <input type="hidden" name="action" value="">
            <input type="hidden" name="id" value="">
            <div class="modal-body">
                <div class="form-group">
                    <label>分类名称 *</label>
                    <input type="text" name="name" placeholder="请输入分类名称（如：生日蛋糕）" required maxlength="30" autocomplete="off">
                </div>
                <div class="form-group">
                    <label>父级分类</label>
                    <select name="parentId" id="catParentSelect"></select>
                </div>
            </div>
            <div class="modal-foot">
                <button type="button" class="btn btn-default" onclick="closeCatModal()">取消</button>
                <button type="submit" class="btn btn-primary">确认保存</button>
            </div>
        </form>
    </div>
</div>

<style>
/* 基础样式 */
.cat-manage-container { padding: 24px; max-width: 1100px; margin: 0 auto; }
.cat-toolbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; flex-wrap: wrap; gap: 10px; }
.toolbar-left, .toolbar-right { display: flex; align-items: center; gap: 8px; }
.tree-hint { font-size: 12px; color: #9ab4c2; background: #f4f8fb; padding: 6px 14px; border-radius: 20px; }

/* 按钮 */
.btn { display: inline-flex; align-items: center; gap: 6px; padding: 8px 18px; border: none; border-radius: 10px; font-size: 13px; font-weight: 600; cursor: pointer; transition: all 0.25s; text-decoration: none; }
.btn:hover { transform: translateY(-1px); }
.btn-primary { background: linear-gradient(135deg,#547e9e,#6a9bbd); color: #fff; }
.btn-primary:hover { box-shadow: 0 4px 12px rgba(84,126,158,0.3); }
.btn-mint { background: linear-gradient(135deg,#7ecfc0,#9eddd1); color: #fff; }
.btn-mint:hover { box-shadow: 0 4px 12px rgba(126,207,192,0.3); }
.btn-default { background: #e8f1f6; color: #547e9e; }
.btn-default:hover { background: #d4e3ec; }
.btn-sm { padding: 5px 12px; font-size: 12px; }
.btn-soft { box-shadow: 0 2px 6px rgba(0,0,0,0.06); }

/* 树形容器 */
.tree-container { background: #fff; border-radius: 16px; box-shadow: 0 4px 16px rgba(84,126,158,0.06); border: 1px solid #e8f1f6; overflow: hidden; margin-bottom: 24px; }
.tree-header { padding: 16px 22px; border-bottom: 1px solid #f0f5f9; display: flex; align-items: center; justify-content: space-between; }
.tree-header h4 { margin: 0; font-size: 15px; color: #3b5266; display: flex; align-items: center; gap: 8px; }
.tree-header h4 i { color: #547e9e; }
.tree-count { font-size: 12px; color: #9ab4c2; background: #f4f8fb; padding: 4px 12px; border-radius: 12px; }
.tree-count strong { color: #547e9e; }
.tree-body { padding: 12px 20px; min-height: 200px; }
.tree-empty { text-align: center; padding: 50px 20px; color: #b9c9d4; }

/* 树节点 */
.tree-node { user-select: none; position: relative; }
.tree-node.drag-over { outline: 2px dashed #547e9e; outline-offset: -2px; border-radius: 10px; background: #eaf3fb; }
.tree-node-row {
    display: flex; align-items: center; gap: 8px;
    padding: 9px 12px; border-radius: 10px; cursor: pointer;
    transition: all 0.2s; border: 1px solid transparent;
}
.tree-node-row:hover { background: #f4f8fb; border-color: #dde8ef; }
.tree-node-row.selected { background: #eaf3fb; border-color: #8ab4d6; }
.tree-toggle { width: 24px; height: 24px; display: flex; align-items: center; justify-content: center;
    border-radius: 6px; color: #79aec1; font-size: 10px; transition: all 0.2s; flex-shrink: 0; cursor: pointer; }
.tree-toggle:hover { background: #e8f1f6; color: #547e9e; }
.tree-toggle i { transition: transform 0.2s; }
.tree-toggle.collapsed i { transform: rotate(-90deg); }
.tree-icon { width: 28px; height: 28px; border-radius: 8px; display: flex; align-items: center; justify-content: center;
    font-size: 13px; flex-shrink: 0; color: #fff; }
.icon-folder { background: linear-gradient(135deg,#f5a623,#f7c04a); }
.icon-file { background: linear-gradient(135deg,#7ecfc0,#9eddd1); }
.tree-name { font-size: 14px; font-weight: 600; color: #3b5266; flex: 1; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.tree-child-count { font-size: 11px; color: #9ab4c2; flex-shrink: 0; }
.tree-level-tag { font-size: 10px; padding: 2px 8px; border-radius: 8px; font-weight: 500; flex-shrink: 0; }
.tag-lv1 { background: #eaf3fb; color: #547e9e; }
.tag-lv2 { background: #fef5f5; color: #d86c7b; }
.tag-lv3 { background: #f0faf8; color: #52a88a; }
.tree-actions { display: none; gap: 3px; flex-shrink: 0; }
.tree-node-row:hover .tree-actions { display: flex; }
.tree-action-btn { width: 28px; height: 28px; border: none; border-radius: 6px; cursor: pointer; font-size: 11px; display: flex; align-items: center; justify-content: center; transition: all 0.15s; }
.tree-action-btn.edit { background: #eaf3fb; color: #547e9e; } .tree-action-btn.edit:hover { background: #547e9e; color: #fff; }
.tree-action-btn.add { background: #f0faf8; color: #7ecfc0; } .tree-action-btn.add:hover { background: #7ecfc0; color: #fff; }
.tree-action-btn.del { background: #fef5f5; color: #d86c7b; } .tree-action-btn.del:hover { background: #d86c7b; color: #fff; }
.tree-children { margin-left: 30px; padding-left: 12px; border-left: 2px dashed #e8f1f6; }
.tree-children.collapsed { display: none; }

/* 操作说明 */
.cat-guide { background: #fff; border-radius: 16px; padding: 22px 26px; box-shadow: 0 4px 16px rgba(84,126,158,0.06); border: 1px solid #e8f1f6; }
.cat-guide h4 { font-size: 15px; color: #3b5266; margin-bottom: 12px; display: flex; align-items: center; gap: 8px; }
.cat-guide h4 i { color: #f5a623; }
.cat-guide ul { list-style: none; padding: 0; margin: 0; }
.cat-guide li { padding: 7px 0; border-bottom: 1px dashed #f0f5f9; font-size: 13px; color: #6992a5; line-height: 1.6; }
.cat-guide li:last-child { border-bottom: none; }
.cat-guide strong { color: #3b5266; }

/* 右键菜单 */
.context-menu { position: fixed; background: #fff; border-radius: 12px; box-shadow: 0 8px 32px rgba(0,0,0,0.14); border: 1px solid #e8f1f6; padding: 6px; z-index: 10000; min-width: 180px; animation: ctxIn 0.15s ease; }
@keyframes ctxIn { from{opacity:0;transform:scale(0.92);} to{opacity:1;transform:scale(1);} }
.ctx-item { padding: 10px 16px; border-radius: 8px; cursor: pointer; font-size: 13px; color: #3b5266; display: flex; align-items: center; gap: 10px; transition: all 0.15s; }
.ctx-item:hover { background: #f4f8fb; }
.ctx-item.ctx-danger:hover { background: #fef5f5; }
.ctx-divider { height: 1px; background: #f0f5f9; margin: 4px 8px; }

/* 模态框 */
.modal-overlay { position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(44,62,80,0.45); z-index: 9999; display: flex; align-items: center; justify-content: center; backdrop-filter: blur(4px); }
.modal-box { background: #fff; border-radius: 18px; width: 480px; max-width: 90%; box-shadow: 0 20px 60px rgba(0,0,0,0.15); overflow: hidden; animation: modalIn 0.25s ease; }
@keyframes modalIn { from{opacity:0;transform:scale(0.95) translateY(10px);} to{opacity:1;transform:scale(1) translateY(0);} }
.modal-head { padding: 18px 24px; border-bottom: 2px solid #f0f5f9; display:flex; align-items:center; justify-content:space-between; }
.modal-head h4 { margin: 0; font-size: 16px; color: #3b5266; font-weight: 700; }
.modal-close { background:none;border:none;font-size:24px;color:#b9c9d4;cursor:pointer;line-height:1;padding:0 4px;transition:color 0.2s;}
.modal-close:hover { color: #d86c7b; }
.modal-body { padding: 24px; }
.modal-foot { padding: 16px 24px; background: #fafdfc; border-top: 1px solid #f0f5f9; display:flex; justify-content:flex-end; gap: 10px; }
.form-group { margin-bottom: 16px; }
.form-group label { display: block; font-size: 11px; font-weight: 600; color: #9ab4c2; margin-bottom: 6px; letter-spacing: 0.5px; text-transform: uppercase; }
.form-group input, .form-group select { width: 100%; padding: 10px 14px; border: 1.5px solid #dde8ef; border-radius: 10px; font-size: 14px; color: #3b5266; outline: none; transition: all 0.2s; background: #fff; }
.form-group input:focus, .form-group select:focus { border-color: #547e9e; box-shadow: 0 0 0 3px rgba(84,126,158,0.08); }

/* 拖拽提示 */
.drag-ghost { opacity: 0.5; background: #eaf3fb !important; border: 2px dashed #547e9e !important; border-radius: 10px; }
</style>


<script>
(function(){
var ctx = '${pageContext.request.contextPath}';
var ctxTarget = null; // 右键选中的节点信息

// ========== 右键菜单 ==========
window.showContextMenu = function(e, id, pid, name, level) {
    e.preventDefault();
    ctxTarget = { id: id, pid: pid, name: name, level: level };
    var menu = document.getElementById('contextMenu');
    if (!menu) return;
    menu.style.display = 'block';
    menu.style.left = (e.pageX + 5) + 'px';
    menu.style.top = (e.pageY + 5) + 'px';

    setTimeout(function(){
        var rect = menu.getBoundingClientRect();
        if (rect.right > window.innerWidth) menu.style.left = (e.pageX - rect.width - 5) + 'px';
        if (rect.bottom > window.innerHeight) menu.style.top = (e.pageY - rect.height - 5) + 'px';
    }, 0);
};
window.ctxAddChild = function() { window.hideContext(); window.showAddModal(ctxTarget.id); };
window.ctxEdit = function() { window.hideContext(); window.showEditModal(ctxTarget.id, ctxTarget.name, ctxTarget.pid); };
window.ctxDelete = function() { window.hideContext(); window.deleteCategory(ctxTarget.id, ctxTarget.name); };
window.hideContext = function() {
    var menu = document.getElementById('contextMenu');
    if (menu) menu.style.display = 'none';
};

// ========== 拖拽 ==========
function initSortable() {
    var treeBody = document.getElementById('categoryTree');
    if (!treeBody) return;
    try {
        var sortable = new Sortable(treeBody, {
            group: 'categories',
            animation: 200,
            handle: '.tree-node-row',
            ghostClass: 'drag-ghost',
            onEnd: function(evt) {
                var draggedId = evt.item.dataset.id;
                var targetEl = evt.to.closest('.tree-node');
                var newParentId = targetEl ? targetEl.dataset.id : '0';
                if (draggedId == newParentId) return;
                fetch(ctx + '/adminCategory', {
                    method: 'POST',
                    headers: {'Content-Type':'application/x-www-form-urlencoded'},
                    body: 'action=move&id=' + draggedId + '&newParentId=' + newParentId
                }).then(function(r){ return r.json(); }).then(function(result){
                    if (!result.success) alert(result.msg);
                }).catch(function(err){
                    alert('移动失败，请刷新后重试');
                });
            }
        });
    } catch(e) {
        console.log('Sortable 未加载，拖拽功能不可用:', e.message);
    }
}
// 延迟初始化拖拽（等待 Sortable 库就绪）
setTimeout(function(){
    if (typeof Sortable !== 'undefined') {
        initSortable();
    } else {
        // 动态加载 Sortable
        var script = document.createElement('script');
        script.src = 'https://cdn.bootcdn.net/ajax/libs/Sortable/1.15.0/Sortable.min.js';
        script.onload = initSortable;
        document.head.appendChild(script);
    }
}, 50);

// ========== 展开/折叠 ==========
window.toggleNode = function(btn) {
    var nodeRow = btn.closest('.tree-node');
    var children = nodeRow.querySelector(':scope > .tree-children');
    if (children) {
        children.classList.toggle('collapsed');
        btn.classList.toggle('collapsed');
    }
};
window.expandAll = function() {
    document.querySelectorAll('.tree-children').forEach(function(el){ el.classList.remove('collapsed'); });
    document.querySelectorAll('.tree-toggle').forEach(function(el){ el.classList.remove('collapsed'); });
};
window.collapseAll = function() {
    document.querySelectorAll('.tree-children').forEach(function(el){ el.classList.add('collapsed'); });
    document.querySelectorAll('.tree-toggle').forEach(function(el){ el.classList.add('collapsed'); });
};

// ========== 模态框 ==========
window.showAddModal = function(parentId) {
    var modalTitle = document.getElementById('catModalTitle');
    if (modalTitle) modalTitle.textContent = (parentId === 0) ? '添加顶级分类' : '添加子分类';
    var actionInput = document.querySelector('#catForm input[name="action"]');
    var idInput = document.querySelector('#catForm input[name="id"]');
    var nameInput = document.querySelector('#catForm input[name="name"]');
    if (actionInput) actionInput.value = 'add';
    if (idInput) idInput.value = '';
    if (nameInput) nameInput.value = '';
    fillParentSelect(parentId);
    var modal = document.getElementById('catModal');
    if (modal) modal.style.display = 'flex';
};
window.showEditModal = function(id, currentName, currentPid) {
    var modalTitle = document.getElementById('catModalTitle');
    if (modalTitle) modalTitle.textContent = '编辑分类';
    var actionInput = document.querySelector('#catForm input[name="action"]');
    var idInput = document.querySelector('#catForm input[name="id"]');
    var nameInput = document.querySelector('#catForm input[name="name"]');
    if (actionInput) actionInput.value = 'update';
    if (idInput) idInput.value = id;
    if (nameInput) nameInput.value = currentName;
    fillParentSelect(currentPid, id);
    var modal = document.getElementById('catModal');
    if (modal) modal.style.display = 'flex';
};
window.closeCatModal = function() {
    var modal = document.getElementById('catModal');
    if (modal) modal.style.display = 'none';
};

function fillParentSelect(selectedPid, excludeId) {
    var sel = document.getElementById('catParentSelect');
    if (!sel) return;
    sel.innerHTML = '<option value="0">— 顶级分类（无父级） —</option>';
    var nodes = document.querySelectorAll('.tree-node');
    nodes.forEach(function(n){
        var id = n.dataset.id;
        if (id == excludeId) return;
        var nameEl = n.querySelector('.tree-name');
        var name = nameEl ? nameEl.textContent : '';
        if (!name.trim()) return;
        var opt = document.createElement('option');
        opt.value = id; opt.textContent = name.trim();
        if (id == selectedPid) opt.selected = true;
        sel.appendChild(opt);
    });
}

window.submitCatForm = function(e) {
    e.preventDefault();
    var form = document.querySelector('#catForm');
    if (!form) return;
    var data = new FormData(form);
    fetch(ctx + '/adminCategory', { method:'POST', body:data })
        .then(function(r){ return r.json(); })
        .then(function(result){
            alert(result.msg);
            if (result.success) { window.closeCatModal(); location.reload(); }
        })
        .catch(function(err){
            alert('操作失败，请重试');
        });
};

window.deleteCategory = function(id, name) {
    if (!confirm('确定要删除分类「' + name + '」吗？\n\n注意：若该分类下有商品将无法删除！')) return;
    fetch(ctx + '/adminCategory', {
        method:'POST',
        headers:{'Content-Type':'application/x-www-form-urlencoded'},
        body:'action=delete&id=' + id
    })
    .then(function(r){ return r.json(); })
    .then(function(result){
        alert(result.msg);
        if (result.success) location.reload();
    })
    .catch(function(err){
        alert('删除失败，请重试');
    });
};

// 点击空白关闭右键菜单
document.addEventListener('click', function(e){
    if (!e.target.closest('.context-menu')) window.hideContext();
    if (e.target.id === 'catModal') window.closeCatModal();
});
document.addEventListener('contextmenu', function(e){
    if (!e.target.closest('.tree-node-row')) window.hideContext();
});

// ========== 演示分类树渲染（数据库无数据时使用）==========
(function renderDemoTree() {
    var container = document.getElementById('demoCategoryTree');
    if (!container) return; // 有真实数据时此节点不存在

    // 蛋糕甜品商城分类示例数据
    var demoCategories = [
        { id:1, name:'生日蛋糕', icon:'birthday-cake', tag:'一级', children:[
            { id:11, name:'水果奶油生日蛋糕', icon:'leaf', tag:'二级', children:[] },
            { id:12, name:'巧克力生日蛋糕',   icon:'leaf', tag:'二级', children:[] },
            { id:13, name:'定制创意蛋糕',     icon:'leaf', tag:'二级', children:[] }
        ]},
        { id:2, name:'烘焙甜点', icon:'cutlery', tag:'一级', children:[
            { id:21, name:'马卡龙礼盒', icon:'leaf', tag:'二级', children:[
                { id:211, name:'经典口味马卡龙', icon:'circle', tag:'三级', children:[] },
                { id:212, name:'季节限定马卡龙', icon:'circle', tag:'三级', children:[] }
            ]},
            { id:22, name:'曲奇饼干', icon:'leaf', tag:'二级', children:[] },
            { id:23, name:'泡芙',     icon:'leaf', tag:'二级', children:[] }
        ]},
        { id:3, name:'蛋糕卷', icon:'circle', tag:'一级', children:[
            { id:31, name:'抹茶蛋糕卷', icon:'leaf', tag:'二级', children:[] },
            { id:32, name:'草莓蛋糕卷', icon:'leaf', tag:'二级', children:[] }
        ]},
        { id:4, name:'慕斯蛋糕', icon:'circle', tag:'一级', children:[
            { id:41, name:'芒果慕斯',   icon:'leaf', tag:'二级', children:[] },
            { id:42, name:'提拉米苏',   icon:'leaf', tag:'二级', children:[] },
            { id:43, name:'芝士慕斯',   icon:'leaf', tag:'二级', children:[] }
        ]},
        { id:5, name:'网红甜品', icon:'star', tag:'一级', children:[
            { id:51, name:'脏脏包',     icon:'leaf', tag:'二级', children:[] },
            { id:52, name:'千层蛋糕',   icon:'leaf', tag:'二级', children:[] }
        ]},
        { id:6, name:'节日礼盒', icon:'gift', tag:'一级', children:[
            { id:61, name:'七夕情人节礼盒', icon:'leaf', tag:'二级', children:[] },
            { id:62, name:'圣诞限定礼盒',   icon:'leaf', tag:'二级', children:[] },
            { id:63, name:'母亲节精选礼盒', icon:'leaf', tag:'二级', children:[] }
        ]}
    ];

    var tagColors = { '一级':'#547e9e', '二级':'#7ecfc0', '三级':'#c4a27a' };

    function buildNodeHtml(node, level) {
        var hasChildren = node.children && node.children.length > 0;
        var tagStyle = 'background:' + (tagColors[node.tag]||'#999') + '22;color:' + (tagColors[node.tag]||'#999') + ';border:1px solid ' + (tagColors[node.tag]||'#999') + '44;font-size:11px;padding:1px 7px;border-radius:10px;margin-left:6px;';
        var html = '<div class="tree-node" data-id="' + node.id + '" data-level="' + level + '">'
                 + '<div class="tree-node-row" style="display:flex;align-items:center;padding:8px 12px;border-radius:8px;cursor:pointer;transition:background 0.15s;" '
                 + 'onmouseover="this.style.background=\'#f0f7fc\'" onmouseout="this.style.background=\'\'">';

        // 折叠箭头
        if (hasChildren) {
            html += '<span class="tree-toggle" onclick="var c=this.closest(\'.tree-node\').querySelector(\'.tree-children\');if(c){var open=c.style.display!==\'none\';c.style.display=open?\'none\':\'\';this.querySelector(\'i\').className=open?\'fa fa-chevron-right\':\'fa fa-chevron-down\';}" style="width:20px;height:20px;display:inline-flex;align-items:center;justify-content:center;cursor:pointer;color:#9ab4c2;margin-right:4px;">'
                  + '<i class="fa fa-chevron-down"></i></span>';
        } else {
            html += '<span style="width:20px;display:inline-block;"></span>';
        }

        // 图标
        var iconColor = level===1 ? '#f4b87c' : (level===2 ? '#7ecfc0' : '#aac8d8');
        html += '<span style="color:' + iconColor + ';margin-right:8px;font-size:15px;">'
             + '<i class="fa fa-' + (hasChildren ? 'folder' : 'file-text-o') + '"></i></span>';

        // 名称
        html += '<span class="tree-name" style="flex:1;font-size:14px;color:#3a5a72;font-weight:' + (level===1?'600':'400') + ';">' + node.name + '</span>';

        // 子分类数
        if (hasChildren) {
            html += '<span style="font-size:11px;color:#9ab4c2;margin-right:6px;">' + node.children.length + ' 子分类</span>';
        }

        // 层级标签
        html += '<span style="' + tagStyle + '">' + node.tag + '</span>';

        // 操作按钮
        html += '<span class="tree-actions" style="margin-left:8px;opacity:0;transition:opacity 0.2s;" onmouseover="this.style.opacity=1" onmouseout="this.style.opacity=0">'
             + '<button class="tree-action-btn add" title="添加子分类" onclick="event.stopPropagation();showAddModal(' + node.id + ')"><i class="fa fa-plus"></i></button>'
             + '<button class="tree-action-btn edit" title="编辑" onclick="event.stopPropagation()"><i class="fa fa-edit"></i></button>'
             + '<button class="tree-action-btn del" title="删除" onclick="event.stopPropagation()"><i class="fa fa-trash"></i></button>'
             + '</span>';

        html += '</div>';

        // 子节点
        if (hasChildren) {
            html += '<div class="tree-children" style="padding-left:28px;">';
            node.children.forEach(function(child) {
                html += buildNodeHtml(child, level + 1);
            });
            html += '</div>';
        }

        html += '</div>';
        return html;
    }

    var treeHtml = demoCategories.map(function(cat){ return buildNodeHtml(cat, 1); }).join('');
    container.innerHTML = treeHtml;

    // 鼠标悬停时显示操作按钮
    container.querySelectorAll('.tree-node-row').forEach(function(row) {
        var btns = row.querySelector('.tree-actions');
        if (!btns) return;
        row.addEventListener('mouseenter', function(){ btns.style.opacity = '1'; });
        row.addEventListener('mouseleave', function(){ btns.style.opacity = '0'; });
    });
})();

})();
</script>
