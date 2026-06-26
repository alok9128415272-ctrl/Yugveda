package dao;

import model.Enquiry;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class EnquiryDAO {
    public boolean save(Enquiry enquiry) throws SQLException {
        String sql = "INSERT INTO enquiries (user_id, product_id, name, email, phone, message) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            if (enquiry.getUserId() > 0) {
                ps.setInt(1, enquiry.getUserId());
            } else {
                ps.setNull(1, java.sql.Types.INTEGER);
            }
            ps.setInt(2, enquiry.getProductId());
            ps.setString(3, enquiry.getName());
            ps.setString(4, enquiry.getEmail());
            ps.setString(5, enquiry.getPhone());
            ps.setString(6, enquiry.getMessage());
            return ps.executeUpdate() > 0;
        }
    }

    public List<Enquiry> getAllEnquiries() throws SQLException {
        List<Enquiry> enquiries = new ArrayList<>();
        String sql = "SELECT e.*, p.name AS product_name FROM enquiries e JOIN products p ON e.product_id = p.id ORDER BY e.id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Enquiry enquiry = new Enquiry();
                enquiry.setId(rs.getInt("id"));
                enquiry.setUserId(rs.getInt("user_id"));
                enquiry.setProductId(rs.getInt("product_id"));
                enquiry.setProductName(rs.getString("product_name"));
                enquiry.setName(rs.getString("name"));
                enquiry.setEmail(rs.getString("email"));
                enquiry.setPhone(rs.getString("phone"));
                enquiry.setMessage(rs.getString("message"));
                enquiry.setStatus(rs.getString("status"));
                enquiry.setCreatedAt(rs.getString("created_at"));
                enquiries.add(enquiry);
            }
        }
        return enquiries;
    }

    public boolean updateStatus(int id, String status) throws SQLException {
        String sql = "UPDATE enquiries SET status = ? WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean deleteEnquiry(int id) throws SQLException {
        String sql = "DELETE FROM enquiries WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}
