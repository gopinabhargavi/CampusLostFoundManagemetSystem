
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.User;

public class UserDAO {

    Connection connection = null;

    // CREATE ADMIN

    public boolean createAdmin() {

        connection = ConnectionManager.getConnection();

        String query = "insert into users(name,email,phone,password,role) values(?,?,?,?,?)";

        try {

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setString(1, "Admin");
            statement.setString(2, "admin@gmail.com");
            statement.setString(3, "9876543210");
            statement.setString(4, "admin123");
            statement.setString(5, "ADMIN");

            int count = statement.executeUpdate();

            if (count == 0) {
                return false;
            } else {
                return true;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }


    // SAVE STUDENT

    public boolean saveUser(User obj) {

        connection = ConnectionManager.getConnection();

        String query = "insert into users(name,email,phone,password,role) values(?,?,?,?,?)";

        try {

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setString(1, obj.getName());
            statement.setString(2, obj.getEmail());
            statement.setString(3, obj.getPhone());
            statement.setString(4, obj.getPassword());
            statement.setString(5, "STUDENT");

            int count = statement.executeUpdate();

            if (count == 0) {
                return false;
            } else {
                return true;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }


    // COMMIT

    public void commit() {

        try {

            connection.commit();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


    // ROLLBACK

    public void rollback() {

        try {

            connection.rollback();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


    // CHECK LOGIN

    public boolean checkLogin(String email, String password) {

        Connection connection = ConnectionManager.getConnection();

        String query = "select count(*) from users where email = ? and password = ?";

        int count = 0;

        try {

            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet set = ps.executeQuery();

            if (set.next()) {
                count = set.getInt(1);
            }

            set.close();
            ps.close();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        if (count == 1) {
            return true;
        } else {
            return false;
        }
    }


    // LOGIN USER

    public User loginUser(String email, String password) {

        Connection connection = ConnectionManager.getConnection();

        User obj = null;

        String query = "select * from users where email = ? and password = ?";

        try {

            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet set = ps.executeQuery();

            if (set.next()) {

                obj = new User();

                obj.setUserId(set.getInt("user_id"));
                obj.setName(set.getString("name"));
                obj.setEmail(set.getString("email"));
                obj.setPhone(set.getString("phone"));
                obj.setRole(set.getString("role"));

            }

            set.close();
            ps.close();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return obj;
    }


    // SEARCH USER BY ID

    public User searchUser(int userId) {

        Connection connection = ConnectionManager.getConnection();

        User obj = null;

        String query = "select * from users where user_id = ?";

        try {

            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);

            ps.setInt(1, userId);

            ResultSet set = ps.executeQuery();

            if (set.next()) {

                obj = new User();

                obj.setUserId(set.getInt("user_id"));
                obj.setName(set.getString("name"));
                obj.setEmail(set.getString("email"));
                obj.setPhone(set.getString("phone"));
                obj.setPassword(set.getString("password"));
                obj.setRole(set.getString("role"));

            }

            set.close();
            ps.close();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return obj;
    }


    // SEARCH USER BY EMAIL

    public User searchUserByEmail(String email) {

        Connection connection = ConnectionManager.getConnection();

        User obj = null;

        String query = "select * from users where email = ?";

        try {

            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);

            ps.setString(1, email);

            ResultSet set = ps.executeQuery();

            if (set.next()) {

                obj = new User();

                obj.setUserId(set.getInt("user_id"));
                obj.setName(set.getString("name"));
                obj.setEmail(set.getString("email"));
                obj.setPhone(set.getString("phone"));
                obj.setPassword(set.getString("password"));
                obj.setRole(set.getString("role"));

            }

            set.close();
            ps.close();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return obj;
    }


    // GET ALL STUDENTS

    public List<User> getAllStudents() {

        Connection connection = ConnectionManager.getConnection();

        List<User> userList = new ArrayList<User>();

        String query = "select * from users where role = 'STUDENT'";

        try {

            connection.setAutoCommit(true);

            PreparedStatement ps = connection.prepareStatement(query);

            ResultSet set = ps.executeQuery();

            while (set.next()) {

                User obj = new User();

                obj.setUserId(set.getInt("user_id"));
                obj.setName(set.getString("name"));
                obj.setEmail(set.getString("email"));
                obj.setPhone(set.getString("phone"));
                obj.setRole(set.getString("role"));

                userList.add(obj);
            }

            set.close();
            ps.close();
            connection.close();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return userList;
    }


    // EDIT STUDENT

    public boolean editUser(User obj) {

        connection = ConnectionManager.getConnection();

        String query = "update users set name = ?, email = ?, phone = ? where user_id = ? and role = 'STUDENT'";

        try {

            PreparedStatement statement = connection.prepareStatement(query);

            statement.setString(1, obj.getName());
            statement.setString(2, obj.getEmail());
            statement.setString(3, obj.getPhone());
            statement.setInt(4, obj.getUserId());

            int count = statement.executeUpdate();

            if (count == 0) {
                return false;
            } else {
                return true;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }


    // DELETE STUDENT


 // DELETE STUDENT

 public boolean deleteUser(int userId) {

     connection = ConnectionManager.getConnection();

     if (connection == null) {
         return false;
     }

     PreparedStatement checkStatement = null;
     PreparedStatement deleteStatement = null;
     ResultSet resultSet = null;

     try {

         // First check whether the student has reported any items
         String checkQuery =
                 "SELECT COUNT(*) FROM items WHERE user_id = ?";

         checkStatement = connection.prepareStatement(checkQuery);
         checkStatement.setInt(1, userId);

         resultSet = checkStatement.executeQuery();

         if (resultSet.next()) {

             int itemCount = resultSet.getInt(1);

             if (itemCount > 0) {

                 System.out.println(
                     "Cannot delete student. Student has "
                     + itemCount + " item reports."
                 );

                 return false;
             }
         }

         resultSet.close();
         checkStatement.close();

         // Delete student only if there are no item reports
         String deleteQuery =
                 "DELETE FROM users WHERE user_id = ? AND role = 'STUDENT'";

         deleteStatement = connection.prepareStatement(deleteQuery);
         deleteStatement.setInt(1, userId);

         int count = deleteStatement.executeUpdate();

         return count > 0;

     } catch (SQLException e) {

         e.printStackTrace();
         return false;

     } finally {

         try {
             if (resultSet != null) resultSet.close();
             if (checkStatement != null) checkStatement.close();
             if (deleteStatement != null) deleteStatement.close();
         } catch (SQLException e) {
             e.printStackTrace();
         }
     }
 }

}
