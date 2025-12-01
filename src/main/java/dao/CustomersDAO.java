/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import db.DBContext;
import models.Customer;
import models.Customer.Gender;
import models.Customer.Status;
import utils.PasswordUtils;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 *
 * @author Do Ho Gia Huy - CE191293 (Chứa các chức năng đã hợp nhất từ
 * CustomerDAO) (Phiên bản đã sửa lỗi logic Đọc/Ghi Status)
 */
public class CustomersDAO extends DBContext {

    /**
     * Helper Ánh xạ ResultSet sang đối tượng Customer (chế độ xem công khai)
     * **ĐÃ SỬA LỖI**: Xử lý tất cả các biến thể Status ("Active", "Banned",
     * "ACTIVE", "BANNED")
     */
    private Customer mapCustomerView(ResultSet rs) throws SQLException {
        Customer c = new Customer();
        c.setCustomerId(rs.getString("CustomerID"));
        c.setCustomerName(rs.getString("CustomerName"));
        c.setEmail(rs.getString("Email"));
        c.setPhone(rs.getString("Phone"));
        c.setAddress(rs.getString("Address"));
        c.setAvatar(rs.getString("Avatar"));

        // Xử lý Gender (có thể null)
        try {
            String genderStr = rs.getString("Gender");
            if (genderStr != null && !genderStr.trim().isEmpty()) {
                c.setGender(Gender.valueOf(genderStr.toUpperCase()));
            }
        } catch (Exception e) {
            // Bỏ qua nếu Gender là null hoặc không hợp lệ
        }

        // Xử lý Status (có thể null hoặc giá trị cũ/mới)
        try {
            String dbStatus = rs.getString("Status");
            if (dbStatus == null || dbStatus.trim().isEmpty()) {
                c.setStatus(Status.BANNED); // Mặc định là BANNED nếu không rõ
            } else {
                // Chuyển đổi linh hoạt
                switch (dbStatus.toUpperCase()) {
                    case "ACTIVE":
                        c.setStatus(Status.ACTIVE);
                        break;
                    case "BANNED":
                        c.setStatus(Status.BANNED);
                        break;
                    default:
                        c.setStatus(Status.BANNED); // Mặc định là BANNED nếu không khớp
                }
            }
        } catch (Exception e) {
            // Trạng thái không hợp lệ hoặc null
            c.setStatus(Status.BANNED); // Đảm bảo không bao giờ null
        }
        return c;
    }

