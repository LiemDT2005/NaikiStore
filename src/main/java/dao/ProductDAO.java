
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import db.DBContext;
import jakarta.servlet.http.HttpSession;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import models.Product;
import models.ProductVariant;
import utils.PaginationUtil;

/**
 *
 * @author Admin
 */
public class ProductDAO extends DBContext {
    
    public boolean addImageByProductID(int productID, String imageURL) throws SQLException {
        Object[] params = { productID, imageURL };
        
        String query = "INSERT INTO Image (ProductID, ImageURL)"
                + "VALUES (?, ?)";
    
        return this.executeNonQuery(query, params) > 0;
    }

    /**
     *
     * @param productID
     * @param status
     * @return
     * @throws SQLException
     */
    public boolean setStatusProduct(int productID, boolean status) throws SQLException {
        Object[] params = {status, productID};

        String query = "UPDATE Product "
                + "SET IsActive = ? "
                + "WHERE ProductID = ?";

        return this.executeNonQuery(query, params) > 0;
    }

    /**
     *
     * @param productID
     * @param productName
     * @param productDescription
     * @param price
     * @param categoryID
     * @param isActive
     * @param discountPercent
     * @return
     * @throws SQLException
     */
    public boolean updateProduct(int productID, String productName, String productDescription, float price, int categoryID, boolean isActive, double discountPercent) throws SQLException {
        LocalDateTime updatedAt = LocalDateTime.now();
        Object[] params = {
            productName,
            productDescription,
            price,
            categoryID,
            updatedAt,
            isActive,
            discountPercent,
            productID
        };

        String query = "UPDATE Product "
                + "SET ProductName = ?, Description = ?, Price = ?, CategoryID = ?, UpdatedAt = ?, IsActive = ?, DiscountPercent = ? "
                + "WHERE ProductID = ?";

        return this.executeNonQuery(query, params) > 0;
    }

    // Add Product
    public boolean addProduct(
            String productName,
            String productDescription,
            float price,
            int categoryID,
            LocalDateTime createdAt,
            LocalDateTime updatedAt,
            boolean isActive) throws SQLException {
        double discountPercent = 0;

        Object[] params = {
            categoryID,
            productName,
            productDescription,
            price,
            createdAt,
            updatedAt,
            isActive,
            discountPercent
        };

        String query = "INSERT INTO Product (CategoryID, ProductName, Description, Price, CreatedAt, UpdatedAt, IsActive, DiscountPercent) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        return this.executeNonQuery(query, params) > 0;
    }

    public int getLastestID() throws SQLException {
        int productID = -1;

        String query = "SELECT TOP 1 ProductID FROM Product ORDER BY ProductID DESC";

        ResultSet rs = this.executeQuery(query);

        if (rs.next()) {
            productID = rs.getInt("ProductID");
        }

        return productID;
    }

    public List<String> getAllSizeByProductId(int productId) {
        String query = "SELECT Size FROM ProductVariant pv\n"
                + "WHERE ProductID = ? AND isActive = 1\n"
                + "GROUP BY Size";
        List<String> listSize = new ArrayList<>();
        try {
            Object[] params = {productId};
            ResultSet rs = this.executeQuery(query, params);
            String size;
            while (rs.next()) {
                size = rs.getString(1);
                if (!(size == null || size.isEmpty())) {
                    listSize.add(size);
                }
            }
        } catch (SQLException e) {
            System.out.println(e.getCause());
        }
        return listSize;
    }

    public List<String> getAllColorByProductId(int productId) {
        String query = "SELECT Color FROM ProductVariant\n"
                + "WHERE ProductID = ? AND isActive = 1\n"
                + "GROUP BY Color";
        List<String> listColor = new ArrayList<>();
        try {
            Object[] params = {productId};
            ResultSet rs = this.executeQuery(query, params);
            String color;
            while (rs.next()) {
                color = rs.getString(1);
                if (!(color == null || color.isEmpty())) {
                    listColor.add(color);
                }
            }
        } catch (SQLException e) {
            System.out.println(e.getCause());
        }
        return listColor;
    }

    private static final Logger LOGGER = Logger.getLogger(ProductDAO.class.getName());

