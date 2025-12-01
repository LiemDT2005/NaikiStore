/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;

import java.time.LocalDateTime;

/**
 *
 * @author Truong Doan Minh Phuc - CE190744
 */
public class InvoiceDetails {
    private int importDetailID;
    private int productVariantID;
    private int quantity;
    private LocalDateTime importAt;
    private float totalCost;
    
    public InvoiceDetails() {}

    public InvoiceDetails(int importDetailID, int productVariantID, int quantity, LocalDateTime importAt, float totalCost) {
        this.importDetailID = importDetailID;
        this.productVariantID = productVariantID;
        this.quantity = quantity;
        this.importAt = importAt;
        this.totalCost = totalCost;
    }

    public int getImportDetailID() {
        return importDetailID;
    }

    public void setImportDetailID(int importDetailID) {
        this.importDetailID = importDetailID;
    }

    public int getProductVariantID() {
        return productVariantID;
    }

    public void setProductVariantID(int productVariantID) {
        this.productVariantID = productVariantID;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public LocalDateTime getImportAt() {
        return importAt;
    }

    public void setImportAt(LocalDateTime importAt) {
        this.importAt = importAt;
    }

    public float getTotalCost() {
        return totalCost;
    }

    public void setTotalCost(float totalCost) {
        this.totalCost = totalCost;
    }
    
    
}
