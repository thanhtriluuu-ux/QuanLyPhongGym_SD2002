package entity;

public class Member {
    private String memberID;
    private String fullName;
    private String phone;
    private String email;
    private String address;
    private String gymPackage; // 1. ĐÃ THÊM BIẾN NÀY ĐỂ LƯU GÓI TẬP
    private String status;

    public Member() {
    }

    public String getMemberID() {
        return memberID;
    }

    public void setMemberID(String memberID) {
        this.memberID = memberID;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    // 2. ĐÃ THÊM HÀM GETTER ĐỂ LẤY GÓI TẬP
    public String getGymPackage() {
        return gymPackage;
    }

    // 3. ĐÃ THÊM HÀM SETTER ĐỂ GÁN GÓI TẬP
    public void setGymPackage(String gymPackage) {
        this.gymPackage = gymPackage;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}