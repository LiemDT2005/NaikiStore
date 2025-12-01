/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;

/**
 *
 * @author PhucTDMCE190744
 */
public class ProductVariant {
    private int productVariantID;
    private int productID;
    private String size;
    private String color;
    private int quantity;
    private String imageURL;
    private boolean isActive;
    
    public ProductVariant() {}
    
    public ProductVariant(int productVariantId, int productId, String size, String color, int quantity, String imageUrl, boolean isActive) {
        this.productVariantID = productVariantId;
        this.productID = productId;
        this.size = size;
        this.color = color;
        this.quantity = quantity;
        this.imageURL = imageUrl;
        this.isActive = isActive;
    }

    public ProductVariant(int productVariantID, String size, String color) {
        this.productVariantID = productVariantID;
        this.size = size;
        this.color = color;
    }

    public int getProductVariantID() {
        return productVariantID;
    }

    public void setProductVariantID(int productVariantID) {
        this.productVariantID = productVariantID;
    }

    public int getProductID() {
        return productID;
    }

    public void setProductID(int productID) {
        this.productID = productID;
    }

    public String getSize() {
        return size;
    }

    public void setSize(String size) {
        this.size = size;
    }

    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public String getImageURL() {
        return imageURL;
    }

    public void setImageURL(String imageURL) {
        this.imageURL = imageURL;
    }

    public boolean isIsActive() {
        return isActive;
    }

    public void setIsActive(boolean isActive) {
        this.isActive = isActive;
    }
    
    
}
