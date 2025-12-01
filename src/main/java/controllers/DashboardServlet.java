/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dao.CustomersDAO;
import dao.OrderDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

/**
 *
 * @author PhucTDMCE190744
 */
@WebServlet(name = "DashboardServlet", urlPatterns = {"/dashboard"})
public class DashboardServlet extends HttpServlet {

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
            out.println("<title>Servlet DashboardServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet DashboardServlet at " + request.getContextPath() + "</h1>");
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
        String monthSelect = request.getParameter("month");
        String yearSelect = request.getParameter("year");
        OrderDAO orderDAO = new OrderDAO();
        int currentMonth = LocalDate.now().getMonthValue();
        int monthSelectInt = currentMonth;
        if (monthSelect != null) {
            monthSelectInt = Integer.parseInt(monthSelect);
        }
        int currentYear = LocalDate.now().getYear();
        int yearSelectInt = currentYear;
        if (yearSelect != null) {
            yearSelectInt = Integer.parseInt(yearSelect);
        }
        List<Double> revenue = orderDAO.getMonthlyRevenueByYear(yearSelectInt);
        request.setAttribute("revenue", revenue);
        int startYear = 2025;
        List<Integer> years = new ArrayList<>();
        for (int year = currentYear; year >= startYear; year--) {
            years.add(year);
        }
        List<Integer> months = new ArrayList<>();
        if (yearSelectInt == currentYear) {
            for (int i = 1; i <= currentMonth; i++) {
                months.add(i);
            }
        } else {
            months = Arrays.asList(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12);
        }
        request.setAttribute("months", months);
        request.setAttribute("years", years);
        request.setAttribute("monthSelect", monthSelectInt);
        request.setAttribute("yearSelect", yearSelectInt);
        request.setAttribute("totalProfit", orderDAO.getTotalProfit(monthSelectInt, yearSelectInt));
        request.setAttribute("totalFeedbacksInMonth", orderDAO.getTotalFeedbackInMonth(monthSelectInt, yearSelectInt));
        request.setAttribute("totalOrdersInMonth", orderDAO.getTotalOrdersInMonth(monthSelectInt, yearSelectInt));
        request.setAttribute("totalCustomers", orderDAO.getTotalCustomers());
        List<Integer> numberOfOrdersList = orderDAO.getMonthlyOrderCountByYear(yearSelectInt);
        request.setAttribute("numberOfOrdersList", numberOfOrdersList);
        List<Map<String, Object>> topStaffs = orderDAO.getTop10StaffByRevenue(monthSelectInt, yearSelectInt);
        request.setAttribute("topStaffs", topStaffs);
        request.getRequestDispatcher("/WEB-INF/jsp/admin/Dashboard.jsp").forward(request, response);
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

        processRequest(request, response);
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
