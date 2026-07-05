# -*- coding: utf-8 -*-
"""全面体检脚本 - 测试个人页面头像更换和数据库同步"""
import urllib.request
import urllib.parse
import http.cookiejar
import re
import sys
import subprocess
import json

BASE_URL = "http://localhost:8080/MycakeMall"
MYSQL_BIN = r"D:\mysql-8.0.25-winx64\bin\mysql.exe"

def mysql_query(sql):
    """执行MySQL查询并返回结果"""
    try:
        result = subprocess.run(
            [MYSQL_BIN, "-u", "root", "-p123456", "-e", sql],
            capture_output=True, text=True, timeout=10
        )
        return result.stdout.strip()
    except Exception as e:
        return f"ERROR: {e}"

print("=" * 60)
print("🔍 MyCakeMall 全面体检报告")
print("=" * 60)

# 创建 cookie jar
cj = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cj))

def fetch(url, data=None):
    """发送HTTP请求"""
    if data:
        data = urllib.parse.urlencode(data).encode('utf-8')
    req = urllib.request.Request(url, data=data)
    try:
        resp = opener.open(req, timeout=10)
        return resp.read().decode('utf-8', errors='replace'), resp.getcode(), resp.geturl()
    except urllib.error.HTTPError as e:
        return e.read().decode('utf-8', errors='replace'), e.code, e.geturl()
    except Exception as e:
        return f"EXCEPTION: {e}", 0, ""

print("\n📋 测试项 1: 主页访问")
html, code, url = fetch(f"{BASE_URL}/Patisserie")
print(f"   状态码: {code}, URL: {url}")
print(f"   页面标题: {'✅ 正常' if 'Stella' in html else '❌ 异常'}")
print(f"   页面大小: {len(html)} bytes")

print("\n📋 测试项 2: 用户登录 (stella)")
html, code, url = fetch(f"{BASE_URL}/login", {
    "username": "stella",
    "password": "jun060520",
    "loginRole": "user"
})
is_logged_in = "Patisserie" in url or code == 302
print(f"   状态码: {code}, 重定向到: {url}")
print(f"   登录结果: {'✅ 成功' if is_logged_in else '❌ 失败'}")

print("\n📋 测试项 3: 个人中心页面")
html, code, url = fetch(f"{BASE_URL}/profile")
print(f"   状态码: {code}")
has_profile = '个人中心' in html and 'stella' in html
print(f"   个人中心加载: {'✅ 正常' if has_profile else '❌ 异常'}")
if not has_profile and code == 200:
    print(f"   页面片段: {html[:300]}")

print("\n📋 测试项 4: 修改个人信息 - 电话")
old_phone = mysql_query("USE account; SELECT phone FROM user WHERE id=2;").split('\n')[-1].strip()
new_phone = "13912345678"
html, code, url = fetch(f"{BASE_URL}/profile", {
    "action": "updatePhone",
    "phone": new_phone
})
updated_phone = mysql_query("USE account; SELECT phone FROM user WHERE id=2;").split('\n')[-1].strip()
print(f"   旧电话: {old_phone}")
print(f"   请求新电话: {new_phone}")
print(f"   数据库实际电话: {updated_phone}")
print(f"   结果: {'✅ 同步成功' if updated_phone == new_phone else '❌ 同步失败'}")

print("\n📋 测试项 5: 修改个人信息 - 邮箱")
new_email = "test_update@stella.com"
html, code, url = fetch(f"{BASE_URL}/profile", {
    "action": "updateEmail",
    "email": new_email
})
updated_email = mysql_query("USE account; SELECT email FROM user WHERE id=2;").split('\n')[-1].strip()
print(f"   请求新邮箱: {new_email}")
print(f"   数据库实际邮箱: {updated_email}")
print(f"   结果: {'✅ 同步成功' if updated_email == new_email else '❌ 同步失败'}")

# 恢复原始邮箱
fetch(f"{BASE_URL}/profile", {"action": "updateEmail", "email": "stellablack528@gmail.com"})

