package controllers;

import dao.CustomersDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet; // enable mapping
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import models.Customer;

import java.io.IOException;
import java.util.List;
/**
 *
 * @author Tran Gia Dat - CE190694
 */
@WebServlet(name = "CustomerServlet", urlPatterns = {"/customers", "/customerdetail", "/updatecustomerstatus"})
public class CustomerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String servletPath = req.getServletPath();
        switch (servletPath) {
            case "/customers":
                handleList(req, resp);
                break;
            case "/customerdetail":
                handleDetail(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String servletPath = req.getServletPath();
        if ("/updatecustomerstatus".equals(servletPath)) {
            handleStatusUpdate(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
        }
    }

    private void handleList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        int page = 1;
        int size = 10;

        try {
            String p = req.getParameter("page");
            if (p != null) page = Integer.parseInt(p);
        } catch (Exception ignored) { }
        try {
            String s = req.getParameter("size");
            if (s != null) size = Integer.parseInt(s);
        } catch (Exception ignored) { }

        if (page < 1) page = 1;
        if (size < 1) size = 10;

        CustomersDAO dao = new CustomersDAO();
        int total = dao.countAll(keyword);
        int totalPages = (int) Math.ceil(total / (double) size);
        if (totalPages == 0) totalPages = 1;
        if (page > totalPages) page = totalPages;

        List<Customer> list = (keyword != null && !keyword.trim().isEmpty())
                ? dao.searchCustomers(keyword, page, size)
                : dao.getAllCustomers(page, size);

        req.setAttribute("customers", list);
        req.setAttribute("keyword", keyword);
        req.setAttribute("page", page);
        req.setAttribute("size", size);
        req.setAttribute("total", total);
        req.setAttribute("totalPages", totalPages);
        req.getRequestDispatcher("/WEB-INF/jsp/customer/customerManagement.jsp").forward(req, resp);
    }

    private void handleDetail(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = firstNonBlank(req.getParameter("customerID"), req.getParameter("id"));
        Customer customer = null;
        if (id != null && !id.trim().isEmpty()) {
            customer = new CustomersDAO().getCustomerByID(id);
        }
        req.setAttribute("customer", customer);
        req.getRequestDispatcher("/WEB-INF/jsp/customer/customerDetail.jsp").forward(req, resp);
    }

    private void handleStatusUpdate(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String customerId = firstNonBlank(req.getParameter("customerID"), req.getParameter("customerId"));
        String newStatus = req.getParameter("newStatus");

        if (customerId != null && newStatus != null) {
            new CustomersDAO().updateStatus(customerId, newStatus);
        }

        String referer = req.getHeader("Referer");
        if (referer != null && referer.contains("/customers")) {
            resp.sendRedirect(referer);
        } else {
            resp.sendRedirect(req.getContextPath() + "/customers");
        }
    }

    private String firstNonBlank(String... values) {
        if (values == null) return null;
        for (String v : values) {
            if (v != null && !v.trim().isEmpty()) return v;
        }
        return null;
    }
}
