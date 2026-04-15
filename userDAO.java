package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import connection.connectionManager;
import model.User;

public class userDAO {

    public boolean registerUser(User bean) {
        int userID = bean.getUserID();
        String username = bean.getUsername();
        String email = bean.getEmail();
        String password = bean.getPassword();
        String phoneNo = bean.getPhoneNo();

        String sql = "INSERT INTO user (userID, username, email, password, phoneNo) VALUES (?, ?, ?, ?, ?)";

        try (Connection con = connectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userID);
            ps.setString(2, username);
            ps.setString(3, email);
            ps.setString(4, password);
            ps.setString(5, phoneNo);

            ps.executeUpdate();
            System.out.println("Successfully Registered");
            return true;
        } catch (SQLException e) {
            System.err.println("SQL exception occurred while registering user: " + e.getMessage());
            return false;
        }
    }

    public boolean validateUser(User bean) {
        String username = bean.getUsername();
        String password = bean.getPassword();

        String sql = "SELECT * FROM user WHERE username = ? AND password = ?";

        try (Connection con = connectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            System.err.println("SQL exception occurred while validating user: " + e.getMessage());
            return false;
        }
    }

    public boolean validateAdmin(User bean) {
        String username = bean.getUsername();
        String password = bean.getPassword();

        String sql = "SELECT * FROM admin WHERE username = ? AND password = ?";

        try (Connection con = connectionManager.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            System.err.println("SQL exception occurred while validating admin: " + e.getMessage());
            return false;
        }
    }
}
