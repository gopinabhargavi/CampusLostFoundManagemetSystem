
package com.service;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UserDAO;
import com.dao.ItemDAO;
import com.dao.CategoryDAO;
import com.model.User;
import com.model.Item;
import com.model.Category;

@WebServlet("/adminDashboard")
public class AdminDashboard extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        UserDAO userDAO = new UserDAO();
        ItemDAO itemDAO = new ItemDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        List<User> students = userDAO.getAllStudents();
        List<Item> items = itemDAO.getAllItems();
        List<Category> categories =
                categoryDAO.getAllCategories();

        request.setAttribute("studentCount", students.size());
        request.setAttribute("itemCount", items.size());
        request.setAttribute("categoryCount", categories.size());

        request.getRequestDispatcher("/admin.jsp")
               .forward(request, response);
    }
}
