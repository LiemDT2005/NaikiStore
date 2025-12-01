/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import db.DBContext;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import models.OrderDetailVM;
import models.ProductVariant;

/**
 *
 * @author Dang Thanh Liem - CE190697
 */
public class ProductVariantDAO extends DBContext {
    
    /**
     *
     * @param importID
     * @param productVariantID
     * @return
     * @throws SQLException
     */
    public ProductVariant getProductVariantByImportID(int importID, int productVariantID) throws SQLException {
        ProductVariant productVariant = new ProductVariant();

        Object[] params = {importID, productVariantID};

        String query = "SELECT ImportProduct.ImportID, ProductVariant.ProductVariantID, ProductVariant.ProductID, ProductVariant.Size, ProductVariant.Color, ImportProductDetail.Quantity, ProductVariant.ImageURL, ProductVariant.IsActive FROM ImportProduct\n"
                + "JOIN ImportProductDetail ON ImportProduct.ImportID = ImportProductDetail.ImportID\n"
                + "JOIN ProductVariant ON ImportProductDetail.ProductVariantID = ProductVariant.ProductVariantID\n"
                + "WHERE ImportProduct.ImportID = ? AND ProductVariant.ProductVariantID = ?";

        ResultSet rs = this.executeQuery(query, params);

        if (rs.next()) {
            productVariant.setProductVariantID(rs.getInt("ProductVariantID"));
            productVariant.setProductID(rs.getInt("ProductID"));
            productVariant.setSize(rs.getString("Size"));
            productVariant.setColor(rs.getString("Color"));
            productVariant.setQuantity(rs.getInt("Quantity"));
            productVariant.setImageURL(rs.getString("ImageURL"));
            productVariant.setIsActive(rs.getBoolean("IsActive"));
        }

        return productVariant;
    }

    /**
     *
     * @param productVariantID
     * @param quantity
     * @return
     * @throws SQLException
     */
    public boolean updateQuantityByPVID(int productVariantID, int quantity) throws SQLException {
        Object[] params = {quantity, productVariantID};

        String query = "UPDATE ProductVariant "
                + "SET Quantity = Quantity + ? "
                + "WHERE ProductVariantID = ?";

        return this.executeNonQuery(query, params) > 0;
    }

    /**
     *
     * @param size
     * @param color
     * @return
     * @throws SQLException
     */
    public List<ProductVariant> searchProductVariants(String size, String color) throws SQLException {
        List<ProductVariant> list = new ArrayList<>();
        Object[] params = {"%" + size + "%", "%" + color + "%"};

        String query = "SELECT * FROM ProductVariant "
                + "WHERE Size LIKE ? AND Color LIKE ?";

        ResultSet rs = this.executeQuery(query, params);

        while (rs.next()) {
            ProductVariant productVariant = new ProductVariant(
                    rs.getInt("ProductVariantID"),
                    rs.getString("Size"),
                    rs.getString("Color"));
            productVariant.setProductID(rs.getInt("ProductID"));
            productVariant.setQuantity(rs.getInt("Quantity"));
            productVariant.setImageURL(rs.getString("ImageURL"));
            productVariant.setIsActive(rs.getBoolean("IsActive"));
            list.add(productVariant);

        }

        return list;
    }

    /**
     *
     * @param productID
     * @param size
     * @param color
     * @param status
     * @return
     * @throws SQLException
     */
    public boolean setStatusProductVariant(int productID, String size, String color, boolean status) throws SQLException {
        Object[] params = {status, productID, size, color};

        String query = "UPDATE ProductVariant "
                + "SET IsActive = ? "
                + "WHERE ProductID = ? AND Size = ? AND Color = ?";

        return this.executeNonQuery(query, params) > 0;
    }

    /**
     *
     * @return @throws SQLException
     */
    public List<ProductVariant> getAllPV() throws SQLException {
        List<ProductVariant> list = new ArrayList<>();

        String query = "SELECT * FROM ProductVariant";

        ResultSet rs = this.executeQuery(query);

        while (rs.next()) {
            ProductVariant productVariant = new ProductVariant(
                    rs.getInt("ProductVariantID"),
                    rs.getString("Size"),
                    rs.getString("Color"));
            productVariant.setProductID(rs.getInt("ProductID"));
            productVariant.setQuantity(rs.getInt("Quantity"));
            productVariant.setImageURL(rs.getString("ImageURL"));
            productVariant.setIsActive(rs.getBoolean("IsActive"));
            list.add(productVariant);
        }

        return list;
    }

    /**
     *
     * @param productID
     * @param size
     * @param color
     * @param imageURL
     * @param isActive
     * @return
     * @throws SQLException
     */
    public boolean updateBasicPVByProductID(
            int productID,
            String size,
            String color,
            String imageURL,
            boolean isActive) throws SQLException {

        Object[] params = {
            size,
            color,
            imageURL,
            isActive,
            productID
        };

        String query = "UPDATE ProductVariant "
                + "SET Size = ?, Color = ?, ImageURL = ?, IsActive = ? "
                + "WHERE ProductID = ?";

        return this.executeNonQuery(query, params) > 0;
    }

    public boolean addPVByProductID(
            int productID,
            String size,
            String color,
            int quantity,
            String imageURL) throws SQLException {
        boolean isActive = true;

        Object[] params = {
            productID,
            size,
            color,
            quantity,
            imageURL,
            isActive
        };

        String query = "INSERT INTO ProductVariant "
                + "(ProductID, Size, Color, Quantity, ImageURL, IsActive) "
                + "VALUES "
                + "(?, ?, ?, ?, ?, ?)";

        return this.executeNonQuery(query, params) > 0;
    }

