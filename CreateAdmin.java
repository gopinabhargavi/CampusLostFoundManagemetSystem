
package com.service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.UserDAO;

@WebServlet("/createAdmin")
public class CreateAdmin extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        UserDAO dao = new UserDAO();

        try {

            boolean result = dao.createAdmin();

            if (result) {

                dao.commit();

                response.getWriter().println(
                        "Admin account created successfully!");

            } else {

                dao.rollback();

                response.getWriter().println(
                        "Admin account creation failed!");
            }

        } catch (Exception e) {

            dao.rollback();
            e.printStackTrace();

            response.getWriter().println(
                    "Something went wrong while creating admin!");
        }
    }
}
