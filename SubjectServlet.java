/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.lab.controller;

import com.lab.bean.StudentBean;
import com.lab.bean.SubjectBean;
import com.lab.dao.SubjectDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class SubjectServlet extends HttpServlet {

    private final SubjectDAO subjectDAO = new SubjectDAO();

    private StudentBean getLoggedUser(HttpServletRequest request,
                                      HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.html");
            return null;
        }
        return (StudentBean) session.getAttribute("loggedUser");
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        StudentBean user = getLoggedUser(request, response);
        if (user == null) return;

        String action = request.getParameter("action");
        if (action == null) action = "view";

        switch (action) {

            case "view": {
                List<SubjectBean> subjects = subjectDAO.getSubjects(user.getMatricNo());
                request.setAttribute("subjects", subjects);
                request.getRequestDispatcher("/subject/viewSubjects.jsp")
                       .forward(request, response);
                break;
            }

            case "showAdd":
                request.getRequestDispatcher("/subject/registerSubject.jsp")
                       .forward(request, response);
                break;

            case "showEdit": {
                int id = Integer.parseInt(request.getParameter("id"));
                SubjectBean subject = subjectDAO.getSubjectById(id);
                if (subject != null &&
                    subject.getMatricNo().equals(user.getMatricNo())) {
                    request.setAttribute("subject", subject);
                    request.getRequestDispatcher("/subject/updateSubject.jsp")
                           .forward(request, response);
                } else {
                    response.sendRedirect("SubjectServlet?action=view");
                }
                break;
            }

            case "delete": {
                int id = Integer.parseInt(request.getParameter("id"));
                subjectDAO.deleteSubject(id, user.getMatricNo());
                response.sendRedirect("SubjectServlet?action=view");
                break;
            }

            default:
                response.sendRedirect("SubjectServlet?action=view");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        StudentBean user = getLoggedUser(request, response);
        if (user == null) return;

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            SubjectBean s = new SubjectBean();
            s.setMatricNo(user.getMatricNo());
            s.setSubjectCode(request.getParameter("subjectCode").trim());
            s.setSubjectName(request.getParameter("subjectName").trim());
            subjectDAO.addSubject(s);
            response.sendRedirect("SubjectServlet?action=view");

        } else if ("update".equals(action)) {
            SubjectBean s = new SubjectBean();
            s.setId(Integer.parseInt(request.getParameter("id")));
            s.setMatricNo(user.getMatricNo());
            s.setSubjectCode(request.getParameter("subjectCode").trim());
            s.setSubjectName(request.getParameter("subjectName").trim());
            subjectDAO.updateSubject(s);
            response.sendRedirect("SubjectServlet?action=view");
        }
    }
}