    /**
     * **ĐÃ SỬA LỖI**: Sử dụng logic mapCustomerView để ánh xạ Status/Gender
     */
    public Customer loginWithEmailAndPassword(String email, String password) {
        Customer user = null;
        String query = "SELECT * FROM Customer WHERE Email = ?";
        try ( ResultSet rs = executeQuery(query, new Object[]{email})) {
            if (rs.next()) { // Email là duy nhất, dùng if thay vì while
                String hashedPassword = rs.getString("Password");
                if (PasswordUtils.checkPassword(password, hashedPassword)) {
                    user = mapCustomerView(rs); // Sử dụng helper đã sửa
                    user.setPassword(rs.getString("Password")); // Bổ sung mật khẩu
                } else {
                    user = null;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    public boolean emailExists(String email) {
        String query = "SELECT COUNT(*) FROM Customer WHERE Email = ?";
        try ( ResultSet rs = executeQuery(query, new Object[]{email})) {
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    //get next customerId to create new customer
    public String createCustomerID() {
        String sql = "SELECT CustomerID FROM Customer";
        try ( ResultSet rs = executeQuery(sql)) {
            int maxNumber = 0;
            while (rs.next()) {
                String id = rs.getString(1);
                if (id != null) {
                    int number = extractNumber(id);
                    if (number > maxNumber) {
                        maxNumber = number;
                    }
                }
            }
            return String.format("C%03d", maxNumber + 1);
        } catch (Exception e) {
            System.out.println("Error function getNextCustomerId: " + e.getMessage());
        }
        return null;
    }

    //get number id max
    private int extractNumber(String id) {
        Pattern pattern = Pattern.compile("C(\\d+)");
        Matcher matcher = pattern.matcher(id);
        if (matcher.matches()) {
            return Integer.parseInt(matcher.group(1));
        }
        throw new IllegalArgumentException("Invalid ID format: " + id);
    }

    /**
     * **ĐÃ SỬA LỖI**: Ghi "Active"/"Banned" để tuân thủ ràng buộc DB
     */
    public void registerUser(Customer user) {
        String customerID = createCustomerID();
        user.setCustomerId(customerID);
        // Dịch Enum sang chuỗi "Active"/"Banned"
        String statusToDb = (user.getStatus() == Status.ACTIVE) ? "ACTIVE" : "BANNED";

        String sql = "INSERT INTO Customer (CustomerID, CustomerName, Email, Password, Phone, Address, Avatar, Status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            executeNonQuery(sql, new Object[]{
                user.getCustomerId(),
                user.getCustomerName(),
                user.getEmail(),
                user.getPassword(),
                user.getPhone(),
                user.getAddress(),
                user.getAvatar(),
                statusToDb // Ghi chuỗi tuân thủ ràng buộc
            });
            System.out.println("User registered successfully with ID: " + customerID);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /**
     * **ĐÃ SỬA LỖI**: Ghi "Active"/"Banned" để tuân thủ ràng buộc DB
     */
    public void registerUserAPI(Customer user) {
        String customerID = createCustomerID();
        user.setCustomerId(customerID);
        // Dịch Enum sang chuỗi "Active"/"Banned"
        String statusToDb = (user.getStatus() == Status.ACTIVE) ? "ACTIVE" : "BANNED";

        String sql = "INSERT INTO Customer (CustomerID, CustomerName, Email, Password, Gender, Avatar, Status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try {
            executeNonQuery(sql, new Object[]{
                user.getCustomerId(),
                user.getCustomerName(),
                user.getEmail(),
                user.getPassword(),
                user.getGender().name(),
                user.getAvatar(),
                statusToDb // Ghi chuỗi tuân thủ ràng buộc
            });
            System.out.println("User registered successfully with ID: " + customerID);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public Customer getUserByEmail(String email) {
        Customer user = null;
        String query = "SELECT * FROM Customer WHERE Email = ?";
        try ( ResultSet rs = executeQuery(query, new Object[]{email})) {
            if (rs.next()) { // Email là duy nhất
                user = mapCustomerView(rs); // Sử dụng helper
            } else {
                user = null;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    public void updatePassword(String customerId, String newPassword) {
        String sql = "UPDATE Customer SET Password = ? WHERE CustomerID = ?";
        try {
            String hashedPassword = PasswordUtils.hashPassword(newPassword);
            executeNonQuery(sql, new Object[]{hashedPassword, customerId});
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Lưu token khôi phục mật khẩu và thời gian hết hạn của token
    public void saveResetToken(String email, String token, LocalDateTime expiryTime) {
        String sql = "UPDATE Customer SET PasswordRecoveryToken = ?, TokenExpiry = ? WHERE Email = ?";
        try {
            executeNonQuery(sql, new Object[]{
                token,
                expiryTime.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")),
                email
            });
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Kiểm tra tính hợp lệ của token (thời gian hết hạn)
    public boolean isTokenValid(String token) {
        String sql = "SELECT TokenExpiry FROM Customer WHERE PasswordRecoveryToken = ?";
        try ( ResultSet rs = executeQuery(sql, new Object[]{token})) {
            if (rs.next()) {
                LocalDateTime tokenExpiry = rs.getTimestamp("TokenExpiry").toLocalDateTime();
                return tokenExpiry.isAfter(LocalDateTime.now());
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public void updatePasswordByEmail(String email, String newPassword) {
        String sql = "UPDATE Customer SET password = ? WHERE email = ?";
        try {
            executeNonQuery(sql, new Object[]{newPassword, email});
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateCustomer(Customer user) {
        String sql = "UPDATE Customer SET CustomerName = ?, Phone = ?, Address = ?, Avatar = ?, Gender = ? WHERE CustomerID = ?";
        try {
            executeNonQuery(sql, new Object[]{
                user.getCustomerName(),
                user.getPhone(),
                user.getAddress(),
                user.getAvatar(),
                user.getGender().name(),
                user.getCustomerId()
            });
            System.out.println("Save profile successfully with ID: " + user.getCustomerId());
        } catch (Exception e) {
            e.printStackTrace();

        }
    }

    /**
     * Lấy đầy đủ thông tin (gồm mật khẩu) **ĐÃ SỬA LỖI**: Sử dụng logic
     * mapCustomerView để ánh xạ Status/Gender
     */
    public Customer getCustomerByID(String id) {
        Customer user = null;
        String query = "SELECT * FROM Customer WHERE CustomerID = ?";
        try ( ResultSet rs = executeQuery(query, new Object[]{id})) {
            if (rs.next()) { // ID là duy nhất
                user = mapCustomerView(rs); // Sử dụng helper đã sửa
                user.setPassword(rs.getString("Password")); // Bổ sung mật khẩu
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    /**
     * Lấy thông tin người dùng công khai (không có mật khẩu)
     */
    public Customer getUserByID(String id) {
        Customer user = null;
        String query = "SELECT * FROM Customer WHERE CustomerID = ?";
        try ( ResultSet rs = executeQuery(query, new Object[]{id})) {
            if (rs.next()) { // ID là duy nhất
                user = mapCustomerView(rs); // Sử dụng helper
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    public void updateUser(Customer customer) {
        String sql = "UPDATE Customer SET CustomerName = ?, Email = ?, Phone = ?, Address = ?, Avatar = ? WHERE CustomerID = ?";
        try {
            executeNonQuery(sql, new Object[]{
                customer.getCustomerName(),
                customer.getEmail(),
                customer.getPhone(),
                customer.getAddress(),
                customer.getAvatar(),
                customer.getCustomerId()
            });
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * Lấy tất cả khách hàng (chế độ xem công khai)
     */
    public List<Customer> getAllCustomers() {
        List<Customer> list = new ArrayList<>();
        String sql = "SELECT * FROM Customer ORDER BY CustomerID";
        try ( ResultSet rs = executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapCustomerView(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // =========================================================================
    // CÁC PHƯƠNG THỨC ĐƯỢC CHUYỂN TỪ CustomerDAO (CE190694)
    // =========================================================================
    /**
     * Đếm tất cả khách hàng, có thể tìm kiếm
     */
    public int countAll(String keyword) {
        String base = "SELECT COUNT(*) FROM Customer";
        // Mở rộng tiêu chí tìm kiếm: CustomerName, Email, Phone, CustomerID
        String where = (keyword != null && !keyword.trim().isEmpty())
                ? " WHERE CustomerName LIKE ? OR Email LIKE ? OR Phone LIKE ? OR CustomerID LIKE ?"
                : "";
        String sql = base + where;

        Object[] params;
        if (!where.isEmpty()) {
            String like = "%" + keyword.trim() + "%";
            params = new Object[]{like, like, like, like};
        } else {
            params = new Object[]{};
        }

        try ( ResultSet rs = executeQuery(sql, params)) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Lấy danh sách khách hàng có phân trang
     */
    public List<Customer> getAllCustomers(int page, int size) {
        List<Customer> list = new ArrayList<>();
        int offset = (page - 1) * size;
        String sql = "SELECT * FROM Customer ORDER BY CustomerID OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        try ( ResultSet rs = executeQuery(sql, new Object[]{offset, size})) {
            while (rs.next()) {
                list.add(mapCustomerView(rs)); // Sử dụng helper
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Tìm kiếm khách hàng có phân trang
     */
    public List<Customer> searchCustomers(String keyword, int page, int size) {
        List<Customer> list = new ArrayList<>();
        int offset = (page - 1) * size;
        // Mở rộng tiêu chí tìm kiếm: CustomerName, Email, Phone, CustomerID
        String sql = "SELECT * FROM Customer WHERE CustomerName LIKE ? OR Email LIKE ? OR Phone LIKE ? OR CustomerID LIKE ? ORDER BY CustomerID OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        String like = "%" + keyword.trim() + "%";

        try ( ResultSet rs = executeQuery(sql, new Object[]{like, like, like, like, offset, size})) {
            while (rs.next()) {
                list.add(mapCustomerView(rs)); // Sử dụng helper
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Tìm kiếm khách hàng (không phân trang)
     */
    public List<Customer> searchCustomers(String keyword) {
        List<Customer> list = new ArrayList<>();
        // Mở rộng tiêu chí tìm kiếm: CustomerName, Email, Phone, CustomerID
        String sql = "SELECT * FROM Customer WHERE CustomerName LIKE ? OR Email LIKE ? OR Phone LIKE ? OR CustomerID LIKE ? ORDER BY CustomerID";
        String like = "%" + keyword.trim() + "%";

        try ( ResultSet rs = executeQuery(sql, new Object[]{like, like, like, like})) {
            while (rs.next()) {
                list.add(mapCustomerView(rs)); // Sử dụng helper
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Cập nhật trạng thái khách hàng **ĐÃ SỬA LỖI (Lần 3 - Phiên bản chuẩn)**:
     * Dịch giá trị Enum (ACTIVE/BANNED) từ JSP sang giá trị chuỗi
     * ("Active"/"Banned") theo ràng buộc của DB. Loại bỏ các 'case' trùng lặp.
     */
    public boolean updateStatus(String customerId, String newStatus) {
        String sql = "UPDATE Customer SET Status = ? WHERE CustomerID = ?";
        String statusToDb; // Giá trị cuối cùng sẽ được ghi vào DB

        if (newStatus == null || newStatus.trim().isEmpty()) {
            System.err.println("Trạng thái mới là null hoặc rỗng");
            return false;
        }

        // Dịch giá trị từ JSP/Enum ("ACTIVE", "BANNED")
        // sang giá trị ràng buộc của DB ("Active", "Banned")
        try {
            switch (newStatus.toUpperCase()) {
                case "ACTIVE": // Xử lý "ACTIVE" (từ JSP)
                    statusToDb = "ACTIVE"; // Ghi "Active" vào DB theo ràng buộc
                    break;
                case "BANNED":   // Hỗ trợ nếu logic cũ (hoặc giá trị DB) được gửi
                    statusToDb = "BANNED"; // Ghi "Banned" vào DB theo ràng buộc
                    break;
                default:
                    throw new IllegalArgumentException("Unknown status: " + newStatus);
            }
        } catch (IllegalArgumentException e) {
            System.err.println("Invalid status" + newStatus);
            e.printStackTrace();
            return false;
        }

        // Chỉ ghi "Active" hoặc "Banned" vào DB
        try {
            int rowsAffected = executeNonQuery(sql, new Object[]{statusToDb, customerId});
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
