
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

@WebServlet("/deleteItem")
public class DeleteItem extends HttpServlet {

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

        int itemId;

        try {

            itemId = Integer.parseInt(
                    request.getParameter("itemId"));

            if (itemId <= 0) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath() + "/getAllItems");
            return;
        }

        ItemDAO dao = new ItemDAO();
        boolean result = false;

        try {

            if ("ADMIN".equals(role)) {

                result = dao.deleteItem(itemId);

            } else if ("STUDENT".equals(role)) {

                User user = (User) session.getAttribute("loggedInUser");

                if (user == null) {
                    session.invalidate();

                    response.sendRedirect(
                            request.getContextPath() + "/login");
                    return;
                }

                result = dao.deleteItemByUser(
                        itemId, user.getUserId());
            }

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
                request.getContextPath() + "/getAllItems");
    }
}
