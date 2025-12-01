/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dao.CategoryDAO;
import dao.InventoryDAO;
import dao.ProductDAO;
import dao.ProductVariantDAO;
import dao.StaffsDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;
import models.Category;
import models.Invoices;
import models.InvoiceDetails;
import models.Product;
import models.ProductVariant;
import models.Staff;

/**
 *
 * @author PhucTDMCE190744
 */
@WebServlet(name = "InventoryManagerServlet", urlPatterns = {"/manager/inventory"})
public class InventoryManagerServlet extends HttpServlet {

    private void setInvoiceStatusPOST(HttpServletRequest request, HttpServletResponse response) throws IOException, SQLException {
        InventoryDAO inventoryDAO = new InventoryDAO();
        ProductVariantDAO productVariantDAO = new ProductVariantDAO();
        StaffsDAO staffsDAO = new StaffsDAO();

        String staffID = request.getParameter("staffID");
        String importID = request.getParameter("importID");
        String status = request.getParameter("status");

        Staff staff = staffsDAO.getStaffByID(staffID);

        if (staff.getRole() != Staff.Role.ADMIN) {
            response.sendRedirect("NaikiStore/manager/inventory");
        }

        if (status.equals("completed")) {
            List<InvoiceDetails> invoiceDetails = inventoryDAO.getAllInvoiceDetailsByInventoryID(Integer.parseInt(importID));

            invoiceDetails.forEach(detail -> {
                try {
                    productVariantDAO.updateQuantityByPVID(detail.getProductVariantID(), detail.getQuantity());
                } catch (SQLException ex) {
                    Logger.getLogger(InventoryManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
                }

            });

            inventoryDAO.setInvoiceStatus(Integer.parseInt(importID), status);
        } else if (status.equals("cancelled")) {
            inventoryDAO.setInvoiceStatus(Integer.parseInt(importID), status);
        }

        response.sendRedirect(request.getContextPath() + "/manager/inventory?type=view_invoices");

    }

    /**
     *
     * @return @throws SQLException
     */
    private Map<Category, ArrayList<Product>> refreshExistingProduct() throws SQLException {
        ProductDAO productDAO = new ProductDAO();
        ProductVariantDAO productVariantDAO = new ProductVariantDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        List<Product> products = productDAO.getAllProduct();
        List<Category> categories = categoryDAO.getAllCategories();
        List<ProductVariant> productVariants = productVariantDAO.getAllPV();

        Map<Category, ArrayList<Product>> list = new LinkedHashMap<>();

        categories.forEach((category) -> {
            list.put(category, new ArrayList<>());
        });

        products.forEach((product) -> {
            List<ProductVariant> variants = new ArrayList<>();

            productVariants.forEach(variant -> {
                if (variant.getProductID() == product.getProductId()) {
                    variants.add(variant);
                }
            });

            product.setProductVariant(variants);

            list.forEach((category, productList) -> {
                if (product.getCategoryId() == category.getCategoryID()) {
                    productList.add(product);
                }
            });
        });

        return list;
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     * @throws SQLException
     */
    private void addInvoicePOST(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        InventoryDAO inventoryDAO = new InventoryDAO();
        Map<Category, ArrayList<Product>> list = refreshExistingProduct();

        LocalDateTime createdAt = LocalDateTime.now();

        String supplier = request.getParameter("supplier");
        String staffID = request.getParameter("staffID");
        String[] productVariantIDs = request.getParameterValues("productVariantID");
        String[] productPrices = request.getParameterValues("productPrice");
        String[] productQuantities = request.getParameterValues("productQuantity");

        try {
            float totalInvoiceCosts = 0;

            for (int i = 0; i < productPrices.length; i++) {
                totalInvoiceCosts += (float) ((int) Double.parseDouble(productPrices[i])
                        + Integer.parseInt(productQuantities[i]));
            }

            boolean statusAddInvoice = inventoryDAO.addInvoice(staffID, supplier, totalInvoiceCosts, createdAt);
            boolean statusAddInvoiceDetails = false;
            int lastedImportProductID = inventoryDAO.getLastedImportProductID();
            for (int i = 0; i < productVariantIDs.length; i++) {
                statusAddInvoiceDetails = inventoryDAO.addInvoiceDetails(
                        lastedImportProductID,
                        Integer.parseInt(productVariantIDs[i]),
                        Integer.parseInt(productQuantities[i]),
                        LocalDateTime.now(),
                        Float.parseFloat(productPrices[i]) * Integer.parseInt(productQuantities[i])
                );
            }

            boolean status = statusAddInvoice && statusAddInvoiceDetails;

            request.setAttribute("status", status);
            request.setAttribute("list", list);

            request.getRequestDispatcher("/views/manager/inventory/add_invoices.jsp").forward(request, response);
        } catch (Exception e) {
            boolean status = false;
            
            request.setAttribute("status", status);
            request.setAttribute("list", list);

            request.getRequestDispatcher("/views/manager/inventory/add_invoices.jsp").forward(request, response);
        }
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    private void addInvoiceGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        Map<Category, ArrayList<Product>> list = refreshExistingProduct();

        request.setAttribute("list", list);
        request.getRequestDispatcher("/views/manager/inventory/add_invoices.jsp").forward(request, response);
    }

    /**
     *
     * @param request
     * @param response
     * @throws SQLException
     * @throws ServletException
     * @throws IOException
     */
    private void searchInventoryPOST(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        String productName = request.getParameter("productName");
        String productSize = request.getParameter("productSize");
        String productColor = request.getParameter("productColor");

        ProductDAO productDAO = new ProductDAO();
        ProductVariantDAO productVariantDAO = new ProductVariantDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        List<Product> products = productDAO.getProductsByNameKeywordManager(productName);
        List<Category> categories = categoryDAO.getAllCategories();
        List<ProductVariant> productVariants = productVariantDAO.searchProductVariants(productSize, productColor);

        Map<Category, ArrayList<Product>> list = new LinkedHashMap<>();

        categories.forEach((category) -> {
            list.put(category, new ArrayList<>());
        });

        products.forEach((product) -> {
            List<ProductVariant> variants = new ArrayList<>();

            productVariants.forEach(variant -> {
                if (variant.getProductID() == product.getProductId()) {
                    variants.add(variant);
                }
            });

            product.setProductVariant(variants);

            list.forEach((category, productList) -> {
                if (product.getCategoryId() == category.getCategoryID()) {
                    productList.add(product);
                }
            });
        });

        request.setAttribute("list", list);

        request.getRequestDispatcher("/views/manager/inventory/view_inventory.jsp").forward(request, response);
    }

    /**
     *
     * @param request
     * @param response
     * @throws SQLException
     * @throws ServletException
     * @throws IOException
     */
    public void viewInvoiceDetailsGET(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        InventoryDAO inventoryDAO = new InventoryDAO();
        ProductDAO productDAO = new ProductDAO();
        ProductVariantDAO productVariantDAO = new ProductVariantDAO();

        String importID = request.getParameter("importID");

        List<InvoiceDetails> invoiceDetailsList = inventoryDAO.getInvoiceDetailsByID(Integer.parseInt(importID));
        List<Product> productList = productDAO.getAllExistingProduct();
        List<ProductVariant> productVariantList = new ArrayList<>();
        Map<Product, ArrayList<ProductVariant>> list = new LinkedHashMap<>();

        productList.forEach(product -> {
            list.put(product, new ArrayList<>());
        });

        invoiceDetailsList.forEach(invoice -> {
            try {
                ProductVariant productVariant = productVariantDAO.getProductVariantByImportID(Integer.parseInt(importID), invoice.getProductVariantID());
                productVariantList.add(productVariant);
            } catch (SQLException ex) {
                Logger.getLogger(InventoryManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
        });

        list.forEach((product, variantList) -> {
            productVariantList.forEach(variants -> {
                if (variants.getProductID() == product.getProductId()) {
                    variantList.add(variants);
                }
            });
        });

        request.setAttribute("list", list);

        request.getRequestDispatcher("/views/manager/inventory/view_invoice_details.jsp").forward(request, response);
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     * @throws SQLException
     */
    private void viewInvoicesGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        InventoryDAO inventoryDAO = new InventoryDAO();
        StaffsDAO staffsDAO = new StaffsDAO();

        List<Invoices> invoices = inventoryDAO.getAllInvoices();
        List<Staff> staffs = staffsDAO.getAllStaffs("all", "all");

        Map<Staff, ArrayList<Invoices>> list = new LinkedHashMap<>();

        staffs.forEach(staff -> {
            list.put(staff, new ArrayList<>());
        });

        invoices.forEach(invoice -> {
            list.forEach((staff, invoicesList) -> {
                if (invoice.getStaffID().equals(staff.getStaffID())) {
                    invoicesList.add(invoice);
                }
            });
        });

        request.setAttribute("list", list);

        request.getRequestDispatcher("/views/manager/inventory/view_invoices.jsp").forward(request, response);
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    private void viewInventoryGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        ProductDAO productDAO = new ProductDAO();
        ProductVariantDAO productVariantDAO = new ProductVariantDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        List<Product> products = productDAO.getAllExistingProduct();
        List<Category> categories = categoryDAO.getAllCategories();
        List<ProductVariant> productVariants = productVariantDAO.getAllPV();

        Map<Category, ArrayList<Product>> list = new LinkedHashMap<>();

        categories.forEach((category) -> {
            list.put(category, new ArrayList<>());
        });

        products.forEach((product) -> {
            List<ProductVariant> variants = new ArrayList<>();

            productVariants.forEach(variant -> {
                if (variant.getProductID() == product.getProductId()) {
                    variants.add(variant);
                }
            });

            product.setProductVariant(variants);

            list.forEach((category, productList) -> {
                if (product.getCategoryId() == category.getCategoryID()) {
                    productList.add(product);
                }
            });
        });

        request.setAttribute("list", list);

        request.getRequestDispatcher("/views/manager/inventory/view_inventory.jsp").forward(request, response);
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

        String type = request.getParameter("type");

        if (type == null || type.equals("")) {
            try {
                viewInventoryGET(request, response);
                return;
            } catch (SQLException ex) {
                Logger.getLogger(InventoryManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
            }
        }

        switch (type) {
            case "add": {
                try {
                    addInvoiceGET(request, response);
                } catch (SQLException ex) {
                    Logger.getLogger(InventoryManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
                break;
            }

            case "view_invoices": {
                try {
                    viewInvoicesGET(request, response);
                } catch (SQLException ex) {
                    Logger.getLogger(InventoryManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
                break;

            }

            case "view_invoice_details": {
                try {
                    viewInvoiceDetailsGET(request, response);
                } catch (SQLException ex) {
                    Logger.getLogger(InventoryManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
                break;

            }

        }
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

        String type = request.getParameter("type");

        if (type == null || type.equals("")) {
            response.sendError(404, "Page not found");
            return;
        }

        switch (type) {
            case "add": {
                try {
                    addInvoicePOST(request, response);
                    break;
                } catch (SQLException ex) {
                    Logger.getLogger(InventoryManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
            }

            case "search": {
                try {
                    searchInventoryPOST(request, response);
                    break;
                } catch (SQLException ex) {
                    Logger.getLogger(InventoryManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
            }

            case "set_status": {
                try {
                    setInvoiceStatusPOST(request, response);
                } catch (SQLException ex) {
                    Logger.getLogger(InventoryManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
                break;
            }
        }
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
