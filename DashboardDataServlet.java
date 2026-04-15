package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.json.JSONObject;
import connection.connectionManager;

@WebServlet("/fetchDashboardData")
public class DashboardDataServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = connectionManager.getConnection();
            String sqlBookings = "SELECT COUNT(*) AS totalBookings FROM bookingticket";
            String sqlUsers = "SELECT COUNT(*) AS totalUsers FROM user";
            
            statement = connection.prepareStatement(sqlBookings);
            resultSet = statement.executeQuery();

            JSONObject json = new JSONObject();
            if (resultSet.next()) {
                json.put("totalBookings", resultSet.getInt("totalBookings"));
            }

            statement = connection.prepareStatement(sqlUsers);
            resultSet = statement.executeQuery();
            if (resultSet.next()) {
                json.put("totalUsers", resultSet.getInt("totalUsers"));
            }

            response.setContentType("application/json");
            response.getWriter().print(json.toString());
            response.getWriter().flush();

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (resultSet != null) resultSet.close();
                if (statement != null) statement.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
