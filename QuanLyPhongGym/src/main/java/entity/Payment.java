package entity;
import java.sql.Timestamp;

public class Payment {
    private int paymentID; // Đảm bảo đồng bộ
    private String memberID;
    private double amount;
    private Timestamp paymentDate;

    // Getter và Setter
    public int getPaymentID() { return paymentID; }
    public void setPaymentID(int paymentID) { this.paymentID = paymentID; }
    
    public String getMemberID() { return memberID; }
    public void setMemberID(String memberID) { this.memberID = memberID; }

    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }

    public Timestamp getPaymentDate() { return paymentDate; }
    public void setPaymentDate(Timestamp paymentDate) { this.paymentDate = paymentDate; }
}