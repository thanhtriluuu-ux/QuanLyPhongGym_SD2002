package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import entity.User;
import utils.DBConnect;

public class UserDAO {

    public boolean register(User user) {

        try {

            Connection conn =
                    DBConnect.getConnection();

            String sql =
                    "INSERT INTO Users(Username,Email,Password) VALUES(?,?,?)";

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1,user.getUsername());
            ps.setString(2,user.getEmail());
            ps.setString(3,user.getPassword());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public User login(String username,
                      String password) {

        try {

            Connection conn =
                    DBConnect.getConnection();

            String sql =
                "SELECT * FROM Users WHERE Username=? AND Password=?";

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs =
                    ps.executeQuery();

            if(rs.next()) {

                User u = new User();

                u.setUserId(
                    rs.getInt("UserID"));

                u.setUsername(
                    rs.getString("Username"));

                return u;
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return null;
    }
}