package dao;

import db.DBContext;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import models.Voucher;

/**
 *
 * @author Tran Gia Dat - CE190694
 */
public class VoucherDAO extends DBContext {

    public Voucher findActiveByCode(String code) {
        try {
            String sql = "SELECT * FROM Voucher " +
                     "WHERE Code = ? " +
                     "AND IsActive = 1 " +
                     "AND (StartDate IS NULL OR StartDate <= GETDATE()) " +
                     "AND (ExpiryDate IS NULL OR ExpiryDate >= GETDATE())";
            Object[] params = {code};
            ResultSet rs = this.executeQuery(sql, params);
            if (rs.next()) {
                Voucher v = new Voucher();
                v.setVoucherID(rs.getInt("VoucherID"));
                v.setCode(rs.getString("Code"));
                v.setDiscountPercentage(rs.getBigDecimal("DiscountPercentage"));
                v.setMaxReducing(rs.getBigDecimal("MaxReducing"));
                v.setMinOrderValue(rs.getBigDecimal("MinOrderValue"));
                v.setIsActive(rs.getBoolean("IsActive"));
                v.setUsageCount(rs.getInt("UsageCount"));
                return v;
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return null;
    }

    public boolean isCodeExists(String code) {
        if (code == null) return false;
        String sql = "SELECT 1 FROM Voucher WHERE Code = ?";
        try (PreparedStatement ps = this.getConnection().prepareStatement(sql)) {
            ps.setString(1, code);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public void increaseUsageCount(int voucherId, int inc) {
        try {
            String sql = "UPDATE Voucher SET UsageCount = UsageCount + ? WHERE VoucherID = ?";
            Object[] params = {inc, voucherId};
            this.executeNonQuery(sql, params);
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }

    private models.Voucher map(ResultSet rs) throws SQLException {
        models.Voucher v = new models.Voucher();
        v.setVoucherID(rs.getInt("VoucherID"));
        try {
            v.setName(rs.getString("Name"));
        } catch (SQLException ignored) {
        }
        v.setCode(rs.getString("Code"));
        v.setDescription(rs.getString("Description"));
        try {
            v.setDiscountPercentage(rs.getBigDecimal("DiscountPercentage"));
        } catch (SQLException ignored) {
        }
        try {
            v.setMaxReducing(rs.getBigDecimal("MaxReducing"));
        } catch (SQLException ignored) {
        }
        try {
            v.setMinOrderValue(rs.getBigDecimal("MinOrderValue"));
        } catch (SQLException ignored) {
        }
        try {
            v.setStartDate(rs.getDate("StartDate"));
        } catch (SQLException ignored) {
        }
        try {
            v.setExpiryDate(rs.getDate("ExpiryDate"));
        } catch (SQLException ignored) {
        }
        try {
            v.setQuantity(rs.getInt("Quantity"));
        } catch (SQLException ignored) {
        }
        try {
            v.setActive(rs.getBoolean("IsActive"));
        } catch (SQLException ignored) {
        }
        try {
            v.setUsageCount((Integer) rs.getObject("UsageCount"));
        } catch (SQLException ignored) {
        }
        try {
            v.setMaxUsagePerUser((Integer) rs.getObject("MaxUsagePerUser"));
        } catch (SQLException ignored) {
        }
        return v;
    }

    public List<models.Voucher> getAllAvailableVouchers() {
        List<models.Voucher> list = new ArrayList<>();
        // NOTE:
        // Sử dụng so sánh theo ngày (CAST(GETDATE() AS DATE)) để voucher còn hạn trong ngày ExpiryDate không bị loại bỏ.
        // Nếu ExpiryDate là kiểu DATE (00:00) thì so sánh với GETDATE() dạng datetime sẽ coi là hết hạn từ đầu ngày.
        String sql = "SELECT * FROM Voucher WHERE IsActive = 1 "
                + "AND (StartDate IS NULL OR StartDate <= CAST(GETDATE() AS DATE)) "
                + "AND (ExpiryDate IS NULL OR ExpiryDate >= CAST(GETDATE() AS DATE)) "
                + "ORDER BY ExpiryDate ASC";
        try (PreparedStatement ps = this.getConnection().prepareStatement(sql)) {
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(map(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public models.Voucher getVoucherById(int id) {
        String sql = "SELECT * FROM Voucher WHERE VoucherID = ?";
        try ( PreparedStatement ps = this.getConnection().prepareStatement(sql)) {
            ps.setInt(1, id);
            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return map(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<models.Voucher> getAllVouchersForManager(String keyword, String status, String sortBy) {
        List<models.Voucher> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM Voucher WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (Name LIKE ? OR Code LIKE ?)");
            String like = "%" + keyword.trim() + "%";
            params.add(like);
            params.add(like);
        }
        if (status != null && !status.trim().isEmpty()) {
            String s = status.trim().toLowerCase();
            if (s.equals("active") || s.equals("1") || s.equals("true")) {
                sql.append(" AND IsActive = 1");
            } else if (s.equals("inactive") || s.equals("0") || s.equals("false")) {
                sql.append(" AND IsActive = 0");
            }
        }
        // Sorting
        String orderBy;
        if (sortBy == null || sortBy.isEmpty() || sortBy.equalsIgnoreCase("newest")) {
            orderBy = " ORDER BY VoucherID DESC";
        } else if (sortBy.equalsIgnoreCase("oldest")) {
            orderBy = " ORDER BY VoucherID ASC";
        } else if (sortBy.equalsIgnoreCase("expiry_asc")) {
            orderBy = " ORDER BY ExpiryDate ASC";
        } else if (sortBy.equalsIgnoreCase("expiry_desc")) {
            orderBy = " ORDER BY ExpiryDate DESC";
        } else if (sortBy.equalsIgnoreCase("start_asc")) {
            orderBy = " ORDER BY StartDate ASC";
        } else if (sortBy.equalsIgnoreCase("start_desc")) {
            orderBy = " ORDER BY StartDate DESC";
        } else {
            orderBy = " ORDER BY VoucherID DESC";
        }
        sql.append(orderBy);

        try ( PreparedStatement ps = this.getConnection().prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try ( ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(map(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean addVoucher(models.Voucher v) {
        // Basic duplicate code check
        String checkSql = "SELECT COUNT(*) FROM Voucher WHERE Code = ?";
        String insertSql = "INSERT INTO Voucher (Code, Description, DiscountPercentage, MaxReducing, MinOrderValue, StartDate, ExpiryDate, Quantity, Name, IsActive, UsageCount, MaxUsagePerUser) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            System.out.println("DEBUG DAO: Checking for duplicate code: " + v.getCode());
            try ( PreparedStatement cps = this.getConnection().prepareStatement(checkSql)) {
                cps.setString(1, v.getCode());
                try ( ResultSet rs = cps.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        System.out.println("DEBUG DAO: Code already exists in database");
                        return false; // duplicate code
                    }
                }
            }
            System.out.println("DEBUG DAO: Code is unique. Attempting to insert...");
            System.out.println("DEBUG DAO: Voucher details - Code: " + v.getCode() + ", Name: " + v.getName() +
                             ", Quantity: " + v.getQuantity() + ", IsActive: " + v.isActive());
            try ( PreparedStatement ps = this.getConnection().prepareStatement(insertSql)) {
                ps.setString(1, v.getCode());
                ps.setString(2, v.getDescription());
                if (v.getDiscountPercentage() != null) ps.setBigDecimal(3, v.getDiscountPercentage()); else ps.setNull(3, java.sql.Types.DECIMAL);
                if (v.getMaxReducing() != null) ps.setBigDecimal(4, v.getMaxReducing()); else ps.setNull(4, java.sql.Types.DECIMAL);
                if (v.getMinOrderValue() != null) ps.setBigDecimal(5, v.getMinOrderValue()); else ps.setNull(5, java.sql.Types.DECIMAL);
                if (v.getStartDate() != null) ps.setDate(6, v.getStartDate()); else ps.setNull(6, java.sql.Types.DATE);
                if (v.getExpiryDate() != null) ps.setDate(7, v.getExpiryDate()); else ps.setNull(7, java.sql.Types.DATE);
                ps.setInt(8, v.getQuantity()); // primitive int -> default 0 if not set
                ps.setString(9, v.getName());
                ps.setBoolean(10, v.isActive());
                Integer usage = v.getUsageCount();
                if (usage == null) usage = 0;
                ps.setInt(11, usage);
                if (v.getMaxUsagePerUser() == null) {
                    ps.setNull(12, java.sql.Types.INTEGER);
                } else {
                    ps.setInt(12, v.getMaxUsagePerUser());
                }
                int rows = ps.executeUpdate();
                System.out.println("DEBUG DAO: Insert executed. Rows affected: " + rows);
                return rows > 0;
            }
        } catch (SQLException e) {
            System.err.println("DEBUG DAO: SQL Exception occurred!");
            System.err.println("DEBUG DAO: Error message: " + e.getMessage());
            System.err.println("DEBUG DAO: SQL State: " + e.getSQLState());
            System.err.println("DEBUG DAO: Error Code: " + e.getErrorCode());
            e.printStackTrace();
            return false; // general failure
        }
    }

    public boolean updateVoucher(models.Voucher v) {
        String sql = "UPDATE Voucher SET Code = ?, Description = ?, DiscountPercentage = ?, MaxReducing = ?, MinOrderValue = ?, StartDate = ?, ExpiryDate = ?, Quantity = ?, Name = ?, IsActive = ?, MaxUsagePerUser = ? WHERE VoucherID = ?";
        try ( PreparedStatement ps = this.getConnection().prepareStatement(sql)) {
            ps.setString(1, v.getCode());
            ps.setString(2, v.getDescription());
            if (v.getDiscountPercentage() != null) ps.setBigDecimal(3, v.getDiscountPercentage()); else ps.setNull(3, java.sql.Types.DECIMAL);
            if (v.getMaxReducing() != null) ps.setBigDecimal(4, v.getMaxReducing()); else ps.setNull(4, java.sql.Types.DECIMAL);
            if (v.getMinOrderValue() != null) ps.setBigDecimal(5, v.getMinOrderValue()); else ps.setNull(5, java.sql.Types.DECIMAL);
            if (v.getStartDate() != null) ps.setDate(6, v.getStartDate()); else ps.setNull(6, java.sql.Types.DATE);
            if (v.getExpiryDate() != null) ps.setDate(7, v.getExpiryDate()); else ps.setNull(7, java.sql.Types.DATE);
            ps.setInt(8, v.getQuantity());
            ps.setString(9, v.getName());
            ps.setBoolean(10, v.isActive());
            if (v.getMaxUsagePerUser() == null) {
                ps.setNull(11, java.sql.Types.INTEGER);
            } else {
                ps.setInt(11, v.getMaxUsagePerUser());
            }
            ps.setInt(12, v.getVoucherID());
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteVoucher(int voucherId) {
        String sql = "DELETE FROM Voucher WHERE VoucherID = ?";
        try ( PreparedStatement ps = this.getConnection().prepareStatement(sql)) {
            ps.setInt(1, voucherId);
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public void decreaseUsageCount(Integer voucherId, int delta) {
        if (voucherId == null) {
            return;
        }

        String sql = "       UPDATE Voucher\n"
                + "        SET UsageCount = CASE WHEN UsageCount - ? < 0 THEN 0 ELSE UsageCount - ? END\n"
                + "        WHERE VoucherID = ?";

        Object[] params = {delta, delta, voucherId};

        try {
            this.executeNonQuery(sql, params);
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