    // Lấy tất cả sản phẩm (active)
    public List<Product> getAllProduct() {
        List<Product> list = new ArrayList<>();
        try {
            String query = "SELECT p.ProductID, p.CategoryID, p.ProductName, p.Description, p.Price, "
                    + "p.CreatedAt, p.UpdatedAt, p.IsActive, p.DiscountPercent, i.ImageURL "
                    + "FROM Product p "
                    + "LEFT JOIN ( "
                    + "    SELECT ProductID, MIN(ImageURL) AS ImageURL "
                    + "    FROM Image "
                    + "    GROUP BY ProductID "
                    + ") i ON p.ProductID = i.ProductID "
                    + "WHERE p.IsActive = 1 "
                    + "ORDER BY p.CreatedAt DESC";

            ResultSet rs = this.executeQuery(query, null);
            while (rs.next()) {
                list.add(mapRowToProductWithImage(rs));
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in getAllProduct()", ex);
        }
        return list;
    }
    
    /**
     *
     * @param productID
     * @return
     * @throws SQLException
     */
    public List<ProductVariant> getBasicPVByProductID(int productID) throws SQLException {
        List<ProductVariant> productVariantList = new ArrayList<>();

        Object[] params = {
            productID
        };

        String query = "SELECT ProductVariant.ProductVariantID, ProductVariant.Size, ProductVariant.Color, ProductVariant.IsActive "
                + "FROM ProductVariant "
                + "WHERE ProductID = ?";

        ResultSet rs = this.executeQuery(query, params);

        while (rs.next()) {
            ProductVariant productVariant = new ProductVariant(
                    rs.getInt("ProductVariantID"),
                    rs.getString("Size"),
                    rs.getString("Color")
            );

            productVariant.setIsActive(rs.getBoolean("IsActive"));

            productVariantList.add(productVariant);
        }

        return productVariantList;
    }

    // Lấy tất cả sản phẩm bao gồm inactive
    public List<Product> getAllExistingProduct() {
        List<Product> list = new ArrayList<>();
        try {
            String query = "SELECT p.* "
                    + "FROM Product p "
                    + "ORDER BY p.CreatedAt DESC";

            ResultSet rs = this.executeQuery(query, null);

            while (rs.next()) {
                Product p = new Product();
                p.setProductId(rs.getInt("ProductID"));
                p.setCategoryId(rs.getInt("CategoryID"));
                p.setProductName(rs.getString("ProductName"));
                p.setDescription(rs.getString("Description"));
                p.setPrice(rs.getBigDecimal("Price"));
                p.setCreatedAt(rs.getTimestamp("CreatedAt").toLocalDateTime());
                p.setUpdatedAt(rs.getTimestamp("UpdatedAt").toLocalDateTime());
                p.setDiscountPercent(rs.getDouble("DiscountPercent"));
                p.setIsActive(rs.getBoolean("IsActive"));
                p.setProductVariant(getBasicPVByProductID(p.getProductId()));
                list.add(p);
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in getAllExistingProduct()", ex);
        }
        return list;
    }

    // Lấy tất cả sản phẩm bao gồm inactive
    public List<Product> getAllExistingProductDetails() {
        List<Product> list = new ArrayList<>();
        try {
            String query = "SELECT p.ProductID, p.CategoryID, p.ProductName, p.Description, p.Price, "
                    + "p.CreatedAt, p.UpdatedAt, p.IsActive, i.ImageURL "
                    + "FROM Product p "
                    + "LEFT JOIN ( "
                    + "    SELECT ProductID, MIN(ImageURL) AS ImageURL "
                    + "    FROM Image "
                    + "    GROUP BY ProductID "
                    + ") i ON p.ProductID = i.ProductID "
                    + "ORDER BY p.CreatedAt DESC";

            ResultSet rs = this.executeQuery(query, null);

            while (rs.next()) {
                list.add(mapRowToProductWithImage(rs));
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in getAllExistingProduct()", ex);
        }
        return list;
    }

    public List<Product> getProductsByNameKeywordManager(String keyword) {
        List<Product> list = new ArrayList<>();
        try {
            String query = "SELECT p.* "
                    + "FROM Product p "
                    + "WHERE LOWER(p.ProductName) LIKE ? "
                    + "ORDER BY p.CreatedAt DESC";

            ResultSet rs = this.executeQuery(query, new Object[]{"%" + keyword.toLowerCase() + "%"});
            while (rs.next()) {
                Product p = new Product();
                p.setProductId(rs.getInt("ProductID"));
                p.setCategoryId(rs.getInt("CategoryID"));
                p.setProductName(rs.getString("ProductName"));
                p.setDescription(rs.getString("Description"));
                p.setPrice(rs.getBigDecimal("Price"));
                p.setCreatedAt(rs.getTimestamp("CreatedAt").toLocalDateTime());
                p.setUpdatedAt(rs.getTimestamp("UpdatedAt").toLocalDateTime());
                p.setDiscountPercent(rs.getDouble("DiscountPercent"));
                p.setIsActive(rs.getBoolean("IsActive"));
                p.setProductVariant(getBasicPVByProductID(p.getProductId()));
                list.add(p);
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in getProductsByNameKeyword()", ex);
        }
        return list;
    }

    // Tìm kiếm sản phẩm theo từ khóa
    public List<Product> getProductsByNameKeyword(String keyword) {
        List<Product> list = new ArrayList<>();
        try {
            String query = "SELECT p.*, i.ImageURL "
                    + "FROM Product p "
                    + "LEFT JOIN ( "
                    + "    SELECT ProductID, MIN(ImageURL) AS ImageURL "
                    + "    FROM Image "
                    + "    GROUP BY ProductID "
                    + ") i ON p.ProductID = i.ProductID "
                    + "WHERE LOWER(p.ProductName) LIKE ? AND p.IsActive = 1 "
                    + "ORDER BY p.CreatedAt DESC";

            ResultSet rs = this.executeQuery(query, new Object[]{"%" + keyword.toLowerCase() + "%"});
            while (rs.next()) {
                list.add(mapRowToProductWithImage(rs));
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in getProductsByNameKeyword()", ex);
        }
        return list;
    }

    // Đếm tổng số sản phẩm
    public int productsCount() {
        int count = 0;
        try {
            String query = "SELECT COUNT(*) AS Total FROM Product";
            ResultSet rs = this.executeQuery(query, null);
            if (rs.next()) {
                count = rs.getInt("Total");
            }
            System.out.println("DB connection: " + (this.getConnection() != null));
            System.out.println("Product count: " + count);
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in productsCount()", ex);
        }
        return count;
    }

    // Phân trang sản phẩm
    public List<Product> getPagination(int indexPage) {
        List<Product> list = new ArrayList<>();
        try {
            String query = "SELECT p.*, i.ImageURL "
                    + "FROM Product p "
                    + "LEFT JOIN ( "
                    + "    SELECT ProductID, MIN(ImageURL) AS ImageURL "
                    + "    FROM Image "
                    + "    GROUP BY ProductID "
                    + ") i ON p.ProductID = i.ProductID "
                    + "ORDER BY p.ProductID "
                    + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

            int offset = Math.max(0, (indexPage - 1) * PaginationUtil.NUMBER_OF_ITEMS_PER_PAGE);
            int limit = PaginationUtil.NUMBER_OF_ITEMS_PER_PAGE;

            ResultSet rs = this.executeQuery(query, new Object[]{offset, limit});
            while (rs.next()) {
                list.add(mapRowToProductWithImage(rs));
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in getPagination()", ex);
        }
        return list;
    }

    // Lấy sản phẩm theo ID     
    public Product getProductById(int productId) {
        Product p = null;
        try {
            String query = "SELECT p.*, i.ImageURL "
                    + "FROM Product p "
                    + "LEFT JOIN ( "
                    + "    SELECT ProductID, MIN(ImageURL) AS ImageURL "
                    + "    FROM Image "
                    + "    GROUP BY ProductID "
                    + ") i ON p.ProductID = i.ProductID "
                    + "WHERE p.ProductID = ?";

            ResultSet rs = this.executeQuery(query, new Object[]{productId});
            if (rs.next()) {
                p = mapRowToProductWithImage(rs);
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in getProductById()", ex);
        }
        return p;
    }

    // Hàm hỗ trợ: map ResultSet -> Product
    private Product mapRowToProductWithImage(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setProductId(rs.getInt("ProductID"));
        p.setCategoryId(rs.getInt("CategoryID"));
        p.setProductName(rs.getString("ProductName"));
        p.setDescription(rs.getString("Description"));
        p.setPrice(rs.getBigDecimal("Price"));
        p.setCreatedAt(rs.getTimestamp("CreatedAt").toLocalDateTime());
        p.setUpdatedAt(rs.getTimestamp("UpdatedAt").toLocalDateTime());
        p.setDiscountPercent(rs.getDouble("DiscountPercent"));
        p.setIsActive(rs.getBoolean("IsActive"));
        p.setImageUrl(rs.getString("ImageURL"));
        return p;
    }

    //Get top10 best seller product
    public List<Product> getBestSeller() {
        List<Product> list = new ArrayList<>();
        try {
            String query = "SELECT TOP 10 \n"
                    + "p.ProductID, p.CategoryID, p.ProductName, p.Price, MIN(pv.ImageURL) AS ImageURL, SUM(od.Quantity) AS QuantityOfSold\n"
                    + "FROM Product p\n"
                    + "JOIN ProductVariant pv ON p.ProductID = pv.ProductID\n"
                    + "JOIN OrderDetail od ON pv.ProductVariantID = od.ProductVariantID\n"
                    + "JOIN [Order] o ON od.OrderID = o.OrderID\n"
                    + "WHERE o.Status = 'completed' AND p.IsActive = 1\n"
                    + "GROUP BY p.ProductID, p.CategoryID, p.ProductName, p.Price\n"
                    + "ORDER BY SUM(od.Quantity) DESC";

            ResultSet rs = this.executeQuery(query);
            while (rs.next()) {
                Product p = new Product(rs.getInt("ProductID"), rs.getInt("CategoryID"), rs.getString("ProductName"), rs.getBigDecimal("Price"), rs.getInt("QuantityOfSold"), rs.getString("ImageURL"));
                list.add(p);
            }
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in getProductsByNameKeyword()", ex);
        }
        return list;
    }

    //Get soldQuantity
    public int getSoldQuantity(int productId) {
        int soldQuantity = 0;
        try {
            String query = "Select SUM(od.Quantity) AS QuantityOfSold\n"
                    + "FROM Product p\n"
                    + "JOIN ProductVariant pv ON p.ProductID = pv.ProductID\n"
                    + "JOIN OrderDetail od ON pv.ProductVariantID = od.ProductVariantID\n"
                    + "JOIN [Order] o ON od.OrderID = o.OrderID\n"
                    + "WHERE o.Status = 'completed' AND p.IsActive = 1 AND p.ProductID = ?";
            Object[] params = {productId};
            ResultSet rs = this.executeQuery(query, params);
            if (rs.next()) {
                soldQuantity = rs.getInt(1);
            }
            return soldQuantity;
        } catch (SQLException ex) {
            LOGGER.log(Level.SEVERE, "Error in productsCount()", ex);
        }
        return 0;
    }

    // Lấy danh sách sản phẩm theo filter + phân trang
    public List<Product> getFilteredProducts(String category, String keyword, Integer rate, Double minPrice, Double maxPrice, int offset, int limit) {
        List<Product> list = new ArrayList<>();
        try {
            StringBuilder query = new StringBuilder(
                    "SELECT DISTINCT p.*, i.ImageURL, "
                    + "ISNULL((SELECT AVG(f2.Rating) FROM Feedback f2 WHERE f2.ProductID = p.ProductID), 0) AS AvgRating "
                    + "FROM Product p "
                    + "LEFT JOIN ( "
                    + "    SELECT ProductID, MIN(ImageURL) AS ImageURL "
                    + "    FROM Image "
                    + "    GROUP BY ProductID "
                    + ") i ON p.ProductID = i.ProductID "
                    + "LEFT JOIN Feedback f ON p.ProductID = f.ProductID "
                    + "WHERE p.IsActive = 1"
            );

            List<Object> params = new ArrayList<>();

            // Category filter
            if (category != null && !category.isEmpty()) {
                query.append(" AND p.CategoryID = ?");
                params.add(Integer.parseInt(category));
            }

            // Keyword filter
            if (keyword != null && !keyword.trim().isEmpty()) {
                query.append(" AND LOWER(p.ProductName) LIKE ?");
                params.add("%" + keyword.toLowerCase() + "%");
            }

            // Price filter
            if (minPrice != null) {
                query.append(" AND p.Price >= ?");
                params.add(minPrice);
            }
            if (maxPrice != null) {
                query.append(" AND p.Price <= ?");
                params.add(maxPrice);
            }

            // Rating filter
            if (rate != null) {
                query.append(" AND (SELECT AVG(f2.Rating) FROM Feedback f2 WHERE f2.ProductID = p.ProductID) >= ?");
                params.add(rate);
            }

            query.append(" ORDER BY p.CreatedAt DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
            params.add(offset);
            params.add(limit);

            ResultSet rs = this.executeQuery(query.toString(), params.toArray());
            while (rs.next()) {
                Product p = mapRowToProductWithImage(rs);
                list.add(p);
            }

        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, "Error in getFilteredProducts()", ex);
        }
        return list;
    }

    // Đếm tổng số sản phẩm theo bộ lọc
    public int countFilteredProducts(String category, String keyword, Integer rate, Double minPrice, Double maxPrice) {
        int count = 0;
        try {
            StringBuilder query = new StringBuilder(
                    "SELECT COUNT(DISTINCT p.ProductID) AS Total "
                    + "FROM Product p "
                    + "LEFT JOIN Feedback f ON p.ProductID = f.ProductID "
                    + "WHERE p.IsActive = 1"
            );
            List<Object> params = new ArrayList<>();

            // Category filter
            if (category != null && !category.isEmpty()) {
                query.append(" AND p.CategoryID = ?");
                params.add(Integer.parseInt(category));
            }

            // Keyword filter
            if (keyword != null && !keyword.trim().isEmpty()) {
                query.append(" AND LOWER(p.ProductName) LIKE ?");
                params.add("%" + keyword.toLowerCase() + "%");
            }

            // Price filter
            if (minPrice != null) {
                query.append(" AND p.Price >= ?");
                params.add(minPrice);
            }
            if (maxPrice != null) {
                query.append(" AND p.Price <= ?");
                params.add(maxPrice);
            }

            // Rating filter
            if (rate != null) {
                query.append(" AND (SELECT AVG(f2.Rating) FROM Feedback f2 WHERE f2.ProductID = p.ProductID) >= ?");
                params.add(rate);
            }

            ResultSet rs = this.executeQuery(query.toString(), params.toArray());
            if (rs.next()) {
                count = rs.getInt("Total");
            }

        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, "Error in countFilteredProducts()", ex);
        }
        return count;
    }
    
// Get top 10 products with discount (newest first)
public List<Product> getPromotion() {
    List<Product> list = new ArrayList<>();
    try {
        String query = "SELECT TOP 10 \n"
                + "p.ProductID, p.CategoryID, p.ProductName, p.Price, p.DiscountPercent, \n"
                + "MIN(pv.ImageURL) AS ImageURL, \n"
                + "ISNULL(SUM(od.Quantity), 0) AS QuantityOfSold\n"
                + "FROM Product p\n"
                + "JOIN ProductVariant pv ON p.ProductID = pv.ProductID\n"
                + "LEFT JOIN OrderDetail od ON pv.ProductVariantID = od.ProductVariantID\n"
                + "LEFT JOIN [Order] o ON od.OrderID = o.OrderID AND o.Status = 'completed'\n"
                + "WHERE p.IsActive = 1 AND p.DiscountPercent > 0\n"
                + "GROUP BY p.ProductID, p.CategoryID, p.ProductName, p.Price, p.DiscountPercent\n"
                + "ORDER BY p.DiscountPercent DESC";
        
        ResultSet rs = this.executeQuery(query);
        while (rs.next()) {
            Product product = new Product(
                rs.getInt("ProductID"), 
                rs.getInt("CategoryID"), 
                rs.getString("ProductName"), 
                rs.getBigDecimal("Price"), 
                rs.getInt("QuantityOfSold"), 
                rs.getString("ImageURL")
            );
            // Set discount percent
            product.setDiscountPercent(rs.getInt("DiscountPercent"));
            list.add(product);
        }
    } catch (SQLException ex) {
        LOGGER.log(Level.SEVERE, "Error in getPromotion()", ex);
    }
    return list;
}
}
