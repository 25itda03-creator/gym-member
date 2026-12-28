package in.kce.wad.model;

public class GymMember {

    private int id;
    private String memberName;
    private String plan;
    private int months;
    private double fee;
    private String trainer;

    public GymMember() {
    }

    public GymMember(String memberName,
                     String plan,
                     int months,
                     double fee,
                     String trainer) {

        this.memberName = memberName;
        this.plan = plan;
        this.months = months;
        this.fee = fee;
        this.trainer = trainer;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getMemberName() {
        return memberName;
    }

    public void setMemberName(String memberName) {
        this.memberName = memberName;
    }

    public String getPlan() {
        return plan;
    }

    public void setPlan(String plan) {
        this.plan = plan;
    }

    public int getMonths() {
        return months;
    }

    public void setMonths(int months) {
        this.months = months;
    }

    public double getFee() {
        return fee;
    }

    public void setFee(double fee) {
        this.fee = fee;
    }

    public String getTrainer() {
        return trainer;
    }

    public void setTrainer(String trainer) {
        this.trainer = trainer;
    }
}