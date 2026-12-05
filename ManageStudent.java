
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UserDAO;
import com.model.User;

@WebServlet("/manageStudent")
public class ManageStudent extends HttpServlet {

    // Display registered students or open edit page
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Admin authentication
        if (session == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        UserDAO dao = new UserDAO();

        String action = request.getParameter("action");

        // Open edit student page
        if ("edit".equals(action)) {

            try {

                int userId = Integer.parseInt(
                        request.getParameter("id"));

                User user = dao.searchUser(userId);

                if (user == null ||
                    !"STUDENT".equals(user.getRole())) {

                    response.sendRedirect(
                            request.getContextPath() + "/manageStudent");
                    return;
                }

                request.setAttribute("student", user);

                request.getRequestDispatcher("/editstudent.jsp")
                       .forward(request, response);

                return;

            } catch (NumberFormatException e) {

                response.sendRedirect(
                        request.getContextPath() + "/manageStudent");
                return;
            }
        }

        // Display all registered students
        request.setAttribute("students", dao.getAllStudents());

        request.getRequestDispatcher("/students.jsp")
               .forward(request, response);
    }


    // Update or delete student
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Admin authentication
        if (session == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        UserDAO dao = new UserDAO();

        boolean result = false;

        try {

            int userId = Integer.parseInt(
                    request.getParameter("userId"));

            // Search student using ID
            User user = dao.searchUser(userId);

            if (user == null ||
                !"STUDENT".equals(user.getRole())) {

                dao.rollback();

                response.sendRedirect(
                        request.getContextPath() + "/manageStudent");
                return;
            }

            // EDIT STUDENT
            if ("edit".equals(action)) {

                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");

                if (name != null && !name.trim().isEmpty() &&
                    email != null && !email.trim().isEmpty()) {

                    user.setName(name.trim());
                    user.setEmail(email.trim());
                    user.setPhone(phone);

                    result = dao.editUser(user);
                }

            }

            // DELETE STUDENT
            else if ("delete".equals(action)) {

                result = dao.deleteUser(userId);

            }

            // Commit or rollback
            if (result) {

                dao.commit();

            } else {

                dao.rollback();
            }

        } catch (Exception e) {

            dao.rollback();
            e.printStackTrace();
        }

        // Return to student management page
        response.sendRedirect(
                request.getContextPath() + "/manageStudent");
    }
}
