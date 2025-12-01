/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;

import java.time.LocalDateTime;

/**
 *
 * @author PhucTDMCE190744
 */
public class Invoices {
    private int importID;
    private String staffID;
    private String supplier;
    private float totalCost;
    private LocalDateTime createdAt;
    private String status;

    public Invoices() {
    }

    public Invoices(int importID, String staffID, String supplier, float totalCost, LocalDateTime createdAt, String status) {
        this.importID = importID;
        this.staffID = staffID;
        this.supplier = supplier;
        this.totalCost = totalCost;
        this.createdAt = createdAt;
        this.status = status;
    }

    public int getImportID() {
        return importID;
    }

    public String getStaffID() {
        return staffID;
    }

    public void setStaffID(String staffID) {
        this.staffID = staffID;
    }

    public String getSupplier() {
        return supplier;
    }

    public void setSupplier(String supplier) {
        this.supplier = supplier;
    }

    public float getTotalCost() {
        return totalCost;
    }

    public void setTotalCost(float totalCost) {
        this.totalCost = totalCost;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    
    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
    
    
}
