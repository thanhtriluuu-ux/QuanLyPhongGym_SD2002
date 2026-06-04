package dao;

import java.sql.*;
import java.util.*;

import entity.Trainer;
import utils.DBConnect;

public class TrainerDAO {

    public List<Trainer> getAllTrainers() {

        List<Trainer> list = new ArrayList<>();

        try (
            Connection conn = DBConnect.getConnection();
            PreparedStatement ps =
                conn.prepareStatement("SELECT * FROM Trainers");
            ResultSet rs = ps.executeQuery();
        ) {

            while(rs.next()) {

                Trainer t = new Trainer();

                t.setTrainerID(
                    rs.getInt("TrainerID"));

                t.setTrainerName(
                    rs.getString("TrainerName"));

                t.setPhone(
                    rs.getString("Phone"));

                list.add(t);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean addTrainer(Trainer t) {

        String sql =
            "INSERT INTO Trainers(TrainerName, Phone) VALUES(?, ?)";

        try (
            Connection conn = DBConnect.getConnection();
            PreparedStatement ps =
                conn.prepareStatement(sql);
        ) {

            ps.setString(1,
                t.getTrainerName());

            ps.setString(2,
                t.getPhone());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}