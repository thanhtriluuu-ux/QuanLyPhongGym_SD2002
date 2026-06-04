package dao;

import java.sql.*;
import java.util.*;

import entity.Payment;
import utils.DBConnect;

public class PaymentDAO {

    // Thêm thanh toán
    public boolean addPayment(Payment p) {
        String sql = "INSERT INTO Payments(MemberID, Amount) VALUES(?, ?)";

        try (
            Connection conn = DBConnect.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)
        ) {

            ps.setString(1, p.getMemberID());
            ps.setDouble(2, p.getAmount());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Lấy toàn bộ giao dịch
    public List<Payment> getAllPayments() {

        List<Payment> list = new ArrayList<>();

        String sql =
                "SELECT * FROM Payments " +
                "ORDER BY PaymentDate DESC";

        try (
            Connection conn = DBConnect.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                Payment p = new Payment();

                p.setPaymentID(rs.getInt("PaymentID"));
                p.setMemberID(rs.getString("MemberID"));
                p.setAmount(rs.getDouble("Amount"));
                p.setPaymentDate(rs.getTimestamp("PaymentDate"));

                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Tìm theo mã hội viên
    public List<Payment> getPaymentsByMemberID(String memberID) {

        List<Payment> list = new ArrayList<>();

        String sql =
                "SELECT * FROM Payments " +
                "WHERE MemberID = ? " +
                "ORDER BY PaymentDate DESC";

        try (
            Connection conn = DBConnect.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)
        ) {

            ps.setString(1, memberID);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Payment p = new Payment();

                p.setPaymentID(rs.getInt("PaymentID"));
                p.setMemberID(rs.getString("MemberID"));
                p.setAmount(rs.getDouble("Amount"));
                p.setPaymentDate(rs.getTimestamp("PaymentDate"));

                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Tìm theo tháng + năm
    public List<Payment> searchByMonthYear(int month, int year) {

        List<Payment> list = new ArrayList<>();

        String sql =
                "SELECT * FROM Payments " +
                "WHERE MONTH(PaymentDate)=? " +
                "AND YEAR(PaymentDate)=? " +
                "ORDER BY PaymentDate DESC";

        try (
            Connection conn = DBConnect.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)
        ) {

            ps.setInt(1, month);
            ps.setInt(2, year);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Payment p = new Payment();

                p.setPaymentID(rs.getInt("PaymentID"));
                p.setMemberID(rs.getString("MemberID"));
                p.setAmount(rs.getDouble("Amount"));
                p.setPaymentDate(rs.getTimestamp("PaymentDate"));

                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Tìm kiếm tổng hợp
    public List<Payment> searchPayments(String memberID,
                                        String month,
                                        String year) {

        List<Payment> list = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT * FROM Payments WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();

        if (memberID != null && !memberID.trim().isEmpty()) {
            sql.append(" AND MemberID = ? ");
            params.add(memberID.trim());
        }

        if (month != null && !month.trim().isEmpty()) {
            sql.append(" AND MONTH(PaymentDate) = ? ");
            params.add(Integer.parseInt(month));
        }

        if (year != null && !year.trim().isEmpty()) {
            sql.append(" AND YEAR(PaymentDate) = ? ");
            params.add(Integer.parseInt(year));
        }

        sql.append(" ORDER BY PaymentDate DESC");

        try (
            Connection conn = DBConnect.getConnection();
            PreparedStatement ps =
                    conn.prepareStatement(sql.toString())
        ) {

            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Payment p = new Payment();

                p.setPaymentID(rs.getInt("PaymentID"));
                p.setMemberID(rs.getString("MemberID"));
                p.setAmount(rs.getDouble("Amount"));
                p.setPaymentDate(rs.getTimestamp("PaymentDate"));

                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}