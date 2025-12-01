/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import db.DBContext;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import models.Invoices;
import models.InvoiceDetails;
import models.Product;

/**
 *
 * @author PhucTDMCE190744
 */
public class InventoryDAO extends DBContext {

    public List<InvoiceDetails> getInvoiceDetailsByID(int importID) throws SQLException {
        List<InvoiceDetails> list = new ArrayList<>();
        Object[] params = {importID};

        String query = "SELECT * FROM ImportProductDetail WHERE ImportID = ?";

        ResultSet rs = this.executeQuery(query, params);

        while (rs.next()) {
            InvoiceDetails details = new InvoiceDetails();

            details.setImportDetailID(rs.getInt("ImportDetailID"));
            details.setProductVariantID(rs.getInt("ProductVariantID"));
            details.setQuantity(rs.getInt("Quantity"));
            details.setImportAt(rs.getTimestamp("ImportAt").toLocalDateTime());
            details.setTotalCost(rs.getFloat("TotalCost"));
            
            list.add(details);
        }

        return list;
    }

    /**
     *
     * @param importID
     * @param status
     * @return
     * @throws SQLException
     */
    public boolean setInvoiceStatus(int importID, String status) throws SQLException {
        Object[] params = {status, importID};

        String query = "UPDATE ImportProduct "
                + "SET Status = ? "
                + "WHERE ImportID = ?";

        return this.executeNonQuery(query, params) > 0;
    }

    /**
     *
     * @return @throws SQLException
     */
    public int getLastedImportProductID() throws SQLException {
        int importID = 0;

        String query = "SELECT TOP 1 ImportID FROM ImportProduct ORDER BY ImportID DESC";

        ResultSet rs = this.executeQuery(query);

        if (rs.next()) {
            importID = rs.getInt("ImportID");
        }

        return importID;
    }

    /**
     *
     * @param importID
     * @param productVariantID
     * @param quantity
     * @param importAt
     * @param totalCost
     * @return
     * @throws SQLException
     */
    public boolean addInvoiceDetails(int importID, int productVariantID, int quantity, LocalDateTime importAt, float totalCost) throws SQLException {
        Object[] params = {
            importID,
            productVariantID,
            quantity,
            importAt,
            totalCost
        };

        String query = "INSERT INTO ImportProductDetail (ImportID, ProductVariantID, Quantity, ImportAt, TotalCost) VALUES (?, ?, ?, ?, ?)";

        return this.executeNonQuery(query, params) > 0;
    }

    /**
     *
     * @param importID
     * @return
     * @throws SQLException
     */
    public List<InvoiceDetails> getAllInvoiceDetailsByInventoryID(int importID) throws SQLException {
        List<InvoiceDetails> invoices = new ArrayList<>();
        Object[] params = {
            importID
        };

        String query = "SELECT ImportProduct.ImportID, ImportProductDetail.* FROM ImportProduct "
                + "JOIN ImportProductDetail ON ImportProduct.ImportID = ImportProductDetail.ImportID "
                + "WHERE ImportProduct.ImportID = ?";

        ResultSet result = this.executeQuery(query, params);

        while (result.next()) {
            invoices.add(new InvoiceDetails(
                    result.getInt("ImportDetailID"),
                    result.getInt("ProductVariantID"),
                    result.getInt("Quantity"),
                    result.getTimestamp("ImportAt").toLocalDateTime(),
                    result.getFloat("TotalCost")));
        }

        return invoices;
    }

    /**
     *
     * @param staffID
     * @param supplier
     * @param totalCost
     * @param createdAt
     * @return
     * @throws SQLException
     */
    public boolean addInvoice(String staffID, String supplier, float totalCost, LocalDateTime createdAt) throws SQLException {
        Object[] params = {
            staffID,
            supplier,
            totalCost,
            createdAt,};

        String query = "INSERT INTO ImportProduct (StaffID, Supplier, TotalCost, CreatedAt) VALUES (?, ?, ?, ?)";

        return this.executeNonQuery(query, params) > 0;
    }

    /**
     * Get all existing inventories.
     *
     * @return List of inventory
     * @throws SQLException
     */
    public List<Invoices> getAllInvoices() throws SQLException {
        List<Invoices> inventories = new ArrayList<>();

        String query = "SELECT "
                + "	ImportProduct.ImportID, "
                + "     ImportProduct.StaffID, "
                + "	ImportProduct.Supplier, "
                + "	ImportProduct.TotalCost, "
                + "	ImportProduct.CreatedAt, "
                + "	ImportProduct.Status "
                + "FROM ImportProduct";

        ResultSet result = this.executeQuery(query);

        while (result.next()) {
            inventories.add(new Invoices(
                    result.getInt("ImportID"),
                    result.getString("StaffID"),
                    result.getString("Supplier"),
                    result.getFloat("TotalCost"),
                    result.getTimestamp("CreatedAt").toLocalDateTime(),
                    result.getString("Status")
            ));
        }

        return inventories;
    }
}
