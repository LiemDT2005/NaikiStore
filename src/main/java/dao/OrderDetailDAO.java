/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import db.DBContext;
import java.math.BigDecimal;
import models.OrderWithDetails;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import models.Order;
import models.OrderDetail;
import models.OrderDetailVM;

public class OrderDetailDAO extends DBContext {

    /**
     * Lấy danh sách tên sản phẩm trong đơn
     *
     * @param orderId
     * @return
     */
    public List<String> getProductNamesByOrderId(int orderId) {
        List<String> names = new ArrayList<>();
        String sql
                = "SELECT p.ProductName "
                + "FROM OrderDetail od "
                + "JOIN ProductVariant pv ON od.ProductVariantID = pv.ProductVariantID "
                + "JOIN Product p ON pv.ProductID = p.ProductID "
                + "WHERE od.OrderID = ?";

        try {
            Object[] params = {orderId};
            ResultSet rs = this.executeQuery(sql, params);
            while (rs.next()) {
                names.add(rs.getString(1)); // hoặc "ProductName"
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return names;
    }

    public List<OrderDetailVM> getOrderDetailsByOrderId(int orderId) {
        String sql
                = "SELECT\n"
                + "    p.ProductID,\n"
                + "    p.ProductName,\n"
                + "    pv.ProductVariantID,\n"
                + "    pv.Size,\n"
                + "    pv.Color,\n"
                + "    pv.ImageURL AS ImageURL,      \n"
                + "    od.Price,\n"
                + "    od.Quantity\n"
                + "FROM [OrderDetail] od\n"
                + "JOIN [ProductVariant] pv \n"
                + "    ON od.ProductVariantID = pv.ProductVariantID\n"
                + "JOIN [Product] p \n"
                + "    ON pv.ProductID = p.ProductID\n"
                + "WHERE od.OrderID = ?\n"
                + "ORDER BY od.OrderDetailID ASC";

        List<OrderDetailVM> list = new ArrayList<>();

        try {
            Object[] params = {orderId};
            ResultSet rs = this.executeQuery(sql, params);
            while (rs.next()) {
                OrderDetailVM d = new OrderDetailVM();
                d.setProductId(rs.getInt("ProductID"));
                d.setProductName(rs.getString("ProductName"));
                d.setProductVariantId(rs.getInt("ProductVariantID"));
                d.setSize(rs.getString("Size"));
                d.setColor(rs.getString("Color"));
                d.setImageURL(rs.getString("ImageURL"));
                d.setPrice(rs.getBigDecimal("Price"));
                d.setQuantity(rs.getInt("Quantity"));
                list.add(d);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return list;
    }

    public void insertDetail(int orderId, int variantId, BigDecimal price, int qty) {
        try {
            String sql = "INSERT INTO OrderDetail(OrderID, ProductVariantID, Price, Quantity) VALUES (?, ?, ?, ?)";
            Object[] params = {orderId, variantId, price, qty};
            this.executeNonQuery(sql, params);
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }

    public List<OrderDetail> getVariantAndQtyForUpdate(int orderId) {
        String sql = "SELECT ProductVariantID, Quantity "
                + "FROM OrderDetail WHERE OrderID = ?";
        List<OrderDetail> list = new ArrayList<>();
        try {
            Object[] params = {orderId};
            ResultSet rs = this.executeQuery(sql, params);
            while (rs.next()) {
                OrderDetail od = new OrderDetail();
                od.setProductVariantID(rs.getInt("ProductVariantID"));
                od.setQuantity(rs.getInt("Quantity"));
                list.add(od);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return list;
    }
}
