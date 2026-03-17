package com.example.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;

// 步骤1：导入Servlet包（已完成）
@WebServlet("/info") // URL映射，可通过http://localhost:8080/项目名/info访问
public class InfoServlet extends HttpServlet { // 步骤2：继承HttpServlet
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 步骤4：设置响应内容类型（解决中文乱码）
        response.setContentType("text/html;charset=UTF-8");

        // 步骤5：获取输出流
        PrintWriter out = response.getWriter();

        try {
            // 步骤6：业务逻辑 - 输出姓名、学号、系统时间
            out.println("<html>");
            out.println("<head><title>个人信息展示</title></head>");
            out.println("<body>");
            out.println("<h3>个人信息</h3>");
            out.println("姓名：王君麟<br>"); // 可替换为自己的姓名
            out.println("学号：2024061010000519<br>"); // 可替换为自己的学号
            // 系统日期时间（格式化）
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            String now = sdf.format(new Date());
            out.println("系统时间：" + now + "<br>");
            out.println("</body>");
            out.println("</html>");
        } finally {
            // 步骤7：关闭输出流
            out.close();
        }
    }

    // 兼容POST请求
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}