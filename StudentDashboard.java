
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.ItemDAO;
import com.model.User;

@WebServlet("/studentDashboard")
public class StudentDashboard extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"STUDENT".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            session.invalidate();
            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        ItemDAO dao = new ItemDAO();

        request.setAttribute("items",
                dao.getItemsByUserId(user.getUserId()));

        request.getRequestDispatcher("/student.jsp")
               .forward(request, response);
    }
}
