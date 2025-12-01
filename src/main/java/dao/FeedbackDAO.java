/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import db.DBContext;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import models.Feedback;

/**
 *
 * @author Admin
 */
public class FeedbackDAO extends DBContext {

    public boolean createFeedback(Feedback feedback) {
        try {
            String query = "INSERT INTO Feedback (CustomerID, ProductID, Rating, Comment)\n"
                    + "VALUES(?, ?, ?, ?)";

            Object[] params = {
                feedback.getCustomerId(),
                feedback.getProductId(),
                feedback.getRating(),
                feedback.getComment()
            };
            return this.executeNonQuery(query, params) > 0;
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }

    public boolean updateFeedback(Feedback feedback) {
        try {
            String query = "UPDATE Feedback\n"
                    + "SET Rating = ?,\n"
                    + "Comment = ?\n"
                    + "WHERE CustomerID = ? AND ProductID = ?";

            Object[] params = {feedback.getRating(),
                feedback.getComment(),
                feedback.getCustomerId(),
                feedback.getProductId()};
            return this.executeNonQuery(query, params) > 0;
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }

    public boolean deleteFeedback(int feedbackId) {
        try {
            String query = "DELETE FROM Feedback\n"
                    + "WHERE FeedbackID = ?";

            Object[] params = {
                feedbackId};
            return this.executeNonQuery(query, params) > 0;
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return false;
    }

    public double productsFeedbackStarAVG(int productId) {
        try {
            String query = "SELECT Rating FROM Feedback\n"
                    + "WHERE ProductID = ?";
            Object[] params = {productId};
            ResultSet rs = this.executeQuery(query, params);
            double avg = 0;
            double count = 0;
            while (rs.next()) {
                avg += (double) rs.getInt(1);
                count++;
            }
            return avg /= count;
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return 0;
    }

    public List<Feedback> listReview(int productId) {
        List<Feedback> listReview = new ArrayList<>();
        try {
            String query = "SELECT c.CustomerName, rating, comment, f.CreatedAt FROM Feedback f\n"
                    + "JOIN Customer c ON f.CustomerID = c.CustomerID\n"
                    + "WHERE ProductID = ?";
            Object[] params = {productId};
            ResultSet rs = this.executeQuery(query, params);
            while (rs.next()) {
                listReview.add(new Feedback(rs.getString(1), rs.getInt(2), rs.getString(3), rs.getTimestamp(4).toLocalDateTime()));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listReview;
    }

    public List<Feedback> listReviewByFilterRating(int productId, int filterRating) {
        List<Feedback> listReview = new ArrayList<>();
        try {
            String query = "SELECT c.CustomerName, rating, comment, f.CreatedAt FROM Feedback f\n"
                    + "JOIN Customer c ON f.CustomerID = c.CustomerID\n"
                    + "WHERE ProductID = ? AND Rating = ?";
            Object[] params = {productId, filterRating};
            ResultSet rs = this.executeQuery(query, params);
            while (rs.next()) {
                listReview.add(new Feedback(rs.getString(1), rs.getInt(2), rs.getString(3), rs.getTimestamp(4).toLocalDateTime()));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listReview;
    }

    public Feedback getFeedbackDetail(int productId, String customerId) {
        try {
            String query = "SELECT FeedbackID, rating, comment, CreatedAt, CustomerID, ProductID FROM Feedback\n"
                    + "WHERE ProductID = ? AND CustomerID = ?";
            Object[] params = {productId, customerId};
            ResultSet rs = this.executeQuery(query, params);
            while (rs.next()) {
                return new Feedback(rs.getInt(1), rs.getString(5), rs.getInt(6), rs.getInt(2), rs.getString(3), rs.getTimestamp(4).toLocalDateTime());
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
}
