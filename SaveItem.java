
package com.service;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.dao.CategoryDAO;
import com.dao.ItemDAO;
import com.model.Category;
import com.model.Item;
import com.model.User;

@WebServlet("/saveItem")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 10 * 1024 * 1024
)
public class SaveItem extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // DISPLAY ADD ITEM FORM
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"STUDENT".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        String type = request.getParameter("type");

        if (!"LOST".equals(type) && !"FOUND".equals(type)) {

            response.sendRedirect(
                request.getContextPath() + "/student.jsp"
            );
            return;
        }

        showAddItemPage(request, response, type);
    }

    // SAVE ITEM
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"STUDENT".equals(session.getAttribute("role"))) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        String itemType = request.getParameter("itemType");

        if (!"LOST".equals(itemType) && !"FOUND".equals(itemType)) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid item type"
            );
            return;
        }

        String itemName = request.getParameter("itemName");
        String location = request.getParameter("location");
        String description = request.getParameter("description");
        String categoryValue = request.getParameter("categoryId");

        int categoryId;

        try {

            categoryId = Integer.parseInt(categoryValue);

        } catch (Exception e) {

            request.setAttribute(
                "errorMessage",
                "Please select a category."
            );

            showAddItemPage(request, response, itemType);
            return;
        }

        if (itemName == null || itemName.trim().isEmpty() ||
            location == null || location.trim().isEmpty()) {

            request.setAttribute(
                "errorMessage",
                "Item name and location are required."
            );

            showAddItemPage(request, response, itemType);
            return;
        }

        String imagePath = null;

        try {

            // GET UPLOADED IMAGE
            Part imagePart = request.getPart("image");

            if (imagePart != null && imagePart.getSize() > 0) {

                String originalName = imagePart.getSubmittedFileName();

                if (originalName == null ||
                    originalName.trim().isEmpty()) {

                    throw new ServletException("Invalid image file.");
                }

                String extension = "";

                int dot = originalName.lastIndexOf(".");

                if (dot >= 0) {
                    extension = originalName.substring(dot).toLowerCase();
                }

                // CHECK IMAGE EXTENSION
                if (!extension.matches("\\.(jpg|jpeg|png|gif|webp)")) {

                    request.setAttribute(
                        "errorMessage",
                        "Only JPG, JPEG, PNG, GIF and WEBP images are allowed."
                    );

                    showAddItemPage(request, response, itemType);
                    return;
                }

                // CREATE UNIQUE FILE NAME
                String fileName =
                    UUID.randomUUID().toString() + extension;

                // CREATE UPLOAD DIRECTORY
                String uploadPath =
                    getServletContext().getRealPath("/uploads");

                if (uploadPath == null) {

                    throw new ServletException(
                        "Upload directory could not be located."
                    );
                }

                File uploadDirectory = new File(uploadPath);

                if (!uploadDirectory.exists()) {
                    uploadDirectory.mkdirs();
                }

                // SAVE IMAGE
                imagePart.write(
                    uploadPath + File.separator + fileName
                );

                imagePath = "uploads/" + fileName;
            }

            // CREATE ITEM OBJECT
            Item item = new Item();

            item.setUserId(user.getUserId());
            item.setCategoryId(categoryId);
            item.setItemName(itemName.trim());
            item.setItemType(itemType);
            item.setLocation(location.trim());
            item.setDescription(description);
            item.setImagePath(imagePath);

            // SAVE ITEM USING DAO
            ItemDAO dao = new ItemDAO();

            boolean saved = dao.saveItem(item);

            if (saved) {

                dao.commit();

                response.sendRedirect(
                    request.getContextPath() +
                    "/getAllItems?scope=mine&message=success"
                );

            } else {

                dao.rollback();

                request.setAttribute(
                    "errorMessage",
                    "Unable to save the item. Please try again."
                );

                showAddItemPage(request, response, itemType);
            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                "errorMessage",
                "An error occurred while uploading or saving the item."
            );

            showAddItemPage(request, response, itemType);
        }
    }

    // LOAD CATEGORIES AND DISPLAY FORM
    private void showAddItemPage(HttpServletRequest request,
                                 HttpServletResponse response,
                                 String selectedType)
            throws ServletException, IOException {

        // CREATE CATEGORYDAO OBJECT
        CategoryDAO categoryDAO = new CategoryDAO();

        // GET ALL CATEGORIES
        List<Category> categories =
            categoryDAO.getAllCategories();

        // SEND DATA TO JSP
        request.setAttribute("categories", categories);
        request.setAttribute("selectedType", selectedType);

        // FORWARD TO ADD ITEM PAGE
        request.getRequestDispatcher("/additem.jsp")
               .forward(request, response);
    }
}
