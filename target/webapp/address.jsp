<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>地址管理 - Stella's Patisserie</title>
    <link rel="stylesheet" href="https://cdn.staticfile.org/twitter-bootstrap/3.3.7/css/bootstrap.min.css">
    <style>
        body { font-family: "Helvetica Neue", Helvetica, Arial, sans-serif; background-color: #fffafb; }
        .page-header { border-bottom: 2px solid #ff80ab; color: #ad1457; margin-top: 30px; }
        .address-container { background: #fff; padding: 30px; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); margin-bottom: 40px; }

        .address-card {
            border: 2px solid #f1e5db; border-radius: 10px; padding: 20px; margin-bottom: 20px;
            position: relative; transition: all 0.3s ease; background: #fafcfe;
        }
        .address-card:hover { border-color: #819bc7; box-shadow: 0 4px 12px rgba(129,155,199,0.15); transform: translateY(-2px); }
        .address-card.is-default { border-color: #ff80ab; background: #fff5f8; }

        .default-badge {
            position: absolute; top: -10px; right: 20px; background: #ff80ab; color: white;
            padding: 4px 12px; border-radius: 12px; font-size: 12px; font-weight: bold;
            box-shadow: 0 2px 5px rgba(255,128,171,0.4);
        }
        .addr-name { font-size: 18px; font-weight: bold; color: #455a64; margin-bottom: 10px; }
        .addr-phone { font-size: 14px; color: #819bc7; font-weight: bold; margin-left: 10px; }
        .addr-detail { color: #666; font-size: 14px; margin-bottom: 15px; line-height: 1.5; }
        .addr-actions { border-top: 1px dashed #e3edf7; padding-top: 15px; display: flex; justify-content: space-between; align-items: center; }
        .action-links a { color: #819bc7; text-decoration: none; margin-left: 15px; font-size: 13px; cursor: pointer; transition: 0.2s; }
        .action-links a:hover { color: #ad1457; }
        .action-links a.del-btn:hover { color: #d9534f; }
        .set-default-btn { font-size: 12px; color: #999; cursor: pointer; }
        .set-default-btn:hover { color: #ff80ab; }

        .btn-add-new {
            background-color: #819bc7; color: white; border: none; padding: 10px 25px; border-radius: 20px;
            font-size: 15px; font-weight: bold; box-shadow: 0 4px 10px rgba(129,155,199,0.3); transition: 0.3s;
        }
        .btn-add-new:hover { background-color: #6a88b5; color: white; }

        .modal-content { border-radius: 15px; border: none; }
        .modal-header { background: #fcf8f5; border-radius: 15px 15px 0 0; border-bottom: 2px solid #f1e5db; }

        /* 下拉选择框样式 */
        .addr-select { width: 100%; height: 34px; padding: 6px 12px; border: 1px solid #ccc; border-radius: 4px;
            background: #fff; font-size: 14px; color: #555; }
        .addr-select:focus { border-color: #819bc7; outline: none; box-shadow: 0 0 5px rgba(129,155,199,0.3); }
    </style>
</head>
<body>

<div class="container">
    <h2 class="page-header">
        <a href="profile" style="color: #819bc7; font-size: 18px; text-decoration: none;">
            <span class="glyphicon glyphicon-chevron-left"></span> 返回主页
        </a>
        <span style="margin-left: 15px; color: #819bc7;">收货地址管理</span>
    </h2>

    <div class="address-container">

        <c:if test="${not empty sessionScope.justSavedAddress}">
            <div style="background: #f0f4fa; border: 1px solid #d0daea; border-radius: 10px; padding: 15px 20px; margin-bottom: 20px; display: flex; align-items: center; justify-content: space-between;">
                <span style="color: #455a64; font-size: 14px;">
                    <span class="glyphicon glyphicon-ok-circle" style="color: #819bc7; margin-right: 6px;"></span>地址操作成功！
                </span>
                <a href="shoppingCar" style="display: inline-block; background: #819bc7; color: #fff; padding: 8px 22px;
                    border-radius: 20px; text-decoration: none; font-weight: bold; font-size: 14px;
                    box-shadow: 0 3px 10px rgba(129,155,199,0.35); transition: all 0.3s;"
                   onmouseover="this.style.background='#6a88b5'; this.style.boxShadow='0 4px 14px rgba(106,136,181,0.45)'"
                   onmouseout="this.style.background='#819bc7'; this.style.boxShadow='0 3px 10px rgba(129,155,199,0.35)'">
                    <span class="glyphicon glyphicon-shopping-cart"></span> 返回购物车
                </a>
            </div>
            <c:remove var="justSavedAddress" scope="session" />
        </c:if>

        <div class="row" style="margin-bottom: 25px;">
            <div class="col-md-6">
                <h4 style="color: #455a64; font-weight: bold; border-left: 4px solid #ff80ab; padding-left: 10px;">已保存的地址</h4>
            </div>
            <div class="col-md-6 text-right">
                <button class="btn btn-add-new" data-toggle="modal" data-target="#editAddressModal" onclick="openAddModal()">
                    <span class="glyphicon glyphicon-plus"></span> 新增收货地址
                </button>
            </div>
        </div>

        <div class="row">
            <c:choose>
                <c:when test="${empty sessionScope.addressList}">
                    <div class="col-md-12 text-center" style="padding: 50px 0; color: #999;">
                        <span class="glyphicon glyphicon-map-marker" style="font-size: 40px; color: #e3edf7; margin-bottom: 15px;"></span>
                        <p>您还没有添加过配送地址，赶快添加一个吧！</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach items="${sessionScope.addressList}" var="addr">
                        <div class="col-md-6">
                            <div class="address-card ${addr.isDefault == 1 ? 'is-default' : ''}">
                                <c:if test="${addr.isDefault == 1}">
                                    <div class="default-badge">默认地址</div>
                                </c:if>
                                <div class="addr-name">
                                    ${addr.receiverName} <span class="addr-phone">${addr.receiverPhone}</span>
                                </div>
                                <div class="addr-detail">
                                    ${addr.province} ${addr.city} ${addr.district}<br>
                                    ${addr.detailAddress}
                                </div>
                                <div class="addr-actions">
                                    <div>
                                        <c:if test="${addr.isDefault == 0}">
                                            <a onclick="setDefault(${addr.id})" class="set-default-btn">设为默认</a>
                                        </c:if>
                                    </div>
                                    <div class="action-links">
                                        <a onclick="openEditModal(${addr.id}, '${addr.receiverName}', '${addr.receiverPhone}', '${addr.province}', '${addr.city}', '${addr.district}', '${addr.detailAddress}')">
                                            <span class="glyphicon glyphicon-edit"></span> 修改
                                        </a>
                                        <a onclick="deleteAddress(${addr.id})" class="del-btn">
                                            <span class="glyphicon glyphicon-trash"></span> 删除
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- 新增/编辑地址模态框 -->
<div class="modal fade" id="editAddressModal" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/AddressServlet" method="post">
                <input type="hidden" name="action" id="formAction" value="add">
                <input type="hidden" name="addressId" id="formAddrId" value="">

                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title" id="modalTitle" style="color: #ad1457; font-weight: bold;">添加收货地址</h4>
                </div>
                <div class="modal-body" style="padding: 20px 30px;">
                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label>收货人姓名 *</label>
                            <input type="text" class="form-control" name="receiverName" id="modalName" required placeholder="如：Stella">
                        </div>
                        <div class="col-md-6 form-group">
                            <label>手机号码 *</label>
                            <input type="text" class="form-control" name="receiverPhone" id="modalPhone" required placeholder="11位手机号">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4 form-group">
                            <label>省份</label>
                            <select class="addr-select" name="province" id="modalProv" onchange="onProvinceChange()">
                                <option value="">请选择省份</option>
                            </select>
                        </div>
                        <div class="col-md-4 form-group">
                            <label>城市</label>
                            <select class="addr-select" name="city" id="modalCity" onchange="onCityChange()">
                                <option value="">请选择城市</option>
                            </select>
                        </div>
                        <div class="col-md-4 form-group">
                            <label>区/县</label>
                            <select class="addr-select" name="district" id="modalDist">
                                <option value="">请选择区/县</option>
                            </select>
                        </div>
                    </div>
                    <div class="form-group">
                        <label>详细门牌地址 *</label>
                        <textarea class="form-control" rows="2" name="detailAddress" id="modalDetail" required placeholder="如：中山大道西xxx号大学宿舍"></textarea>
                    </div>
                    <div class="checkbox">
                        <label style="color: #666; font-size: 13px;">
                            <input type="checkbox" name="isDefault" id="modalDefault" value="1"> 设为默认收货地址
                        </label>
                    </div>
                </div>
                <div class="modal-footer" style="border-top: none; padding-bottom: 25px;">
                    <button type="button" class="btn btn-default" data-dismiss="modal" style="border-radius: 20px;">取消</button>
                    <button type="submit" class="btn" style="background:#ff80ab; color:white; border-radius: 20px; padding: 6px 25px;">保存地址</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.staticfile.org/jquery/2.1.1/jquery.min.js"></script>
<script src="https://cdn.staticfile.org/twitter-bootstrap/3.3.7/js/bootstrap.min.js"></script>
<script>
    /* ========== 中国行政区划数据（省份-城市-区县 三级联动） ========== */
    var regionData = [
        { name: "北京市", cities: [
            { name: "北京市", districts: ["东城区","西城区","朝阳区","丰台区","石景山区","海淀区","顺义区","通州区","大兴区","房山区","昌平区","怀柔区","密云区","延庆区","平谷区","门头沟区"] }
        ]},
        { name: "天津市", cities: [
            { name: "天津市", districts: ["和平区","河东区","河西区","南开区","河北区","红桥区","东丽区","西青区","津南区","北辰区","武清区","宝坻区","滨海新区","宁河区","静海区","蓟州区"] }
        ]},
        { name: "上海市", cities: [
            { name: "上海市", districts: ["黄浦区","徐汇区","长宁区","静安区","普陀区","虹口区","杨浦区","浦东新区","闵行区","宝山区","嘉定区","金山区","松江区","青浦区","奉贤区","崇明区"] }
        ]},
        { name: "重庆市", cities: [
            { name: "重庆市", districts: ["渝中区","江北区","南岸区","九龙坡区","沙坪坝区","大渡口区","北碚区","渝北区","巴南区","涪陵区","长寿区","江津区","合川区","永川区","南川区","綦江区","大足区","璧山区","铜梁区","潼南区","荣昌区","万州区","梁平区","开州区"] }
        ]},
        { name: "河北省", cities: [
            { name: "石家庄市", districts: ["长安区","桥西区","新华区","裕华区","井陉矿区","藁城区","鹿泉区","栾城区","正定县","行唐县","灵寿县","高邑县","深泽县"] },
            { name: "唐山市", districts: ["路南区","路北区","古冶区","开平区","丰南区","丰润区","曹妃甸区","滦州市","迁安市","遵化市"] },
            { name: "秦皇岛市", districts: ["海港区","山海关区","北戴河区","抚宁区","昌黎县","卢龙县"] },
            { name: "邯郸市", districts: ["邯山区","丛台区","复兴区","峰峰矿区","肥乡区","永年区","武安市"] },
            { name: "保定市", districts: ["竞秀区","莲池区","满城区","清苑区","徐水区","定州市","涿州市","安国市","高碑店市"] },
            { name: "廊坊市", districts: ["广阳区","安次区","霸州市","三河市"] },
            { name: "沧州市", districts: ["新华区","运河区","任丘市","黄骅市","河间市"] },
            { name: "张家口市", districts: ["桥东区","桥西区","宣化区","下花园区","万全区","崇礼区"] },
            { name: "承德市", districts: ["双桥区","双滦区","鹰手营子矿区","平泉市"] },
            { name: "邢台市", districts: ["襄都区","信都区","任泽区","南和区","沙河市","南宫市"] },
            { name: "衡水市", districts: ["桃城区","冀州区","深州市"] }
        ]},
        { name: "山西省", cities: [
            { name: "太原市", districts: ["小店区","迎泽区","杏花岭区","尖草坪区","万柏林区","晋源区","古交市"] },
            { name: "大同市", districts: ["平城区","云冈区","新荣区","云州区"] },
            { name: "阳泉市", districts: ["城区","矿区","郊区","平定县","盂县"] },
            { name: "长治市", districts: ["潞州区","上党区","屯留区","潞城区"] },
            { name: "晋城市", districts: ["城区","高平市"] },
            { name: "晋中市", districts: ["榆次区","太谷区","介休市"] },
            { name: "运城市", districts: ["盐湖区","永济市","河津市"] },
            { name: "临汾市", districts: ["尧都区","侯马市","霍州市"] },
            { name: "吕梁市", districts: ["离石区","孝义市","汾阳市"] }
        ]},
        { name: "内蒙古自治区", cities: [
            { name: "呼和浩特市", districts: ["新城区","回民区","玉泉区","赛罕区"] },
            { name: "包头市", districts: ["昆都仑区","青山区","东河区","九原区","石拐区","白云鄂博矿区"] },
            { name: "鄂尔多斯市", districts: ["东胜区","康巴什区"] },
            { name: "赤峰市", districts: ["红山区","元宝山区","松山区"] },
            { name: "通辽市", districts: ["科尔沁区","霍林郭勒市"] },
            { name: "呼伦贝尔市", districts: ["海拉尔区","扎赉诺尔区","满洲里市","牙克石市","扎兰屯市"] }
        ]},
        { name: "辽宁省", cities: [
            { name: "沈阳市", districts: ["和平区","沈河区","大东区","皇姑区","铁西区","苏家屯区","浑南区","沈北新区","于洪区","辽中区","新民市"] },
            { name: "大连市", districts: ["中山区","西岗区","沙河口区","甘井子区","旅顺口区","金州区","普兰店区","瓦房店市","庄河市"] },
            { name: "鞍山市", districts: ["铁东区","铁西区","立山区","千山区","海城市"] },
            { name: "抚顺市", districts: ["新抚区","东洲区","望花区","顺城区"] },
            { name: "本溪市", districts: ["平山区","溪湖区","明山区","南芬区"] },
            { name: "锦州市", districts: ["古塔区","凌河区","太和区","凌海市","北镇市"] },
            { name: "营口市", districts: ["站前区","西市区","鲅鱼圈区","老边区","盖州市","大石桥市"] },
            { name: "丹东市", districts: ["元宝区","振兴区","振安区","东港市","凤城市"] }
        ]},
        { name: "吉林省", cities: [
            { name: "长春市", districts: ["南关区","宽城区","朝阳区","二道区","绿园区","双阳区","九台区","榆树市","德惠市","公主岭市"] },
            { name: "吉林市", districts: ["昌邑区","龙潭区","船营区","丰满区","蛟河市","桦甸市","舒兰市","磐石市"] },
            { name: "延边朝鲜族自治州", districts: ["延吉市","图们市","敦化市","珲春市","龙井市","和龙市"] }
        ]},
        { name: "黑龙江省", cities: [
            { name: "哈尔滨市", districts: ["道里区","南岗区","道外区","平房区","松北区","香坊区","呼兰区","阿城区","双城区","尚志市","五常市"] },
            { name: "齐齐哈尔市", districts: ["龙沙区","建华区","铁锋区","昂昂溪区","富拉尔基区","碾子山区","梅里斯达斡尔族区"] },
            { name: "大庆市", districts: ["萨尔图区","龙凤区","让胡路区","红岗区","大同区"] },
            { name: "牡丹江市", districts: ["东安区","阳明区","爱民区","西安区","绥芬河市","海林市","宁安市"] }
        ]},
        { name: "江苏省", cities: [
            { name: "南京市", districts: ["玄武区","秦淮区","建邺区","鼓楼区","浦口区","栖霞区","雨花台区","江宁区","六合区","溧水区","高淳区"] },
            { name: "苏州市", districts: ["姑苏区","虎丘区","吴中区","相城区","吴江区","常熟市","昆山市","太仓市","张家港市"] },
            { name: "无锡市", districts: ["梁溪区","锡山区","惠山区","滨湖区","新吴区","江阴市","宜兴市"] },
            { name: "常州市", districts: ["天宁区","钟楼区","新北区","武进区","金坛区","溧阳市"] },
            { name: "徐州市", districts: ["鼓楼区","云龙区","贾汪区","泉山区","铜山区","新沂市","邳州市"] },
            { name: "南通市", districts: ["崇川区","通州区","海门区","启东市","如皋市","海安市"] },
            { name: "扬州市", districts: ["广陵区","邗江区","江都区","仪征市","高邮市"] },
            { name: "镇江市", districts: ["京口区","润州区","丹徒区","丹阳市","扬中市","句容市"] },
            { name: "泰州市", districts: ["海陵区","高港区","姜堰区","靖江市","泰兴市","兴化市"] }
        ]},
        { name: "浙江省", cities: [
            { name: "杭州市", districts: ["上城区","拱墅区","西湖区","滨江区","萧山区","余杭区","临平区","钱塘区","富阳区","临安区","桐庐县","建德市"] },
            { name: "宁波市", districts: ["海曙区","江北区","北仑区","镇海区","鄞州区","奉化区","余姚市","慈溪市"] },
            { name: "温州市", districts: ["鹿城区","龙湾区","瓯海区","洞头区","瑞安市","乐清市"] },
            { name: "嘉兴市", districts: ["南湖区","秀洲区","海宁市","平湖市","桐乡市"] },
            { name: "湖州市", districts: ["吴兴区","南浔区","德清县","长兴县"] },
            { name: "绍兴市", districts: ["越城区","柯桥区","上虞区","诸暨市","嵊州市"] },
            { name: "金华市", districts: ["婺城区","金东区","义乌市","东阳市","永康市","兰溪市"] },
            { name: "台州市", districts: ["椒江区","黄岩区","路桥区","临海市","温岭市","玉环市"] }
        ]},
        { name: "安徽省", cities: [
            { name: "合肥市", districts: ["瑶海区","庐阳区","蜀山区","包河区","肥东县","肥西县","长丰县","庐江县","巢湖市"] },
            { name: "芜湖市", districts: ["镜湖区","鸠江区","弋江区","湾沚区","繁昌区","无为市"] },
            { name: "蚌埠市", districts: ["龙子湖区","蚌山区","禹会区","淮上区"] },
            { name: "马鞍山市", districts: ["花山区","雨山区","博望区","当涂县"] },
            { name: "安庆市", districts: ["迎江区","大观区","宜秀区","桐城市"] },
            { name: "黄山市", districts: ["屯溪区","黄山区","徽州区","歙县","休宁县"] }
        ]},
        { name: "福建省", cities: [
            { name: "福州市", districts: ["鼓楼区","台江区","仓山区","马尾区","晋安区","长乐区","福清市","闽侯县"] },
            { name: "厦门市", districts: ["思明区","湖里区","集美区","海沧区","同安区","翔安区"] },
            { name: "泉州市", districts: ["鲤城区","丰泽区","洛江区","泉港区","晋江市","石狮市","南安市"] },
            { name: "漳州市", districts: ["芗城区","龙文区","龙海区","长泰区"] },
            { name: "莆田市", districts: ["城厢区","涵江区","荔城区","秀屿区"] }
        ]},
        { name: "江西省", cities: [
            { name: "南昌市", districts: ["东湖区","西湖区","青云谱区","青山湖区","新建区","红谷滩区","南昌县","进贤县","安义县"] },
            { name: "九江市", districts: ["浔阳区","濂溪区","柴桑区","瑞昌市","共青城市"] },
            { name: "景德镇市", districts: ["昌江区","珠山区","乐平市"] },
            { name: "赣州市", districts: ["章贡区","南康区","赣县区","瑞金市"] },
            { name: "吉安市", districts: ["吉州区","青原区","井冈山市"] }
        ]},
        { name: "山东省", cities: [
            { name: "济南市", districts: ["历下区","市中区","槐荫区","天桥区","历城区","长清区","章丘区","济阳区","莱芜区","钢城区"] },
            { name: "青岛市", districts: ["市南区","市北区","黄岛区","崂山区","李沧区","城阳区","即墨区","胶州市","平度市","莱西市"] },
            { name: "淄博市", districts: ["张店区","淄川区","博山区","临淄区","周村区"] },
            { name: "烟台市", districts: ["芝罘区","福山区","牟平区","莱山区","蓬莱区","龙口市","莱阳市","莱州市"] },
            { name: "潍坊市", districts: ["潍城区","寒亭区","坊子区","奎文区","青州市","诸城市","寿光市","高密市"] },
            { name: "济宁市", districts: ["任城区","兖州区","曲阜市","邹城市"] },
            { name: "泰安市", districts: ["泰山区","岱岳区","新泰市","肥城市"] },
            { name: "临沂市", districts: ["兰山区","罗庄区","河东区"] }
        ]},
        { name: "河南省", cities: [
            { name: "郑州市", districts: ["中原区","二七区","管城回族区","金水区","上街区","惠济区","巩义市","荥阳市","新密市","新郑市","登封市"] },
            { name: "开封市", districts: ["龙亭区","顺河回族区","鼓楼区","禹王台区","祥符区"] },
            { name: "洛阳市", districts: ["老城区","西工区","瀍河回族区","涧西区","洛龙区","偃师区","孟津区"] },
            { name: "新乡市", districts: ["红旗区","卫滨区","凤泉区","牧野区","卫辉市","辉县市","长垣市"] },
            { name: "南阳市", districts: ["宛城区","卧龙区","邓州市"] },
            { name: "安阳市", districts: ["文峰区","北关区","殷都区","龙安区","林州市"] }
        ]},
        { name: "湖北省", cities: [
            { name: "武汉市", districts: ["武昌区","洪山区","江岸区","江汉区","硚口区","汉阳区","青山区","东西湖区","蔡甸区","江夏区","黄陂区","新洲区"] },
            { name: "宜昌市", districts: ["西陵区","伍家岗区","点军区","猇亭区","夷陵区","宜都市","当阳市","枝江市"] },
            { name: "襄阳市", districts: ["襄城区","樊城区","襄州区","枣阳市","宜城市"] },
            { name: "荆州市", districts: ["沙市区","荆州区","石首市","洪湖市","松滋市"] },
            { name: "黄冈市", districts: ["黄州区","麻城市","武穴市"] }
        ]},
        { name: "湖南省", cities: [
            { name: "长沙市", districts: ["芙蓉区","天心区","岳麓区","开福区","雨花区","望城区","长沙县","浏阳市","宁乡市"] },
            { name: "株洲市", districts: ["荷塘区","芦淞区","石峰区","天元区","醴陵市"] },
            { name: "湘潭市", districts: ["雨湖区","岳塘区","湘乡市","韶山市"] },
            { name: "衡阳市", districts: ["珠晖区","雁峰区","石鼓区","蒸湘区","南岳区","耒阳市","常宁市"] },
            { name: "岳阳市", districts: ["岳阳楼区","云溪区","君山区","汨罗市","临湘市"] },
            { name: "张家界市", districts: ["永定区","武陵源区","慈利县","桑植县"] }
        ]},
        { name: "广东省", cities: [
            { name: "广州市", districts: ["越秀区","海珠区","荔湾区","天河区","白云区","黄埔区","南沙区","番禺区","花都区","增城区","从化区"] },
            { name: "深圳市", districts: ["福田区","罗湖区","南山区","盐田区","宝安区","龙岗区","龙华区","坪山区","光明区"] },
            { name: "珠海市", districts: ["香洲区","斗门区","金湾区"] },
            { name: "汕头市", districts: ["龙湖区","金平区","濠江区","潮阳区","潮南区","澄海区","南澳县"] },
            { name: "佛山市", districts: ["禅城区","南海区","顺德区","高明区","三水区"] },
            { name: "东莞市", districts: ["莞城街道","南城街道","东城街道","万江街道","虎门镇","长安镇","厚街镇","松山湖"] },
            { name: "中山市", districts: ["石岐街道","东区街道","西区街道","南区街道","小榄镇","古镇镇"] },
            { name: "惠州市", districts: ["惠城区","惠阳区","博罗县","惠东县"] },
            { name: "江门市", districts: ["蓬江区","江海区","新会区","台山市","开平市","鹤山市","恩平市"] },
            { name: "湛江市", districts: ["赤坎区","霞山区","坡头区","麻章区","廉江市","雷州市"] },
            { name: "揭阳市", districts: ["榕城区","揭东区","普宁市","惠来县","揭西县"] },
            { name: "潮州市", districts: ["湘桥区","潮安区","饶平县"] }
        ]},
        { name: "广西壮族自治区", cities: [
            { name: "南宁市", districts: ["兴宁区","青秀区","江南区","西乡塘区","良庆区","邕宁区","武鸣区","横州市"] },
            { name: "柳州市", districts: ["城中区","鱼峰区","柳南区","柳北区","柳江区"] },
            { name: "桂林市", districts: ["秀峰区","叠彩区","象山区","七星区","雁山区","临桂区","荔浦市"] },
            { name: "北海市", districts: ["海城区","银海区","铁山港区","合浦县"] }
        ]},
        { name: "海南省", cities: [
            { name: "海口市", districts: ["秀英区","龙华区","琼山区","美兰区"] },
            { name: "三亚市", districts: ["海棠区","吉阳区","天涯区","崖州区"] },
            { name: "儋州市", districts: ["那大镇","白马井镇","洋浦经济开发区"] }
        ]},
        { name: "四川省", cities: [
            { name: "成都市", districts: ["锦江区","青羊区","金牛区","武侯区","成华区","龙泉驿区","青白江区","新都区","温江区","双流区","郫都区","新津区","都江堰市","彭州市","邛崃市","崇州市","简阳市"] },
            { name: "绵阳市", districts: ["涪城区","游仙区","安州区","江油市"] },
            { name: "泸州市", districts: ["江阳区","纳溪区","龙马潭区"] },
            { name: "宜宾市", districts: ["翠屏区","南溪区","叙州区"] },
            { name: "乐山市", districts: ["市中区","五通桥区","沙湾区","金口河区","峨眉山市"] }
        ]},
        { name: "贵州省", cities: [
            { name: "贵阳市", districts: ["南明区","云岩区","花溪区","乌当区","白云区","观山湖区","清镇市"] },
            { name: "遵义市", districts: ["红花岗区","汇川区","播州区","仁怀市","赤水市"] },
            { name: "安顺市", districts: ["西秀区","平坝区","普定县","镇宁布依族苗族自治县"] }
        ]},
        { name: "云南省", cities: [
            { name: "昆明市", districts: ["五华区","盘龙区","官渡区","西山区","东川区","呈贡区","晋宁区","安宁市"] },
            { name: "大理白族自治州", districts: ["大理市","祥云县","宾川县"] },
            { name: "丽江市", districts: ["古城区","玉龙纳西族自治县","永胜县"] },
            { name: "西双版纳傣族自治州", districts: ["景洪市","勐海县","勐腊县"] }
        ]},
        { name: "西藏自治区", cities: [
            { name: "拉萨市", districts: ["城关区","堆龙德庆区","达孜区","林周县","当雄县"] }
        ]},
        { name: "陕西省", cities: [
            { name: "西安市", districts: ["新城区","碑林区","莲湖区","灞桥区","未央区","雁塔区","阎良区","临潼区","长安区","高陵区","鄠邑区"] },
            { name: "咸阳市", districts: ["秦都区","杨陵区","渭城区","兴平市"] },
            { name: "宝鸡市", districts: ["渭滨区","金台区","陈仓区","凤翔区"] },
            { name: "延安市", districts: ["宝塔区","安塞区","子长市"] }
        ]},
        { name: "甘肃省", cities: [
            { name: "兰州市", districts: ["城关区","七里河区","西固区","安宁区","红古区"] },
            { name: "天水市", districts: ["秦州区","麦积区"] },
            { name: "敦煌市", districts: ["沙州镇","七里镇","莫高镇"] }
        ]},
        { name: "青海省", cities: [
            { name: "西宁市", districts: ["城中区","城东区","城西区","城北区","湟中区"] }
        ]},
        { name: "宁夏回族自治区", cities: [
            { name: "银川市", districts: ["兴庆区","西夏区","金凤区","灵武市"] }
        ]},
        { name: "新疆维吾尔自治区", cities: [
            { name: "乌鲁木齐市", districts: ["天山区","沙依巴克区","新市区","水磨沟区","头屯河区","达坂城区","米东区"] },
            { name: "克拉玛依市", districts: ["克拉玛依区","独山子区","白碱滩区","乌尔禾区"] }
        ]},
        { name: "香港特别行政区", cities: [
            { name: "香港", districts: ["中西区","湾仔区","东区","南区","油尖旺区","深水埗区","九龙城区","黄大仙区","观塘区","荃湾区","屯门区","元朗区","北区","大埔区","沙田区","西贡区","离岛区","葵青区"] }
        ]},
        { name: "澳门特别行政区", cities: [
            { name: "澳门", districts: ["花地玛堂区","花王堂区","望德堂区","大堂区","风顺堂区","嘉模堂区","路氹填海区"] }
        ]},
        { name: "台湾省", cities: [
            { name: "台北市", districts: ["中正区","大同区","中山区","松山区","大安区","万华区","信义区","士林区","北投区","内湖区","南港区","文山区"] },
            { name: "新北市", districts: ["板桥区","三重区","中和区","永和区","新庄区","新店区","土城区","芦洲区","汐止区","树林区","淡水区","三峡区","林口区"] },
            { name: "高雄市", districts: ["前金区","苓雅区","盐埕区","鼓山区","旗津区","前镇区","三民区","左营区","新兴区"] },
            { name: "台中市", districts: ["中区","东区","南区","西区","北区","西屯区","南屯区","北屯区","丰原区","大里区","太平区","清水区","沙鹿区","大甲区"] },
            { name: "台南市", districts: ["新营区","盐水区","白河区","柳营区","后壁区","东山区","麻豆区","下营区","六甲区","官田区","大内区","佳里区","学甲区","西港区"] }
        ]}
    ];

    /* ========== 初始化省份下拉框 ========== */
    function initProvinceSelect() {
        var prov = document.getElementById("modalProv");
        prov.innerHTML = '<option value="">请选择省份</option>';
        for (var i = 0; i < regionData.length; i++) {
            var opt = document.createElement("option");
            opt.value = regionData[i].name;
            opt.textContent = regionData[i].name;
            prov.appendChild(opt);
        }
    }

    /* ========== 省份切换 → 刷新城市列表 ========== */
    function onProvinceChange() {
        var provName = document.getElementById("modalProv").value;
        var city = document.getElementById("modalCity");
        var dist = document.getElementById("modalDist");

        city.innerHTML = '<option value="">请选择城市</option>';
        dist.innerHTML = '<option value="">请选择区/县</option>';

        if (!provName) return;

        var prov = findProvince(provName);
        if (!prov) return;

        for (var i = 0; i < prov.cities.length; i++) {
            var opt = document.createElement("option");
            opt.value = prov.cities[i].name;
            opt.textContent = prov.cities[i].name;
            city.appendChild(opt);
        }
    }

    /* ========== 城市切换 → 刷新区县列表 ========== */
    function onCityChange() {
        var provName = document.getElementById("modalProv").value;
        var cityName = document.getElementById("modalCity").value;
        var dist = document.getElementById("modalDist");

        dist.innerHTML = '<option value="">请选择区/县</option>';

        if (!provName || !cityName) return;

        var prov = findProvince(provName);
        if (!prov) return;

        var city = findCity(prov, cityName);
        if (!city) return;

        for (var i = 0; i < city.districts.length; i++) {
            var opt = document.createElement("option");
            opt.value = city.districts[i];
            opt.textContent = city.districts[i];
            dist.appendChild(opt);
        }
    }

    function findProvince(name) {
        for (var i = 0; i < regionData.length; i++) {
            if (regionData[i].name === name) return regionData[i];
        }
        return null;
    }

    function findCity(prov, name) {
        for (var i = 0; i < prov.cities.length; i++) {
            if (prov.cities[i].name === name) return prov.cities[i];
        }
        return null;
    }

    /* ========== 设置下拉框值为指定文本 → 模拟 select.value = xxx ========== */
    function setSelectValue(selectId, value) {
        var sel = document.getElementById(selectId);
        for (var i = 0; i < sel.options.length; i++) {
            if (sel.options[i].value === value) {
                sel.selectedIndex = i;
                return;
            }
        }
        // 如果值不在列表中，追加一个临时选项
        if (value) {
            var opt = document.createElement("option");
            opt.value = value;
            opt.textContent = value;
            opt.selected = true;
            sel.appendChild(opt);
        }
    }

    /* ========== 弹窗操作 ========== */
    function openAddModal() {
        document.getElementById("modalTitle").innerText = "添加收货地址";
        document.getElementById("formAction").value = "add";
        document.getElementById("formAddrId").value = "";
        document.getElementById("modalName").value = "";
        document.getElementById("modalPhone").value = "";
        document.getElementById("modalDetail").value = "";
        document.getElementById("modalDefault").checked = false;

        initProvinceSelect();
        document.getElementById("modalCity").innerHTML = '<option value="">请选择城市</option>';
        document.getElementById("modalDist").innerHTML = '<option value="">请选择区/县</option>';
    }

    function openEditModal(id, name, phone, prov, city, dist, detail) {
        document.getElementById("modalTitle").innerText = "修改收货地址";
        document.getElementById("formAction").value = "update";
        document.getElementById("formAddrId").value = id;
        document.getElementById("modalName").value = name;
        document.getElementById("modalPhone").value = phone;
        document.getElementById("modalDetail").value = detail;
        document.getElementById("modalDefault").checked = false;

        initProvinceSelect();
        setSelectValue("modalProv", prov);

        if (prov) {
            onProvinceChange();
            setSelectValue("modalCity", city);
        }

        if (prov && city) {
            onCityChange();
            setSelectValue("modalDist", dist);
        }

        $('#editAddressModal').modal('show');
    }

    function deleteAddress(id) {
        if (confirm("确定要删除这个地址吗？")) {
            window.location.href = "${pageContext.request.contextPath}/AddressServlet?action=delete&id=" + id;
        }
    }

    function setDefault(id) {
        window.location.href = "${pageContext.request.contextPath}/AddressServlet?action=setDefault&id=" + id;
    }

    /* ========== 页面加载时就初始化一次 ========== */
    initProvinceSelect();
</script>
</body>
</html>