print("\n📋 测试项 6: 修改个人信息 - 性别")
html, code, url = fetch(f"{BASE_URL}/profile", {
    "action": "updateGender",
    "gender": "2"  # 女
})
updated_gender = mysql_query("USE account; SELECT gender FROM user WHERE id=2;").split('\n')[-1].strip()
print(f"   请求性别: 2 (女)")
print(f"   数据库实际性别: {updated_gender}")
print(f"   结果: {'✅ 同步成功' if updated_gender == '2' else '❌ 同步失败'}")

print("\n📋 测试项 7: 修改个人信息 - 生日")
html, code, url = fetch(f"{BASE_URL}/profile", {
    "action": "updateBirthday",
    "birthday": "2000-05-20"
})
updated_birthday = mysql_query("USE account; SELECT birthday FROM user WHERE id=2;").split('\n')[-1].strip()
print(f"   请求生日: 2000-05-20")
print(f"   数据库实际生日: {updated_birthday}")
print(f"   结果: {'✅ 同步成功' if updated_birthday == '2000-05-20' else '❌ 同步失败'}")

# 恢复原始生日
fetch(f"{BASE_URL}/profile", {"action": "updateBirthday", "birthday": "2006-05-20"})

print("\n📋 测试项 8: 更换头像")
new_avatar = "/static/images/avatar1.svg"
html, code, url = fetch(f"{BASE_URL}/profile", {
    "action": "updateAvatar",
    "avatarPath": new_avatar
})
updated_avatar = mysql_query("USE account; SELECT avatar FROM user WHERE id=2;").split('\n')[-1].strip()
print(f"   请求头像: {new_avatar}")
print(f"   数据库实际头像: {updated_avatar}")
print(f"   结果: {'✅ 同步成功' if updated_avatar == new_avatar else '❌ 同步失败'}")

print("\n📋 测试项 9: 修改密码")
html, code, url = fetch(f"{BASE_URL}/profile", {
    "action": "updatePassword",
    "oldPwd": "jun060520",
    "newPwd": "jun060520"
})
print(f"   状态码: {code}")
print(f"   结果: {'✅ 密码修改成功（原地改相同密码）' if code == 302 else '❌ 异常'}")

print("\n📋 测试项 10: 头像文件可访问性")
html, code, url = fetch(f"{BASE_URL}/static/images/avatar1.svg")
print(f"   头像URL: {BASE_URL}/static/images/avatar1.svg")
print(f"   状态码: {code}")
content_type = "SVG" if "svg" in html.lower() or code == 200 else "NOT SVG"
print(f"   结果: {'✅ 可访问' if code == 200 else '❌ 不可访问'}")

print("\n📋 测试项 11: 购物车页面重定向修复验证")
html, code, url = fetch(f"{BASE_URL}/shopping")
print(f"   /shopping 状态码: {code}")
print(f"   结果: {'✅ 正常重定向' if code == 302 else '❌ 异常'}")

print("\n📋 测试项 12: profile.jsp 头像显示检查")
html, code, url = fetch(f"{BASE_URL}/profile")
avatar_in_page = "avatar1.svg" in html or "/static/images/avatar" in html
print(f"   页面包含头像引用: {'✅ 是' if avatar_in_page else '❌ 否'}")
# 检查是否还引用.png
has_png_reference = ".png" in html and "avatar" in html and "static/images" in html
print(f"   旧版.png引用存在: {'⚠️ 是（需清理）' if has_png_reference else '✅ 已清理'}")

print("\n📋 测试项 13: GoodsDao 支付统计修复验证")
pay_stats = mysql_query("USE account; SELECT pay_type, COUNT(*) FROM t_order GROUP BY pay_type;")
print(f"   订单支付方式统计:")
print(f"   {pay_stats}")

print("\n" + "=" * 60)
print("🏁 体检完成！")
print("=" * 60)

# 恢复数据
print("\n🔄 恢复测试数据...")
fetch(f"{BASE_URL}/profile", {"action": "updatePhone", "phone": old_phone if old_phone != 'NULL' else ''})
fetch(f"{BASE_URL}/profile", {"action": "updateGender", "gender": "0"})
print("   数据已恢复")
