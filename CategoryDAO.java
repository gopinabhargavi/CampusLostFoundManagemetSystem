
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Category;

public class CategoryDAO {

    Connection connection = null;

    // SAVE CATEGORY
    public boolean saveCategory(Category obj) {

        connection = ConnectionManager.getConnection();

        String query = "INSERT INTO categories(category_name, description) VALUES(?, ?)";

        try {

            if (connection == null) {
                System.out.println("Database connection failed!");
                return false;
            }

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setString(1, obj.getCategoryName());
            statement.setString(2, obj.getDescription());

            int count = statement.executeUpdate();

            statement.close();

            return count > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // COMMIT
    public void commit() {

        try {

            if (connection != null) {

                connection.commit();
                connection.close();
                connection = null;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // ROLLBACK
    public void rollback() {

        try {

            if (connection != null) {

                connection.rollback();
                connection.close();
                connection = null;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // GET ALL CATEGORIES
    public List<Category> getAllCategories() {

        List<Category> categoryList = new ArrayList<Category>();

        String query = "SELECT * FROM categories";

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet set = null;

        try {

            conn = ConnectionManager.getConnection();

            if (conn == null) {
                System.out.println("Database connection failed!");
                return categoryList;
            }

            System.out.println("Connected Database: " + conn.getCatalog());

            // Read operation does not require a transaction
            conn.setAutoCommit(true);

            ps = conn.prepareStatement(query);

            set = ps.executeQuery();

            while (set.next()) {

                Category obj = new Category();

                obj.setCategoryId(set.getInt("category_id"));
                obj.setCategoryName(set.getString("category_name"));
                obj.setDescription(set.getString("description"));

                categoryList.add(obj);

                System.out.println("Category: " + obj.getCategoryName());
            }

            System.out.println("Total Categories: " + categoryList.size());

        } catch (SQLException e) {

            e.printStackTrace();

        } finally {

            try {

                if (set != null) {
                    set.close();
                }

                if (ps != null) {
                    ps.close();
                }

                if (conn != null) {
                    conn.close();
                }

            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return categoryList;
    }

    // SEARCH CATEGORY BY ID
    public Category searchCategory(int categoryId) {

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet set = null;

        Category obj = null;

        String query = "SELECT * FROM categories WHERE category_id = ?";

        try {

            conn = ConnectionManager.getConnection();

            if (conn == null) {
                System.out.println("Database connection failed!");
                return null;
            }

            conn.setAutoCommit(true);

            ps = conn.prepareStatement(query);

            ps.setInt(1, categoryId);

            set = ps.executeQuery();

            if (set.next()) {

                obj = new Category();

                obj.setCategoryId(set.getInt("category_id"));
                obj.setCategoryName(set.getString("category_name"));
                obj.setDescription(set.getString("description"));
            }

        } catch (SQLException e) {

            e.printStackTrace();

        } finally {

            try {

                if (set != null) set.close();
                if (ps != null) ps.close();
                if (conn != null) conn.close();

            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return obj;
    }

    // EDIT CATEGORY
    public boolean editCategory(Category obj) {

        connection = ConnectionManager.getConnection();

        String query = "UPDATE categories SET category_name = ?, description = ? WHERE category_id = ?";

        try {

            if (connection == null) {
                System.out.println("Database connection failed!");
                return false;
            }

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setString(1, obj.getCategoryName());
            statement.setString(2, obj.getDescription());
            statement.setInt(3, obj.getCategoryId());

            int count = statement.executeUpdate();

            statement.close();

            return count > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // DELETE CATEGORY
    public boolean deleteCategory(int categoryId) {

        connection = ConnectionManager.getConnection();

        String query = "DELETE FROM categories WHERE category_id = ?";

        try {

            if (connection == null) {
                System.out.println("Database connection failed!");
                return false;
            }

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setInt(1, categoryId);

            int count = statement.executeUpdate();

            statement.close();

            return count > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
}
