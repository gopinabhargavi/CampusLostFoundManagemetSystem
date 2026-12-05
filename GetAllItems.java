
package com.service;

import java.io.IOException;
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

@WebServlet("/getAllItems")
public class GetAllItems extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // CHECK SESSION
        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("role") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        String role = (String) session.getAttribute("role");
        String scope = request.getParameter("scope");
        String type = request.getParameter("type");

        ItemDAO dao = new ItemDAO();

        List<Item> items;

        // STUDENT
        if ("STUDENT".equals(role)) {

            User user =
                (User) session.getAttribute("loggedInUser");

            if (user == null) {
                response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
                );
                return;
            }

            // MY REPORTS
            if ("mine".equals(scope)) {

                items = dao.getItemsByUserId(user.getUserId());

                request.setAttribute(
                    "pageTitle", "My Reports"
                );
            }

            // LOST ITEMS
            else if ("LOST".equals(type)) {

                items = dao.getItemsByType("LOST");

                request.setAttribute(
                    "pageTitle", "Lost Items"
                );
            }

            // FOUND ITEMS
            else if ("FOUND".equals(type)) {

                items = dao.getItemsByType("FOUND");

                request.setAttribute(
                    "pageTitle", "Found Items"
                );
            }

            // ALL ITEMS
            else {

                items = dao.getAllItems();

                request.setAttribute(
                    "pageTitle", "All Items"
                );
            }
        }

        // ADMIN
        else if ("ADMIN".equals(role)) {

            if ("LOST".equals(type)) {

                items = dao.getItemsByType("LOST");

                request.setAttribute(
                    "pageTitle", "Lost Items"
                );
            }

            else if ("FOUND".equals(type)) {

                items = dao.getItemsByType("FOUND");

                request.setAttribute(
                    "pageTitle", "Found Items"
                );
            }

            else {

                items = dao.getAllItems();

                request.setAttribute(
                    "pageTitle", "All Items"
                );
            }
        }

        else {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        // SEND DATA TO JSP
        request.setAttribute("items", items);

        request.getRequestDispatcher("/viewitems.jsp")
               .forward(request, response);
    }
}
