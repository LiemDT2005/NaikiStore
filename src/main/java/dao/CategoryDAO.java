package dao;

import db.DBContext;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import models.Category;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
/**
 * Category DAO - Data Access Object of Category
 *
 * @author Truong Doan Minh Phuc - CE190744
 */
public class CategoryDAO extends DBContext {
    
    public int getCategoryIDByName(String categoryName) throws SQLException {
        Object[] params = { categoryName };
        
        String query = "SELECT CategoryID FROM Category WHERE CategoryName = ?";
        
        ResultSet rs = this.executeQuery(query, params);
        
        return rs.getInt("CategoryID");
    }

    /**
     * Gets all existing categories in the database.
     * 
     * @return The Category's list
     * @throws SQLException if having error while executing
     */
    public ArrayList<Category> getAllCategories() throws SQLException {
        ArrayList<Category> categories = new ArrayList<>();

        String query = "SELECT * FROM Category";

        ResultSet result = this.executeQuery(query);

        while (result.next()) {
            categories.add(new Category(
                    result.getInt("CategoryID"),
                    result.getString("CategoryName"),
                    result.getString("Description")
            ));
        }

        return categories;
    }
    
    /**
     * Gets a category by the category ID.
     * 
     * @param categoryID The category ID
     * @return The category
     * @throws SQLException if having error while executing
     */
    public Category getCategoryByID(int categoryID) throws SQLException {
        
        String query = "SELECT CategoryName, Description FROM Category WHERE CategoryID = ?";

        ResultSet result = this.executeQuery(query, new Object[] { categoryID });
        
        Category category = new Category(categoryID, result.getString("CategoryName"), result.getString("Description"));
        
        return category;
    }

    /**
     * Adds a new category.
     * 
     * @param categoryName The category name
     * @param description The category description
     * @return True if the category have been added, else False
     * @throws SQLException Throws the exception of SQL if having error while executing
     */
    public boolean addCategory(String categoryName, String description) throws SQLException {
        String query = "INSERT INTO Category (CategoryName, Description) VALUES (?, ?)";

        int updatedRows = this.executeNonQuery(query, new Object[] { categoryName, description });

        return updatedRows > 0;
    }
    
    
    /**
     * Updates all category details.
     * 
     * @param categoryID The category ID
     * @param categoryName The category name
     * @param description The category description
     * @return True if have been changed, else False
     * @throws SQLException if having error while executing
     */
    public boolean updateCategory(int categoryID, String categoryName, String description) throws SQLException {
        String query = "UPDATE Category SET CategoryName = ?, Description = ? WHERE CategoryID = ?";
        
        int updatedRows = this.executeNonQuery(query, new Object[] { categoryName, description, categoryID });
        
        return updatedRows > 0;
    }

}
