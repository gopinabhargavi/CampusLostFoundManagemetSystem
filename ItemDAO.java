
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Item;

public class ItemDAO {

    Connection connection = null;

    // SAVE ITEM
    public boolean saveItem(Item obj) {

        connection = ConnectionManager.getConnection();

        String query = "INSERT INTO items(user_id, category_id, item_name, item_type, location, description, image_path, status) VALUES(?,?,?,?,?,?,?,'AVAILABLE')";

        try {

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setInt(1, obj.getUserId());
            statement.setInt(2, obj.getCategoryId());
            statement.setString(3, obj.getItemName());
            statement.setString(4, obj.getItemType());
            statement.setString(5, obj.getLocation());
            statement.setString(6, obj.getDescription());
            statement.setString(7, obj.getImagePath());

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

    // GET ALL ITEMS
    public List<Item> getAllItems() {

        Connection connection = ConnectionManager.getConnection();
        List<Item> itemList = new ArrayList<Item>();

        String query =
            "SELECT i.*, " +
            "c.category_name, " +
            "u.name AS user_name, " +
            "u.email AS user_email, " +
            "u.phone AS user_phone " +
            "FROM items i " +
            "JOIN categories c ON i.category_id = c.category_id " +
            "JOIN users u ON i.user_id = u.user_id " +
            "ORDER BY i.item_id DESC";

        try {

            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);
            ResultSet set = ps.executeQuery();

            while (set.next()) {

                Item obj = new Item();

                obj.setItemId(set.getInt("item_id"));
                obj.setUserId(set.getInt("user_id"));
                obj.setCategoryId(set.getInt("category_id"));

                obj.setItemName(set.getString("item_name"));
                obj.setItemType(set.getString("item_type"));
                obj.setLocation(set.getString("location"));
                obj.setDescription(set.getString("description"));
                obj.setImagePath(set.getString("image_path"));
                obj.setStatus(set.getString("status"));

                obj.setCategoryName(set.getString("category_name"));

                // Reporter details
                obj.setUserName(set.getString("user_name"));
                obj.setUserEmail(set.getString("user_email"));
                obj.setUserPhone(set.getString("user_phone"));

                itemList.add(obj);
            }

            set.close();
            ps.close();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return itemList;
    }
    // SEARCH ITEM BY ID
    public Item searchItem(int itemId) {

        Connection connection = ConnectionManager.getConnection();

        Item obj = null;

        String query = "SELECT i.*, c.category_name FROM items i JOIN categories c ON i.category_id = c.category_id WHERE i.item_id = ?";

        try {

            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);

            ps.setInt(1, itemId);

            ResultSet set = ps.executeQuery();

            if (set.next()) {

                obj = new Item();

                obj.setItemId(set.getInt("item_id"));
                obj.setUserId(set.getInt("user_id"));
                obj.setCategoryId(set.getInt("category_id"));
                obj.setItemName(set.getString("item_name"));
                obj.setItemType(set.getString("item_type"));
                obj.setLocation(set.getString("location"));
                obj.setDescription(set.getString("description"));
                obj.setImagePath(set.getString("image_path"));
                obj.setStatus(set.getString("status"));
                obj.setCategoryName(set.getString("category_name"));
            }

            set.close();
            ps.close();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return obj;
    }

    // GET STUDENT'S OWN ITEMS
    public List<Item> getItemsByUserId(int userId) {

        Connection connection = ConnectionManager.getConnection();

        List<Item> itemList = new ArrayList<Item>();

        String query = "SELECT i.*, c.category_name FROM items i JOIN categories c ON i.category_id = c.category_id WHERE i.user_id = ? ORDER BY i.item_id DESC";

        try {

            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);

            ps.setInt(1, userId);

            ResultSet set = ps.executeQuery();

            while (set.next()) {

                Item obj = new Item();

                obj.setItemId(set.getInt("item_id"));
                obj.setUserId(set.getInt("user_id"));
                obj.setCategoryId(set.getInt("category_id"));
                obj.setItemName(set.getString("item_name"));
                obj.setItemType(set.getString("item_type"));
                obj.setLocation(set.getString("location"));
                obj.setDescription(set.getString("description"));
                obj.setImagePath(set.getString("image_path"));
                obj.setStatus(set.getString("status"));
                obj.setCategoryName(set.getString("category_name"));

                itemList.add(obj);
            }

            set.close();
            ps.close();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return itemList;
    }

    // SEARCH ITEMS BY CATEGORY
    public List<Item> searchItemsByCategory(int categoryId) {

        Connection connection = ConnectionManager.getConnection();

        List<Item> itemList = new ArrayList<Item>();

        String query = "SELECT i.*, c.category_name FROM items i JOIN categories c ON i.category_id = c.category_id WHERE i.category_id = ?";

        try {

            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);

            ps.setInt(1, categoryId);

            ResultSet set = ps.executeQuery();

            while (set.next()) {

                Item obj = new Item();

                obj.setItemId(set.getInt("item_id"));
                obj.setUserId(set.getInt("user_id"));
                obj.setCategoryId(set.getInt("category_id"));
                obj.setItemName(set.getString("item_name"));
                obj.setItemType(set.getString("item_type"));
                obj.setLocation(set.getString("location"));
                obj.setDescription(set.getString("description"));
                obj.setImagePath(set.getString("image_path"));
                obj.setStatus(set.getString("status"));
                obj.setCategoryName(set.getString("category_name"));

                itemList.add(obj);
            }

            set.close();
            ps.close();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return itemList;
    }

    // EDIT STUDENT'S OWN ITEM
    public boolean editItem(Item obj) {

        connection = ConnectionManager.getConnection();

        String query = "UPDATE items SET category_id = ?, item_name = ?, item_type = ?, location = ?, description = ?, image_path = ? WHERE item_id = ? AND user_id = ?";

        try {

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setInt(1, obj.getCategoryId());
            statement.setString(2, obj.getItemName());
            statement.setString(3, obj.getItemType());
            statement.setString(4, obj.getLocation());
            statement.setString(5, obj.getDescription());
            statement.setString(6, obj.getImagePath());
            statement.setInt(7, obj.getItemId());
            statement.setInt(8, obj.getUserId());

            int count = statement.executeUpdate();

            return count > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // EDIT ANY ITEM BY ADMIN
    public boolean editItemByAdmin(Item obj) {

        connection = ConnectionManager.getConnection();

        String query = "UPDATE items SET category_id = ?, item_name = ?, item_type = ?, location = ?, description = ?, image_path = ? WHERE item_id = ?";

        try {

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setInt(1, obj.getCategoryId());
            statement.setString(2, obj.getItemName());
            statement.setString(3, obj.getItemType());
            statement.setString(4, obj.getLocation());
            statement.setString(5, obj.getDescription());
            statement.setString(6, obj.getImagePath());
            statement.setInt(7, obj.getItemId());

            int count = statement.executeUpdate();

            return count > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // DELETE ITEM BY ADMIN
    public boolean deleteItem(int itemId) {

        connection = ConnectionManager.getConnection();

        String query = "DELETE FROM items WHERE item_id = ?";

        try {

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setInt(1, itemId);

            int count = statement.executeUpdate();

            return count > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // DELETE STUDENT'S OWN ITEM
    public boolean deleteItemByUser(int itemId, int userId) {

        connection = ConnectionManager.getConnection();

        String query = "DELETE FROM items WHERE item_id = ? AND user_id = ?";

        try {

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setInt(1, itemId);
            statement.setInt(2, userId);

            int count = statement.executeUpdate();

            return count > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // UPDATE ITEM STATUS
    public boolean updateItemStatus(int itemId, String status) {

        if (!"AVAILABLE".equals(status) && !"CLAIMED".equals(status)) {
            return false;
        }

        Connection con = null;
        PreparedStatement statement = null;

        String query = "UPDATE items SET status = ? WHERE item_id = ?";

        try {

            con = ConnectionManager.getConnection();

            if (con == null) {
                System.out.println("Database connection failed!");
                return false;
            }

            statement = con.prepareStatement(query);

            statement.setString(1, status);
            statement.setInt(2, itemId);

            int count = statement.executeUpdate();

            if (count > 0) {

                con.commit();

                System.out.println("Item status updated successfully!");
                System.out.println("Item ID: " + itemId);
                System.out.println("New Status: " + status);

                return true;

            } else {

                con.rollback();

                System.out.println("No item found with ID: " + itemId);

                return false;
            }

        } catch (SQLException e) {

            try {
                if (con != null) {
                    con.rollback();
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }

            e.printStackTrace();
            return false;

        } finally {

            try {

                if (statement != null) {
                    statement.close();
                }

                if (con != null) {
                    con.close();
                }

            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    // GET ITEMS BY TYPE (LOST / FOUND)
    public List<Item> getItemsByType(String itemType) {

        List<Item> itemList = new ArrayList<Item>();

        if (!"LOST".equals(itemType) && !"FOUND".equals(itemType)) {
            return itemList;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query = "SELECT i.*, c.category_name " +
                       "FROM items i " +
                       "JOIN categories c ON i.category_id = c.category_id " +
                       "WHERE i.item_type = ? " +
                       "ORDER BY i.item_id DESC";

        try {

            con = ConnectionManager.getConnection();

            if (con == null) {
                System.out.println("Database connection failed!");
                return itemList;
            }

            con.setAutoCommit(true);

            ps = con.prepareStatement(query);
            ps.setString(1, itemType);

            rs = ps.executeQuery();

            while (rs.next()) {

                Item obj = new Item();

                obj.setItemId(rs.getInt("item_id"));
                obj.setUserId(rs.getInt("user_id"));
                obj.setCategoryId(rs.getInt("category_id"));
                obj.setItemName(rs.getString("item_name"));
                obj.setItemType(rs.getString("item_type"));
                obj.setLocation(rs.getString("location"));
                obj.setDescription(rs.getString("description"));
                obj.setImagePath(rs.getString("image_path"));
                obj.setStatus(rs.getString("status"));
                obj.setCategoryName(rs.getString("category_name"));

                itemList.add(obj);
            }

            System.out.println("Total " + itemType + " Items: "
                               + itemList.size());

        } catch (SQLException e) {

            e.printStackTrace();

        } finally {

            try {

                if (rs != null) {
                    rs.close();
                }

                if (ps != null) {
                    ps.close();
                }

                if (con != null) {
                    con.close();
                }

            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return itemList;
    }

}
