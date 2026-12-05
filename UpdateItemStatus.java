
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.ItemDAO;

@WebServlet("/updateItemStatus")
public class UpdateItemStatus extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether admin is logged in
        if (session == null ||
                !"ADMIN".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int itemId = Integer.parseInt(
                request.getParameter("itemId"));

            ItemDAO dao = new ItemDAO();

            boolean updated =
                dao.updateItemStatus(itemId, "CLAIMED");

            if (updated) {
                response.sendRedirect(
                    request.getContextPath() + "/getAllItems");
            } else {
                response.sendRedirect(
                    request.getContextPath()
                    + "/getAllItems?error=updateFailed");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath() + "/getAllItems");
        }
    }
}
