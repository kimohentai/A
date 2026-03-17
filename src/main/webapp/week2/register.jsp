<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>用户注册</title>
    <!-- 引入JQuery（CDN方式，无需本地下载） -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        // JQuery表单验证
        $(function() {
            // 提交表单时触发验证
            $("#registerForm").submit(function(e) {
                // 1. 用户名验证（必填）
                var username = $("#username").val().trim();
                if (username === "") {
                    alert("用户名不能为空！");
                    $("#username").focus();
                    return false; // 阻止表单提交
                }

                // 2. 密码验证（必填，长度≥8）
                var password = $("#password").val().trim();
                if (password === "" || password.length < 8) {
                    alert("密码不能为空且长度至少8位！");
                    $("#password").focus();
                    return false;
                }

                // 3. 邮箱验证（必填+格式有效）
                var email = $("#email").val().trim();
                var emailReg = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
                if (email === "" || !emailReg.test(email)) {
                    alert("邮箱不能为空且格式必须有效（如：xxx@xxx.com）！");
                    $("#email").focus();
                    return false;
                }

                // 4. 出生日期验证（必填+yyyy-dd-mm格式）
                var birth = $("#birth").val().trim();
                var birthReg = /^\d{4}-\d{2}-\d{2}$/; // 匹配yyyy-dd-mm
                if (birth === "" || !birthReg.test(birth)) {
                    alert("出生日期不能为空且格式必须为yyyy-dd-mm（如：2000-01-01）！");
                    $("#birth").focus();
                    return false;
                }

                // 验证通过，打印请求方法（附加任务）
                console.log("提交表单的请求方法：" + $(this).attr("method"));
                return true;
            });

            // 附加任务：检查访问register.jsp的请求方法
            console.log("访问register.jsp的请求方法：GET"); // JSP默认GET访问
        });
    </script>
</head>
<body>
<h3>用户注册</h3>
<!-- form表单：POST提交，提交到自身（可修改action） -->
<form id="registerForm" method="post" action="">
    用户名：<input type="text" id="username" name="username"><br><br>
    密码：<input type="password" id="password" name="password"><br><br>
    邮箱：<input type="text" id="email" name="email"><br><br>
    性别：
    <input type="radio" name="gender" value="male" checked> 男
    <input type="radio" name="gender" value="female"> 女<br><br>
    出生日期：<input type="text" id="birth" name="birth" placeholder="yyyy-dd-mm"><br><br>
    <input type="submit" value="注册">
</form>
</body>
</html>