/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package controllers;

import dao.OrderDAO;
import dao.OrderDetailDAO;
import dao.ProductVariantDAO;
import dao.VoucherDAO;
import models.Order;
import models.OrderDetail;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Timestamp;
import java.util.List;

/**
 *
 * @author Do Ho Gia Huy - CE191293
 */
@WebServlet(name="VNPayCheckoutServlet", urlPatterns={"/vnpay-checkout"})
public class VNPayCheckoutServlet extends HttpServlet {
   
    /** 
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code> methods.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        HttpSession session = request.getSession();
        OrderDAO orderDAO = new OrderDAO();
        int orderId = -1;
        
        try {
            // Lấy orderId từ vnp_TxnRef (VNPay trả về trong callback)
            String vnp_TxnRef = request.getParameter("vnp_TxnRef");
            String responseCode = request.getParameter("vnp_ResponseCode");
            
            // Debug log
            System.out.println("=== VNPay Callback ===");
            System.out.println("vnp_TxnRef: " + vnp_TxnRef);
            System.out.println("vnp_ResponseCode: " + responseCode);
            
            if (vnp_TxnRef == null || vnp_TxnRef.isEmpty()) {
                session.setAttribute("errorMessage", "Invalid transaction reference.");
                response.sendRedirect(request.getContextPath() + "/order");
                return;
            }
            
            try {
                orderId = Integer.parseInt(vnp_TxnRef);
                System.out.println("Parsed orderId: " + orderId);
            } catch (NumberFormatException e) {
                System.out.println("ERROR: Invalid order ID format");
                session.setAttribute("errorMessage", "Invalid order ID format.");
                response.sendRedirect(request.getContextPath() + "/order");
                return;
            }
            
            OrderDetailDAO detailDAO = new OrderDetailDAO();
            ProductVariantDAO variantDAO = new ProductVariantDAO();
            VoucherDAO voucherDAO = new VoucherDAO();
            
            Order order = orderDAO.adminGetOrderById(orderId);
            System.out.println("Order found: " + (order != null));
            
            if (order == null) {
                System.out.println("ERROR: Order not found for ID: " + orderId);
                session.setAttribute("errorMessage", "Order not found.");
                response.sendRedirect(request.getContextPath() + "/order");
                return;
            }
            
            // Kiểm tra timeout 15 phút
            Timestamp createdAt = order.getCreatedAt();
            long currentTime = System.currentTimeMillis();
            long orderTime = createdAt.getTime();
            long diffMinutes = (currentTime - orderTime) / (60 * 1000);
            System.out.println("Order age (minutes): " + diffMinutes);
            
            if (diffMinutes > 15) {
                System.out.println("ERROR: Order timeout - older than 15 minutes");
                // Quá 15 phút - hủy đơn và hoàn lại
                List<OrderDetail> details = detailDAO.getVariantAndQtyForUpdate(orderId);
                for (OrderDetail detail : details) {
                    variantDAO.increaseStock(detail.getProductVariantID(), detail.getQuantity());
                }
                
                if (order.getVoucherID() != null) {
                    voucherDAO.decreaseUsageCount(order.getVoucherID(), 1);
                }
                
                orderDAO.updateStatus(orderId, "failed");
                session.setAttribute("errorMessage", "Payment timeout (>15 minutes). Order cancelled.");
                response.sendRedirect(request.getContextPath() + "/order");
                return;
            }
            
            System.out.println("About to check responseCode. Current value: '" + responseCode + "'");
            System.out.println("responseCode equals '00': " + "00".equals(responseCode));
            
            if ("00".equals(responseCode)) {
                // Thanh toán thành công - chỉ cập nhật trạng thái
                System.out.println("Payment SUCCESS - Updating order " + orderId + " to 'waiting'");
                boolean updated = orderDAO.updateStatus(orderId, "waiting");
                System.out.println("Order status updated to 'waiting': " + updated);
                
                // Dọn dẹp session liên quan đến order này
                session.removeAttribute("pendingOrderId");
                
                session.setAttribute("message", "Payment successful! Your order has been confirmed.");
                response.sendRedirect(request.getContextPath() + "/order?action=success&orderId=" + orderId);
            } else {
                // Thanh toán thất bại hoặc bị hủy - hoàn lại stock và voucher
                System.out.println("Payment FAILED/CANCELLED - Updating order " + orderId + " to 'failed'");
                System.out.println("Response Code: " + responseCode);
                
                List<OrderDetail> details = detailDAO.getVariantAndQtyForUpdate(orderId);
                for (OrderDetail detail : details) {
                    variantDAO.increaseStock(detail.getProductVariantID(), detail.getQuantity());
                }
                
                if (order.getVoucherID() != null) {
                    voucherDAO.decreaseUsageCount(order.getVoucherID(), 1);
                }
                
                boolean updated = orderDAO.updateStatus(orderId, "failed");
                System.out.println("Order status updated to 'failed': " + updated);
                
                // Dọn dẹp session liên quan đến order này
                session.removeAttribute("pendingOrderId");
                
                // Thông báo chi tiết hơn
                if (responseCode == null || responseCode.isEmpty()) {
                    session.setAttribute("errorMessage", "Payment cancelled. Order has been cancelled.");
                } else {
                    session.setAttribute("errorMessage", "Payment failed (Code: " + responseCode + "). Order cancelled.");
                }
                response.sendRedirect(request.getContextPath() + "/order");
            }
        } catch (Exception e) {
            System.out.println("=== EXCEPTION in VNPay Callback ===");
            System.out.println("Exception type: " + e.getClass().getName());
            System.out.println("Exception message: " + e.getMessage());
            e.printStackTrace();
            
            // Nếu có orderId hợp lệ, cập nhật status thành failed
            if (orderId > 0) {
                try {
                    OrderDetailDAO detailDAO = new OrderDetailDAO();
                    ProductVariantDAO variantDAO = new ProductVariantDAO();
                    VoucherDAO voucherDAO = new VoucherDAO();
                    Order order = orderDAO.adminGetOrderById(orderId);
                    
                    if (order != null) {
                        // Hoàn lại stock và voucher
                        List<OrderDetail> details = detailDAO.getVariantAndQtyForUpdate(orderId);
                        for (OrderDetail detail : details) {
                            variantDAO.increaseStock(detail.getProductVariantID(), detail.getQuantity());
                        }
                        
                        if (order.getVoucherID() != null) {
                            voucherDAO.decreaseUsageCount(order.getVoucherID(), 1);
                        }
                        
                        orderDAO.updateStatus(orderId, "failed");
                    }
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
            
            session.setAttribute("flashMessage", "Error processing payment: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/order");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /** 
     * Handles the HTTP <code>GET</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    } 

    /** 
     * Handles the HTTP <code>POST</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        processRequest(request, response);
    }

    /** 
     * Returns a short description of the servlet.
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
