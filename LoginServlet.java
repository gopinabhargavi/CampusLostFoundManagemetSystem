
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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/login.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null ||
            email.trim().isEmpty() || password.trim().isEmpty()) {

            request.setAttribute("error",
                    "Please enter email and password.");

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
            return;
        }

        UserDAO dao = new UserDAO();

        User user = dao.loginUser(email.trim(), password);

        if (user != null) {

            if (!"ADMIN".equals(user.getRole()) &&
                !"STUDENT".equals(user.getRole())) {

                request.setAttribute("error",
                        "Invalid user role.");

                request.getRequestDispatcher("/login.jsp")
                       .forward(request, response);
                return;
            }

            HttpSession session = request.getSession();

            session.setAttribute("loggedInUser", user);
            session.setAttribute("role", user.getRole());

            if ("ADMIN".equals(user.getRole())) {

                response.sendRedirect(
                        request.getContextPath() + "/adminDashboard");

            } else {

                response.sendRedirect(
                        request.getContextPath() + "/studentDashboard");
            }

        } else {

            request.setAttribute("error",
                    "Invalid email or password.");

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
        }
    }
}