    public int getPVId(int productId, String size, String color) throws SQLException {
        try {
            String query = "Select ProductVariantID\n"
                    + "from ProductVariant\n"
                    + "where ProductID = ? and Size = ? and color = ?";
            Object[] params = {productId, size, color};
            ResultSet rs = this.executeQuery(query, params);
            if (rs.next()) {
                return rs.getInt(1);
            } else {
                System.out.println("ProductVariant: null");
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return 0;
    }

    /**
     * Get the product's representative image in the ProductVariant table
     *
     * @param orderId Order ID
     * @return
     */
    public String getFirstProductImageByOrderId(int orderId) {
        String sql = "SELECT p.ImageURL \n"
                + "                 FROM ProductVariant p \n"
                + "               JOIN OrderDetail od ON p.ProductVariantID = od.ProductVariantID \n"
                + "                JOIN [Order] o ON od.OrderID = o.OrderID \n"
                + "              WHERE o.OrderID = ?";
        try ( PreparedStatement ps = this.getConnection().prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("ImageURL");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
     * Get stock by product Id
     *
     * @param productId
     * @param size
     * @param color
     * @return
     */
    public Integer getInventoryByAttr(int productId, String size, String color) {
        try {
            String sql = "SELECT Quantity "
                    + "FROM ProductVariant "
                    + "WHERE ProductID = ? AND Size = ? AND Color = ? AND IsActive = 1";
            Object[] params = {productId, size, color};
            ResultSet rs = this.executeQuery(sql, params);
            if (rs.next()) {
                return rs.getInt("Quantity");
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductVariantDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    /**
     * Get stock by product variant
     *
     * @param productVariantId
     * @return
     * @throws SQLException
     */
    public Integer getStockByVariantId(int variantId) {
        try {
            String sql = "SELECT Quantity FROM ProductVariant WHERE ProductVariantID=? AND IsActive=1";
            Object[] params = {variantId};
            ResultSet rs = this.executeQuery(sql, params);
            if (rs.next()) {
                return rs.getInt("Quantity");
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductVariantDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    public OrderDetailVM getOrderDetailVMByVariantId(int variantId) {
        try {
            String sql = "SELECT p.ProductID, p.ProductName, pv.ProductVariantID, pv.Size, pv.Color, pv.ImageURL, p.Price "
                    + "FROM ProductVariant pv JOIN Product p ON pv.ProductID = p.ProductID "
                    + "WHERE pv.ProductVariantID = ? AND pv.IsActive=1 AND p.IsActive=1";
            Object[] params = {variantId};
            ResultSet rs = this.executeQuery(sql, params);
            if (rs.next()) {
                OrderDetailVM vm = new OrderDetailVM();
                vm.setProductId(rs.getInt("ProductID"));
                vm.setProductVariantId(rs.getInt("ProductVariantID"));
                vm.setProductName(rs.getString("ProductName"));
                vm.setSize(rs.getString("Size"));
                vm.setColor(rs.getString("Color"));
                vm.setImageURL(rs.getString("ImageURL"));
                vm.setPrice(rs.getBigDecimal("Price"));
                return vm;
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductVariantDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    public OrderDetailVM getOrderDetailVMByVariantIdForFeedback(int variantId) {
        try {
            String sql = "SELECT p.ProductID, p.ProductName, pv.ProductVariantID, pv.Size, pv.Color, pv.ImageURL, p.Price "
                    + "FROM ProductVariant pv JOIN Product p ON pv.ProductID = p.ProductID "
                    + "WHERE pv.ProductVariantID = ?";
            Object[] params = {variantId};
            ResultSet rs = this.executeQuery(sql, params);
            if (rs.next()) {
                OrderDetailVM vm = new OrderDetailVM();
                vm.setProductId(rs.getInt("ProductID"));
                vm.setProductVariantId(rs.getInt("ProductVariantID"));
                vm.setProductName(rs.getString("ProductName"));
                vm.setSize(rs.getString("Size"));
                vm.setColor(rs.getString("Color"));
                vm.setImageURL(rs.getString("ImageURL"));
                vm.setPrice(rs.getBigDecimal("Price"));
                return vm;
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductVariantDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    /**
     * Trừ tồn kho (transactional). Điều kiện Quantity >= qty để tránh âm.
     */
    public boolean decreaseStock(int variantId, int qty) {
        try {
            String sql = "UPDATE ProductVariant SET Quantity = Quantity - ? WHERE ProductVariantID=? AND Quantity >= ?";
            Object[] params = {qty, variantId, qty};
            int rows = this.executeNonQuery(sql, params);
            return rows > 0;
        } catch (SQLException ex) {
            Logger.getLogger(ProductVariantDAO.class.getName()).log(Level.SEVERE, null, ex);
            return false;
        }
    }

    /**
     * Increases the stock quantity of a ProductVariant by its ID.
     *
     * @param productVariantId the ID of the product variant to update
     * @param qty the amount to increase the stock by
     */
    public void increaseStock(int productVariantId, int qty) {
        String sql = "UPDATE ProductVariant SET Quantity = Quantity + ? WHERE ProductVariantID = ?";
        Object[] params = {qty, productVariantId};

        try {
            this.executeNonQuery(sql, params);
        } catch (SQLException e) {
            System.err.println("Error increasing stock for ProductVariantID = " + productVariantId);
            e.printStackTrace();
        }
    }
}
