/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package controllers;

import dao.CustomersDAO;
import dao.OrderDAO;
import dao.OrderDetailDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import models.Customer;
import models.Order;
import models.OrderDetailVM;

/**
 *
 * @author Dang Thanh Liem - CE190697
 */
@WebServlet(name="AdminOrderDetail", urlPatterns={"/adminOrderDetail"})
public class AdminOrderDetail extends HttpServlet {
   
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
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet AdminOrderDetail</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminOrderDetail at " + request.getContextPath () + "</h1>");
            out.println("</body>");
            out.println("</html>");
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
        
        String idParam = request.getParameter("orderId");
        if (idParam == null || idParam.isEmpty()) {
            request.setAttribute("error", "Missing orderId.");
            request.getRequestDispatcher("/views/admin/orderDetail.jsp").forward(request, response);
            return;
        }

        try {
            int orderId = Integer.parseInt(idParam);

            // --- Lấy thông tin Order ---
            OrderDAO orderDAO = new OrderDAO();
            Order order = orderDAO.adminGetOrderById(orderId);

            if (order == null) {
                request.setAttribute("error", "Order #" + orderId + " not found.");
                request.getRequestDispatcher("/WEB-INF/jsp/admin/orderManagement.jsp").forward(request, response);
                return;
            }

            // --- Lấy thông tin Customer ---
            CustomersDAO customerDAO = new CustomersDAO();
            Customer customer = customerDAO.getCustomerByID(order.getCustomerID());

            // --- Lấy danh sách sản phẩm trong đơn ---
            OrderDetailDAO orderDetailDAO = new OrderDetailDAO();
            List<OrderDetailVM> orderDetails = orderDetailDAO.getOrderDetailsByOrderId(orderId);

            // --- Truyền sang JSP ---
            request.setAttribute("order", order);
            request.setAttribute("customer", customer);
            request.setAttribute("orderDetails", orderDetails);

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid orderId format.");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to load order detail: " + e.getMessage());
        }

        request.getRequestDispatcher("/WEB-INF/jsp/admin/orderDetailManagement.jsp").forward(request, response);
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
