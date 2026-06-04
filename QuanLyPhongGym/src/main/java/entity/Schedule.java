package entity;

public class Schedule {

    private int scheduleID;
    private String memberID;
    private int trainerID;
    private String scheduleTime;

    public Schedule() {
    }

    // Khởi tạo nhanh không cần truyền scheduleID (vì SQL tự tăng)
    public Schedule(String memberID, int trainerID, String scheduleTime) {
        this.memberID = memberID;
        this.trainerID = trainerID;
        this.scheduleTime = scheduleTime;
    }

    public int getScheduleID() {
        return scheduleID;
    }

    public void setScheduleID(int scheduleID) {
        this.scheduleID = scheduleID;
    }

    public String getMemberID() {
        return memberID;
    }

    public void setMemberID(String memberID) {
        this.memberID = memberID;
    }

    public int getTrainerID() {
        return trainerID;
    }

    public void setTrainerID(int trainerID) {
        this.trainerID = trainerID;
    }

    public String getScheduleTime() {
        return scheduleTime;
    }

    public void setScheduleTime(String scheduleTime) {
        this.scheduleTime = scheduleTime;
    }
}