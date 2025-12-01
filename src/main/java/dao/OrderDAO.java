/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
 /*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import db.DBContext;
import java.math.BigDecimal;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import models.Order;
import models.Staff;

/**
 * Data Access Object cho bảng Orders. Author: Dang Thanh Liem - CE190697
 */
public class OrderDAO extends DBContext {

    /**
     * Đếm tổng số đơn hàng theo CustomerID
     */
    public int countOrdersByCustomerId(String customerId) {
        String sql = "SELECT COUNT(*) FROM [Order] WHERE CustomerID = ?";
        try ( PreparedStatement ps = getConnection().prepareStatement(sql)) {
            ps.setString(1, customerId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int getTotalCustomers() {
        int total = 0;
        String query = "SELECT COUNT(CustomerID) AS TotalCustomers\n"
                + "FROM Customer WHERE Status = 'ACTIVE'";
        try {
            ResultSet rs = this.executeQuery(query);
            if (rs.next()) {
                total = rs.getInt("TotalCustomers");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    public int countAllOrder() {
        String sql = "SELECT COUNT(*) FROM [Order]";
        try {
            ResultSet rs = this.executeQuery(sql);
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * Lấy danh sách đơn hàng của khách hàng theo trang
     */
    public List<Order> getOrdersByCustomerIdWithPaging(String customerId, int offset, int pageSize) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT OrderID, StaffID, CustomerID, VoucherID, Status, PaymentMethod,\n"
                + "                   TotalPrice, Address, Phone, CreatedAt\n"
                + "            FROM [Order]\n"
                + "            WHERE CustomerID = ?\n"
                + "            ORDER BY CreatedAt DESC\n"
                + "            OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        try ( PreparedStatement ps = getConnection().prepareStatement(sql)) {
            ps.setString(1, customerId);
            ps.setInt(2, offset);
            ps.setInt(3, pageSize);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setOrderID(rs.getInt("OrderID"));
                o.setStaffID(rs.getString("StaffID"));
                o.setCustomerID(rs.getString("CustomerID"));

                Object voucherValue = rs.getObject("VoucherID");
                if (voucherValue != null) {
                    o.setVoucherID((Integer) voucherValue);
                }

                o.setStatus(rs.getString("Status"));
                o.setPaymentMethod(rs.getString("PaymentMethod"));
                o.setTotalPrice(rs.getBigDecimal("TotalPrice"));
                o.setAddress(rs.getString("Address"));
                o.setPhone(rs.getString("Phone"));
                o.setCreatedAt(rs.getTimestamp("CreatedAt"));

                list.add(o);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    /**
     * Lấy chi tiết đơn hàng theo ID, customer Id
     */
    public Order getOrderById(int orderId, String customerID) {
        try {
            String sql = "SELECT * FROM [Order] WHERE OrderID=? AND CustomerID=?";
            Object[] params = {orderId, customerID};
            ResultSet rs = this.executeQuery(sql, params);
            if (rs.next()) {
                Order o = new Order();
                o.setOrderID(rs.getInt("OrderID"));
                o.setCustomerID(rs.getString("CustomerID"));
                o.setVoucherID((Integer) rs.getObject("VoucherID"));
                o.setStatus(rs.getString("Status"));
                o.setPaymentMethod(rs.getString("PaymentMethod"));
                o.setTotalPrice(rs.getBigDecimal("TotalPrice"));
                o.setAddress(rs.getString("Address"));
                o.setPhone(rs.getString("Phone"));
                o.setCreatedAt(rs.getTimestamp("CreatedAt"));
                return o;
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return null;
    }

    public Order adminGetOrderById(int orderId) {
        try {
            String sql = "SELECT * FROM [Order] WHERE OrderID=?";
            Object[] params = {orderId};
            ResultSet rs = this.executeQuery(sql, params);
            if (rs.next()) {
                Order o = new Order();
                o.setOrderID(rs.getInt("OrderID"));
                o.setCustomerID(rs.getString("CustomerID"));
                o.setVoucherID((Integer) rs.getObject("VoucherID"));
                o.setStatus(rs.getString("Status"));
                o.setPaymentMethod(rs.getString("PaymentMethod"));
                o.setTotalPrice(rs.getBigDecimal("TotalPrice"));
                o.setAddress(rs.getString("Address"));
                o.setPhone(rs.getString("Phone"));
                o.setCreatedAt(rs.getTimestamp("CreatedAt"));
                return o;
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return null;
    }

    /**
     * Insert Order, trả về OrderID (IDENTITY). StaffID để NULL khi tạo.
     */
    public int insertOrder(Order o) {
        int orderId = -1;
        String sql
                = "INSERT INTO [Order] (StaffID, CustomerID, VoucherID, Status, PaymentMethod, TotalPrice, Address, Phone) "
                + "OUTPUT INSERTED.OrderID "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        Object[] params = {
            o.getStaffID(), // có thể null
            o.getCustomerID(),
            o.getVoucherID(), // có thể null
            o.getStatus(),
            o.getPaymentMethod(),
            o.getTotalPrice(),
            o.getAddress(),
            o.getPhone()
        };

        try {
            ResultSet rs = this.executeQuery(sql, params);
            if (rs.next()) {
                orderId = rs.getInt(1);
            }
        } catch (SQLException ex) {
            Logger.getLogger(OrderDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return orderId;
    }

    public List<Double> getMonthlyRevenueByYear(int year) {
        List<Double> list = new ArrayList<>();
        String query = "WITH Months AS (\n"
                + "    SELECT 1 AS Month\n"
                + "    UNION ALL SELECT 2\n"
                + "    UNION ALL SELECT 3\n"
                + "    UNION ALL SELECT 4\n"
                + "    UNION ALL SELECT 5\n"
                + "    UNION ALL SELECT 6\n"
                + "    UNION ALL SELECT 7\n"
                + "    UNION ALL SELECT 8\n"
                + "    UNION ALL SELECT 9\n"
                + "    UNION ALL SELECT 10\n"
                + "    UNION ALL SELECT 11\n"
                + "    UNION ALL SELECT 12\n"
                + ")\n"
                + "SELECT \n"
                + "    m.Month,\n"
                + "    ISNULL(SUM(o.TotalPrice), 0) AS Revenue\n"
                + "FROM Months m\n"
                + "LEFT JOIN [Order] o ON MONTH(o.CreatedAt) = m.Month \n"
                + "    AND YEAR(o.CreatedAt) = ? \n"
                + "    AND o.Status = 'COMPLETED'\n"
                + "GROUP BY m.Month\n"
                + "ORDER BY m.Month;";
        try {
            Object[] params = {year};
            ResultSet rs = this.executeQuery(query, params);
            while (rs.next()) {
                // cột 1 = month, cột 2 = revenue
                list.add(rs.getDouble(2));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Integer> getMonthlyOrderCountByYear(int year) {
        List<Integer> list = new ArrayList<>();
        String query = "WITH Months AS (\n"
                + "    SELECT 1 AS Month\n"
                + "    UNION ALL SELECT 2\n"
                + "    UNION ALL SELECT 3\n"
                + "    UNION ALL SELECT 4\n"
                + "    UNION ALL SELECT 5\n"
                + "    UNION ALL SELECT 6\n"
                + "    UNION ALL SELECT 7\n"
                + "    UNION ALL SELECT 8\n"
                + "    UNION ALL SELECT 9\n"
                + "    UNION ALL SELECT 10\n"
                + "    UNION ALL SELECT 11\n"
                + "    UNION ALL SELECT 12\n"
                + ")\n"
                + "SELECT \n"
                + "    m.Month,\n"
                + "    COUNT(o.OrderID) AS OrderCount\n"
                + "FROM \n"
                + "    Months m\n"
                + "LEFT JOIN \n"
                + "    [Order] o ON MONTH(o.CreatedAt) = m.Month AND YEAR(o.CreatedAt) = ? AND o.Status = 'COMPLETED'\n"
                + "GROUP BY \n"
                + "    m.Month\n"
                + "ORDER BY \n"
                + "    m.Month;";

        try {
            Object[] params = {year};
            ResultSet rs = this.executeQuery(query, params);
            while (rs.next()) {
                list.add(rs.getInt(2));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Map<String, Object>> getTop10StaffByRevenue(int monthSelect, int yearSelect) {
        List<Map<String, Object>> list = new ArrayList<>();
        String query = "SELECT TOP 10 \n"
                + "    s.StaffID, \n"
                + "    s.StaffName, \n"
                + "    ISNULL(SUM(o.TotalPrice), 0) AS Revenue\n"
                + "FROM \n"
                + "    [Order] o\n"
                + "JOIN \n"
                + "    Staff s ON o.StaffID = s.StaffID\n"
                + "WHERE \n"
                + "    o.Status = 'COMPLETED' and MONTH(o.CreatedAt) = ? and YEAR(o.CreatedAt) = ?\n"
                + "GROUP BY \n"
                + "    s.StaffID, s.StaffName\n"
                + "ORDER BY \n"
                + "    Revenue DESC;";

        try {
            Object[] params = {monthSelect, yearSelect};
            ResultSet rs = this.executeQuery(query, params);
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("Staff", new Staff(rs.getString(1), rs.getString(2)));
                map.put("RevenuePerStaff", rs.getDouble("Revenue"));
                list.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public BigDecimal getTotalProfit(int monthSelect, int yearSelect) {
        BigDecimal totalProfit = BigDecimal.ZERO;
        String query = "SELECT ISNULL(SUM(TotalPrice), 0) AS TotalPrice\n"
                + "FROM [Order]\n"
                + "WHERE MONTH(CreatedAt) = ? \n"
                + "AND YEAR(CreatedAt) = ? AND Status = 'COMPLETED';";
        try {
            Object[] params = {monthSelect, yearSelect};
            ResultSet rs = this.executeQuery(query, params);
            if (rs.next()) {
                totalProfit = rs.getBigDecimal("TotalPrice");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return totalProfit;
    }

    public int getTotalFeedbackInMonth(int monthSelect, int yearSelect) {
        int total = 0;
        String query = "SELECT COUNT(FeedbackID) AS TotalFeedback\n"
                + "FROM Feedback\n"
                + "WHERE MONTH(CreatedAt) = ? AND YEAR(CreatedAt) = ?;";
        try {
            Object[] params = {monthSelect, yearSelect};
            ResultSet rs = this.executeQuery(query, params);
            if (rs.next()) {
                total = rs.getInt("TotalFeedback");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    public int getTotalOrdersInMonth(int monthSelect, int yearSelect) {
        int total = 0;
        String query = "SELECT COUNT(OrderID) AS TotalOrders\n"
                + "FROM [Order]\n"
                + "WHERE MONTH(CreatedAt) = ? AND YEAR(CreatedAt) = ? AND Status = 'COMPLETED';";
        try {
            Object[] params = {monthSelect, yearSelect};
            ResultSet rs = this.executeQuery(query, params);
            if (rs.next()) {
                total = rs.getInt("TotalOrders");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    public boolean updateStatus(int orderId, String status) {
        String sql = "UPDATE [Order] SET Status = ? WHERE OrderID = ?";
        Object[] params = {status, orderId};

        try {
            int rows = this.executeNonQuery(sql, params);
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Lấy tất cả đơn hàng (dành cho admin) có phân trang
     */
    public List<Order> getAllOrdersWithPaging(int offset, int pageSize) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT OrderID, StaffID, CustomerID, VoucherID, Status, PaymentMethod, "
                + "TotalPrice, Address, Phone, CreatedAt "
                + "FROM [Order] "
                + "ORDER BY CreatedAt DESC "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        try {
            Object[] params = {offset, pageSize};
            ResultSet rs = this.executeQuery(sql, params);
            while (rs.next()) {
                Order o = new Order();
                o.setOrderID(rs.getInt("OrderID"));
                o.setStaffID(rs.getString("StaffID"));
                o.setCustomerID(rs.getString("CustomerID"));

                Object voucherValue = rs.getObject("VoucherID");
                if (voucherValue != null) {
                    o.setVoucherID((Integer) voucherValue);
                }

                o.setStatus(rs.getString("Status"));
                o.setPaymentMethod(rs.getString("PaymentMethod"));
                o.setTotalPrice(rs.getBigDecimal("TotalPrice"));
                o.setAddress(rs.getString("Address"));
                o.setPhone(rs.getString("Phone"));
                o.setCreatedAt(rs.getTimestamp("CreatedAt"));
                list.add(o);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateOrderStatus(int orderId, String status, String staffId) {
        String sql = "UPDATE [Order] SET Status = ?, StaffID = ? WHERE OrderID = ?";
        Object[] params = {status, staffId, orderId};
        try {
            int rows = this.executeNonQuery(sql, params);
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Đếm số đơn theo bộ lọc (orderId, customerId, orderDate) - orderDate so
     * sánh theo ngày (CAST(CreatedAt AS DATE) = ?)
     */
    public int countOrdersFiltered(Integer orderId, String customerId, java.sql.Date orderDate) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM [Order] WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (orderId != null) {
            sql.append(" AND OrderID = ?");
            params.add(orderId);
        }
        if (customerId != null && !customerId.isBlank()) {
            sql.append(" AND CustomerID = ?");
            params.add(customerId.trim());
        }
        if (orderDate != null) {
            sql.append(" AND CAST(CreatedAt AS DATE) = ?");
            params.add(orderDate);
        }

        ResultSet rs = null;
        try {
            rs = this.executeQuery(sql.toString(), params.toArray());
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace(); // có thể log bằng Logger nếu muốn
        } finally {
            if (rs != null) {
                try {
                    // đóng ResultSet và PreparedStatement liên quan để tránh rò rỉ
                    var st = rs.getStatement();
                    rs.close();
                    if (st != null) {
                        st.close();
                    }
                } catch (SQLException ignore) {
                }
            }
        }
        return 0;
    }

    public List<Order> searchOrders(Integer orderId, String customerId, java.sql.Date orderDate,
            int offset, int pageSize) {

        if (offset < 0) {
            offset = 0;
        }
        if (pageSize <= 0) {
            pageSize = 12; // fallback
        }
        StringBuilder sql = new StringBuilder(
                "SELECT OrderID, StaffID, CustomerID, VoucherID, Status, PaymentMethod, "
                + "       TotalPrice, Address, Phone, CreatedAt "
                + "FROM [Order] WHERE 1=1"
        );
        List<Object> params = new ArrayList<>();

        if (orderId != null) {
            sql.append(" AND OrderID = ?");
            params.add(orderId);
        }
        if (customerId != null && !customerId.isBlank()) {
            sql.append(" AND CustomerID = ?");
            params.add(customerId.trim());
        }
        if (orderDate != null) {
            sql.append(" AND CAST(CreatedAt AS DATE) = ?");
            params.add(orderDate);
        }

        // Thêm ORDER BY + paging (OFFSET/FETCH)
        sql.append(" ORDER BY CreatedAt DESC, OrderID DESC ");
        sql.append(" OFFSET ? ROWS FETCH NEXT ? ROWS ONLY ");
        params.add(offset);
        params.add(pageSize);

        ResultSet rs = null;
        List<Order> list = new ArrayList<>();
        try {
            rs = this.executeQuery(sql.toString(), params.toArray());
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            if (rs != null) {
                try {
                    var st = rs.getStatement();
                    rs.close();
                    if (st != null) {
                        st.close();
                    }
                } catch (SQLException ignore) {
                }
            }
        }
        return list;
    }

    /**
     * Dựng object Order từ ResultSet
     */
    private Order mapRow(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setOrderID(rs.getInt("OrderID"));
        o.setStaffID(rs.getString("StaffID"));
        o.setCustomerID(rs.getString("CustomerID"));

        Object voucherVal = rs.getObject("VoucherID");
        if (voucherVal != null) {
            o.setVoucherID((Integer) voucherVal);
        } else {
            o.setVoucherID(null);
        }

        o.setStatus(rs.getString("Status"));
        o.setPaymentMethod(rs.getString("PaymentMethod"));
        o.setTotalPrice(rs.getBigDecimal("TotalPrice"));
        o.setAddress(rs.getString("Address"));
        o.setPhone(rs.getString("Phone"));
        o.setCreatedAt(rs.getTimestamp("CreatedAt"));
        return o;
    }
}
