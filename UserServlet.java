/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.lab.controller;

import com.lab.bean.StudentBean;
import com.lab.dao.StudentDAO;

import java.io.IOException;
import java.io.InputStream;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@MultipartConfig(
    maxFileSize    = 16_177_215,   
    maxRequestSize = 20_971_520    
)
public class UserServlet extends HttpServlet {

    private final StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        String action = request.getParameter("action");

        if ("register".equals(action)) {

            StudentBean newStudent = new StudentBean();
            newStudent.setMatricNo(request.getParameter("matricNo"));
            newStudent.setFullname(request.getParameter("fullname"));
            newStudent.setPassword(request.getParameter("password"));

            // Retrieve the uploaded file part
            InputStream imageStream = null;
            Part filePart = request.getPart("profileImage");
            if (filePart != null && filePart.getSize() > 0) {
                imageStream = filePart.getInputStream();
            }

            boolean success = studentDAO.registerStudent(newStudent, imageStream);
            if (success) {
                response.sendRedirect("login.html");
            } else {
                response.getWriter().println(
                    "<html><body>"
                    + "<h3 style='color:red;'>Registration Failed! "
                    + "Matric No may already exist.</h3>"
                    + "<a href='register.html'>Try Again</a>"
                    + "</body></html>");
            }

        } else if ("login".equals(action)) {

            String matric = request.getParameter("matricNo");
            String pass   = request.getParameter("password");

            StudentBean student = studentDAO.loginStudent(matric, pass);
            if (student != null) {
                HttpSession session = request.getSession();
                session.setAttribute("loggedUser", student);
                response.sendRedirect("dashboard.jsp");
            } else {
                response.getWriter().println(
                    "<html><body>"
                    + "<h3 style='color:red;'>Invalid Credentials!</h3>"
                    + "<a href='login.html'>Try Again</a>"
                    + "</body></html>");
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession(false);

        if ("logout".equals(action)) {
            if (session != null) {
                session.invalidate();   
            }
            response.sendRedirect("login.html");

        } else if ("delete".equals(action)) {
            if (session != null && session.getAttribute("loggedUser") != null) {
                StudentBean user = (StudentBean) session.getAttribute("loggedUser");
                studentDAO.deleteStudent(user.getMatricNo());
                session.invalidate();   
            }
            response.sendRedirect("register.html");
        }
    }
}
