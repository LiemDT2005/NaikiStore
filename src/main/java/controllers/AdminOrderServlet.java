/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dao.OrderDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import models.Customer;
import models.Order;
import models.Staff;
import utils.PaginationUtil;

/**
 *
 * @author Dang Thanh Liem - CE190697
 */
@WebServlet(name = "AdminOrderServlet", urlPatterns = {"/adminOrder"})
public class AdminOrderServlet extends HttpServlet {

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
            out.println("<title>Servlet AdminOrderServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminOrderServlet at " + request.getContextPath() + "</h1>");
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

        OrderDAO orderDAO = new OrderDAO();

        try {
            // --- Đọc tham số tìm kiếm ---
            String orderIdParam = request.getParameter("orderId");
            String customerId = request.getParameter("customerId");
            String orderDateParam = request.getParameter("orderDate"); // yyyy-MM-dd

            Integer orderIdFilter = null;
            if (orderIdParam != null && !orderIdParam.isBlank()) {
                try {
                    orderIdFilter = Integer.parseInt(orderIdParam.trim());
                } catch (NumberFormatException ex) {
                    request.setAttribute("error", "Order ID must be Integer");
                }
            }

            java.sql.Date orderDateFilter = null;
            if (orderDateParam != null && !orderDateParam.isBlank()) {
                try {
                    orderDateFilter = java.sql.Date.valueOf(orderDateParam.trim());
                } catch (IllegalArgumentException ex) {
                    request.setAttribute("error", "Invalid order date (yyyy-MM-dd format).");
                }
            }

            boolean hasFilter
                    = (orderIdFilter != null)
                    || (customerId != null && !customerId.isBlank())
                    || (orderDateFilter != null);

            // --- Lấy số trang hiện tại ---
            int page = 1;
            int pageSize = PaginationUtil.NUMBER_OF_ITEMS_PER_PAGE;
            String pageParam = request.getParameter("page");
            if (pageParam != null && !pageParam.isEmpty()) {
                page = Integer.parseInt(pageParam);
            }

            int totalOrders;
            int totalPages;
            int offset = PaginationUtil.getOffset(page, pageSize);
            List<Order> orders;

            if (hasFilter) {
                // Đếm + lấy danh sách theo filter
                totalOrders = orderDAO.countOrdersFiltered(orderIdFilter, customerId, orderDateFilter);
                totalPages = PaginationUtil.getTotalPages(totalOrders, pageSize);
                orders = orderDAO.searchOrders(orderIdFilter, customerId, orderDateFilter, offset, pageSize);
            } else {
                // Luồng cũ: không có filter => lấy tất cả
                totalOrders = orderDAO.countAllOrder();
                totalPages = PaginationUtil.getTotalPages(totalOrders, pageSize);
                orders = orderDAO.getAllOrdersWithPaging(offset, pageSize);
            }

            // --- Truyền dữ liệu sang JSP ---
            request.setAttribute("orders", orders);
            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);

            // Truyền lại tham số search để giữ trên form & build link phân trang
            request.setAttribute("paramOrderId", (orderIdParam == null ? "" : orderIdParam));
            request.setAttribute("paramCustomerId", (customerId == null ? "" : customerId));
            request.setAttribute("paramOrderDate", (orderDateParam == null ? "" : orderDateParam));

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to load orders: " + e.getMessage());
        }

        request.getRequestDispatcher("/WEB-INF/jsp/admin/orderManagement.jsp").forward(request, response);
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
        HttpSession session = request.getSession(false);

        Staff staff = (session != null) ? (Staff) session.getAttribute("staff") : null;
        String orderIdParam = request.getParameter("orderId");
        String newStatus = request.getParameter("status");

        if (orderIdParam == null || newStatus == null || orderIdParam.isEmpty() || newStatus.isEmpty()) {
            request.getSession().setAttribute("error", "Invalid request data.");
            response.sendRedirect("adminOrder"); // PRG
            return;
        }

        try {
            int orderId = Integer.parseInt(orderIdParam);
            OrderDAO dao = new OrderDAO();

            // (Tuỳ chọn) Validate chuyển trạng thái hợp lệ ở server-side
            // Set.of("waiting->confirming","waiting->cancelled","confirming->shipping","confirming->cancelled","shipping->completed")
            boolean success = dao.updateOrderStatus(orderId, newStatus, staff.getStaffID());
            if (success) {
                request.getSession().setAttribute("success", "Update order successfully.");
            } else {
                request.getSession().setAttribute("error", "Failed to update order status.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "Error updating order: " + e.getMessage());
        }

        // PRG để tránh resubmit
        response.sendRedirect("adminOrder");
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
