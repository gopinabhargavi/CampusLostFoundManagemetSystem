
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.CategoryDAO;
import com.model.Category;

@WebServlet("/manageCategory")
public class ManageCategory extends HttpServlet {

    // Display categories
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

        CategoryDAO dao = new CategoryDAO();

        request.setAttribute(
                "categories", dao.getAllCategories());

        request.getRequestDispatcher("/categories.jsp")
               .forward(request, response);
    }


    // Add, Edit and Delete categories
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        CategoryDAO dao = new CategoryDAO();

        boolean result = false;

        try {

            // ADD CATEGORY
            if ("add".equals(action)) {

                String categoryName =
                        request.getParameter("categoryName");

                String description =
                        request.getParameter("description");

                if (categoryName != null &&
                    !categoryName.trim().isEmpty()) {

                    Category category = new Category();

                    category.setCategoryName(categoryName.trim());
                    category.setDescription(description);

                    result = dao.saveCategory(category);
                }

            }

            // EDIT CATEGORY
            else if ("edit".equals(action)) {

                int categoryId = Integer.parseInt(
                        request.getParameter("categoryId"));

                String categoryName =
                        request.getParameter("categoryName");

                String description =
                        request.getParameter("description");

                if (categoryName != null &&
                    !categoryName.trim().isEmpty()) {

                    Category category = new Category();

                    category.setCategoryId(categoryId);
                    category.setCategoryName(categoryName.trim());
                    category.setDescription(description);

                    result = dao.editCategory(category);
                }

            }

            // DELETE CATEGORY
            else if ("delete".equals(action)) {

                int categoryId = Integer.parseInt(
                        request.getParameter("categoryId"));

                result = dao.deleteCategory(categoryId);
            }

            // COMMIT OR ROLLBACK
            if (result) {

                dao.commit();

            } else {

                dao.rollback();
            }

        } catch (Exception e) {

            dao.rollback();
            e.printStackTrace();
        }

        response.sendRedirect(
                request.getContextPath() + "/manageCategory");
    }
}
