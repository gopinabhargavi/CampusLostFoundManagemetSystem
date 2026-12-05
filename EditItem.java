
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.ItemDAO;
import com.model.Item;
import com.model.User;

@WebServlet("/editItem")
public class EditItem extends HttpServlet {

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

        int itemId;

        try {
            itemId = Integer.parseInt(request.getParameter("id"));

            if (itemId <= 0) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                    request.getContextPath() + "/getAllItems");
            return;
        }

        ItemDAO dao = new ItemDAO();
        Item item = dao.searchItem(itemId);

        if (item == null) {
            response.sendRedirect(
                    request.getContextPath() + "/getAllItems");
            return;
        }

        if ("STUDENT".equals(role)) {

            User user = (User) session.getAttribute("loggedInUser");

            if (user == null) {
                session.invalidate();
                response.sendRedirect(
                        request.getContextPath() + "/login");
                return;
            }

            if (item.getUserId() != user.getUserId()) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
        }

        request.setAttribute("item", item);

        request.getRequestDispatcher("/edititem.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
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

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            session.invalidate();
            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        int itemId;
        int categoryId;

        try {
            itemId = Integer.parseInt(
                    request.getParameter("itemId"));

            categoryId = Integer.parseInt(
                    request.getParameter("categoryId"));

            if (itemId <= 0 || categoryId <= 0) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                    request.getContextPath() + "/getAllItems");
            return;
        }

        String itemName = request.getParameter("itemName");
        String itemType = request.getParameter("itemType");
        String location = request.getParameter("location");
        String description = request.getParameter("description");

        if (itemName == null || itemName.trim().isEmpty() ||
            location == null || location.trim().isEmpty() ||
            !("LOST".equals(itemType) || "FOUND".equals(itemType))) {

            request.setAttribute("error",
                    "Please enter valid item details.");

            request.setAttribute("item", new Item());

            response.sendRedirect(
                    request.getContextPath() + "/editItem?id=" + itemId);
            return;
        }

        ItemDAO dao = new ItemDAO();
        Item item = dao.searchItem(itemId);

        if (item == null) {
            response.sendRedirect(
                    request.getContextPath() + "/getAllItems");
            return;
        }

        if ("STUDENT".equals(role) &&
            item.getUserId() != user.getUserId()) {

            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        item.setItemName(itemName.trim());
        item.setItemType(itemType);
        item.setCategoryId(categoryId);
        item.setLocation(location.trim());
        item.setDescription(description);

        boolean result = false;

        try {

            if ("ADMIN".equals(role)) {
                result = dao.editItemByAdmin(item);
            } else {
                result = dao.editItem(item);
            }

            if (result) {

                dao.commit();

                response.sendRedirect(
                        request.getContextPath() + "/getAllItems");

            } else {

                dao.rollback();

                response.sendRedirect(
                        request.getContextPath() + "/editItem?id=" + itemId);
            }

        } catch (Exception e) {

            dao.rollback();
            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath() + "/editItem?id=" + itemId);
        }
    }
}
