/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package models;

import java.math.BigDecimal;

public class OrderDetailVM {

    private int productId;
    private int productVariantId;
    private String productName;
    private String size;
    private String color;
    private String imageURL;
    private BigDecimal price;
    private double discountPercent;
    private int quantity;

    public OrderDetailVM() {
    }

    public OrderDetailVM(int productId, int productVariantId, String productName,
            String size, String color, String imageURL,
            BigDecimal price, int quantity) {
        this.productId = productId;
        this.productVariantId = productVariantId;
        this.productName = productName;
        this.size = size;
        this.color = color;
        this.imageURL = imageURL;
        this.price = price;
        this.quantity = quantity;
    }

    public int getProductVariantId() {
        return productVariantId;
    }

    public void setProductVariantId(int productVariantId) {
        this.productVariantId = productVariantId;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public String getProductName() {
        return productName;
    }

    public void setProductName(String productName) {
        this.productName = productName;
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

    public String getImageURL() {
        return imageURL;
    }

    public void setImageURL(String imageURL) {
        this.imageURL = imageURL;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getDiscountPercent() {
        return discountPercent;
    }

    public void setDiscountPercent(double discountPercent) {
        this.discountPercent = discountPercent;
    }

    public BigDecimal getSubtotal() {
        if (price == null) {
            return BigDecimal.ZERO;
        }
        // Tính giá sau khi áp dụng discount
        BigDecimal discountedPrice = price;
        if (discountPercent > 0) {
            BigDecimal discountAmount = price.multiply(BigDecimal.valueOf(discountPercent))
                    .divide(BigDecimal.valueOf(100), 2, java.math.RoundingMode.HALF_UP);
            discountedPrice = price.subtract(discountAmount);
        }
        return discountedPrice.multiply(BigDecimal.valueOf(quantity));
    }
    
    public BigDecimal getDiscountedPrice() {
        if (price == null) {
            return BigDecimal.ZERO;
        }
        // Trả về giá đơn vị sau khi áp dụng discount
        if (discountPercent > 0) {
            BigDecimal discountAmount = price.multiply(BigDecimal.valueOf(discountPercent))
                    .divide(BigDecimal.valueOf(100), 2, java.math.RoundingMode.HALF_UP);
            return price.subtract(discountAmount);
        }
        return price;
    }
}
