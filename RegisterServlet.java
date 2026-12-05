
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.UserDAO;
import com.model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/register.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");

        if (name == null || email == null ||
            password == null || name.trim().isEmpty() ||
            email.trim().isEmpty() || password.trim().isEmpty()) {

            request.setAttribute("error",
                    "Please fill all required fields.");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        User user = new User();

        user.setName(name.trim());
        user.setEmail(email.trim());
        user.setPhone(phone);
        user.setPassword(password);
        user.setRole("STUDENT");

        UserDAO dao = new UserDAO();

        try {

            boolean result = dao.saveUser(user);

            if (result) {

                dao.commit();

                response.sendRedirect(
                        request.getContextPath() + "/login");

            } else {

                dao.rollback();

                request.setAttribute("error",
                        "Registration failed.");

                request.getRequestDispatcher("/register.jsp")
                       .forward(request, response);
            }

        } catch (Exception e) {

            dao.rollback();
            e.printStackTrace();

            request.setAttribute("error",
                    "Registration failed. Email may already be registered.");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
        }
    }
}
