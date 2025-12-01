/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dao.ProductDAO;
import dao.FeedbackDAO;
import dao.ProductVariantDAO;
import models.Product;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import models.Customer;
import models.Feedback;
import models.OrderDetailVM;

/**
 *
 * @author Admin
 */
@WebServlet(name = "FeedbackServlet", urlPatterns = {"/feedback"})
public class FeedbackServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try ( PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet FeedbackServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet FeedbackServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        ProductDAO pDAO = new ProductDAO();
        ProductVariantDAO pvDAO = new ProductVariantDAO();
        FeedbackDAO fDAO = new FeedbackDAO();
        int productId = Integer.parseInt(request.getParameter("productId"));
        Customer customer = (Customer) session.getAttribute("user");
        Product p = pDAO.getProductById(productId);
        request.setAttribute("product", p);
        int productVariantId = Integer.parseInt(request.getParameter("productVariantId"));
        OrderDetailVM pv = pvDAO.getOrderDetailVMByVariantIdForFeedback(productVariantId);
        if (pv != null) {
            request.setAttribute("pv", pv);
            System.out.println(pv);
        }
        Feedback f = fDAO.getFeedbackDetail(productId, customer.getCustomerId());
        if (f != null) {
            request.setAttribute("feedback", f);
        }
        request.setAttribute("orderId", request.getParameter("orderId"));
        request.getRequestDispatcher("/WEB-INF/jsp/customer/feedback-detail.jsp").forward(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        ProductDAO pDAO = new ProductDAO();
        ProductVariantDAO pvDAO = new ProductVariantDAO();
        FeedbackDAO fDAO = new FeedbackDAO();
        String action = request.getParameter("action");
        String messageFeedback = "";
        String status = "";
        int productId = Integer.parseInt(request.getParameter("productId"));
        String customerID = ((Customer) session.getAttribute("user")).getCustomerId();
        Product product = pDAO.getProductById(productId);
        Feedback feedback = fDAO.getFeedbackDetail(productId, customerID);
        int productVariantId = Integer.parseInt(request.getParameter("productVariantId"));
        OrderDetailVM pv = pvDAO.getOrderDetailVMByVariantIdForFeedback(productVariantId);
        if (pv != null) {
            request.setAttribute("pv", pv);
        }
        if ("create".equals(action)) {
            int rating = Integer.parseInt(request.getParameter("rating"));
            String comment = request.getParameter("comment");
            feedback = new Feedback(customerID, productId, rating, comment);
            if (fDAO.createFeedback(feedback)) {
                messageFeedback = "Feedback created successfully!";
                status = "success";
                request.setAttribute("feedback", feedback);
            } else {
                messageFeedback = "Failed to create feedback.";
                status = "error";
            }
        } else if ("edit".equals(action)) {
            int rating = Integer.parseInt(request.getParameter("rating"));
            String comment = request.getParameter("comment");
            feedback = new Feedback(customerID, productId, rating, comment);
            if (fDAO.updateFeedback(feedback)) {
                messageFeedback = "Feedback updated successfully!";
                status = "success";
                request.setAttribute("feedback", feedback);
            } else {
                messageFeedback = "Failed to update feedback.";
                status = "error";
            }
        } else if ("delete".equals(action)) {
            if (fDAO.deleteFeedback(feedback.getFeedbackId())) {
                messageFeedback = "Feedback deleted successfully!";
                status = "success";
            } else {
                messageFeedback = "Failed to delete feedback.";
                status = "error";
                request.setAttribute("feedback", feedback);
            }
        }
        request.setAttribute("messageFeedback", messageFeedback);
        request.setAttribute("status", status);
        request.setAttribute("product", product);
        request.setAttribute("orderId", request.getParameter("orderId"));
        request.getRequestDispatcher("/WEB-INF/jsp/customer/feedback-detail.jsp").forward(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
