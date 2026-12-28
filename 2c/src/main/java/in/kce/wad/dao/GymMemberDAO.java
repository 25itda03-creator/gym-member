package in.kce.wad.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import in.kce.wad.model.GymMember;
import in.kce.wad.util.DBUtil;

public class GymMemberDAO {

    // Insert gym member
    public boolean insertMember(GymMember member)
            throws Exception {

        String sql = "INSERT INTO gym_members "
            + "(member_name, membership_plan, months, fee, trainer) "
            + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps =
                 con.prepareStatement(sql)) {

            ps.setString(1, member.getMemberName());
            ps.setString(2, member.getPlan());
            ps.setInt(3, member.getMonths());
            ps.setDouble(4, member.getFee());
            ps.setString(5, member.getTrainer());

            return ps.executeUpdate() > 0;
        }
    }

    // Display all gym members
    public List<GymMember> getAllMembers()
            throws Exception {

        List<GymMember> members = new ArrayList<>();

        String sql = "SELECT * FROM gym_members ORDER BY id";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps =
                 con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                GymMember member = new GymMember();

                member.setId(rs.getInt("id"));
                member.setMemberName(
                    rs.getString("member_name"));
                member.setPlan(
                    rs.getString("membership_plan"));
                member.setMonths(
                    rs.getInt("months"));
                member.setFee(
                    rs.getDouble("fee"));
                member.setTrainer(
                    rs.getString("trainer"));

                members.add(member);
            }
        }

        return members;
    }
}