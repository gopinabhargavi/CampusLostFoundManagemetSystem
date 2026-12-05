
package com.service;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.ItemDAO;
import com.model.Item;
import com.model.User;

@WebServlet("/searchItem")
public class SearchItem extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("role") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        String role = (String) session.getAttribute("role");

        if (!"ADMIN".equals(role) && !"STUDENT".equals(role)) {
            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        String keyword = request.getParameter("keyword");
        String category = request.getParameter("categoryId");

        ItemDAO dao = new ItemDAO();

        List<Item> items;

        if (category != null && !category.isEmpty()
                && !category.equals("0")) {

            try {
                int categoryId = Integer.parseInt(category);

                if (categoryId <= 0) {
                    response.sendRedirect(
                            request.getContextPath() + "/searchItem");
                    return;
                }

                items = dao.searchItemsByCategory(categoryId);

            } catch (NumberFormatException e) {
                response.sendRedirect(
                        request.getContextPath() + "/searchItem");
                return;
            }

        } else {

            if ("ADMIN".equals(role)) {
                items = dao.getAllItems();
            } else {
                User user = (User) session.getAttribute("loggedInUser");

                if (user == null) {
                    session.invalidate();
                    response.sendRedirect(
                            request.getContextPath() + "/login");
                    return;
                }

                items = dao.getItemsByUserId(user.getUserId());
            }
        }

        List<Item> result = new ArrayList<Item>();

        if (keyword != null && !keyword.trim().isEmpty()) {

            for (Item item : items) {

                if (item.getItemName() != null &&
                    item.getItemName().toLowerCase()
                    .contains(keyword.trim().toLowerCase())) {

                    result.add(item);
                }
            }

        } else {

            result = items;
        }

        request.setAttribute("items", result);
        request.setAttribute("keyword", keyword);

        request.getRequestDispatcher("/search.jsp")
               .forward(request, response);
    }
}
