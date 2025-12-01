/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dao.CategoryDAO;
import dao.ProductDAO;
import dao.ProductVariantDAO;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;
import models.Category;
import models.Product;

/**
 *
 * @author PhucTDMCE190744
 */
@WebServlet(name = "ProductsManagerServlet", urlPatterns = {"/manager/product"})
public class ProductsManagerServlet extends HttpServlet {

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     * @throws SQLException
     */
    private void setStatusProductsPOST(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        ProductVariantDAO productVariantDAO = new ProductVariantDAO();

        String productID = request.getParameter("productID");
        String variantSize = request.getParameter("variantSize");
        String variantColor = request.getParameter("variantColor");
        String isActive = request.getParameter("isActive");

        productVariantDAO.setStatusProductVariant(Integer.parseInt(productID), variantSize, variantColor, !Boolean.parseBoolean(isActive));

        response.sendRedirect("/NaikiStore/manager/product");
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     * @throws SQLException
     */
    private void updateProductsPOST(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        ProductDAO productDAO = new ProductDAO();
        ProductVariantDAO productVariantDAO = new ProductVariantDAO();

        String productID = request.getParameter("productID");
        String productName = request.getParameter("productName");
        String productDescription = request.getParameter("productDescription");
        String price = request.getParameter("price");
        String discountPercent = request.getParameter("discountPercent");
        String categoryID = request.getParameter("categoryID");
        boolean isActive = request.getParameter("isActive").equals("active") ? true : false;

        boolean status = false;

        try {
            boolean statusProduct = productDAO.updateProduct(
                    Integer.parseInt(productID),
                    productName,
                    productDescription,
                    Float.parseFloat(price),
                    Integer.parseInt(categoryID),
                    isActive,
                    Double.parseDouble(discountPercent));

            status = statusProduct;

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Updated failed");
        }

        request.setAttribute("status", status);
        request.getRequestDispatcher("/views/manager/product/update_product.jsp").forward(request, response);
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     * @throws SQLException
     */
    private void searchProductsGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        Map<Category, ArrayList<Product>> list = new LinkedHashMap<>();

        ProductDAO productDAO = new ProductDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        String search = request.getParameter("search");

        List<Product> products = productDAO.getProductsByNameKeywordManager(search);
        List<Category> categories = categoryDAO.getAllCategories();

        categories.forEach(category -> {
            list.put(category, new ArrayList<>());
        });

        products.forEach(product -> {
            for (Map.Entry<Category, ArrayList<Product>> entry : list.entrySet()) {
                if (entry.getKey().getCategoryID() == product.getCategoryId()) {
                    list.get(entry.getKey()).add(product);
                    break;
                }
            }
        });

        request.setAttribute("list", list);

        request.getRequestDispatcher("/views/manager/product/view_product.jsp").forward(request, response);
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    private void addProductsPOST(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        ProductDAO productDAO = new ProductDAO();
        CategoryDAO categoryDAO = new CategoryDAO();
        ProductVariantDAO productVariantDAO = new ProductVariantDAO();

        List<Product> products = productDAO.getAllExistingProduct();

        String productName = request.getParameter("productName");
        String productDescription = request.getParameter("productDescription");
        String size = request.getParameter("size");
        String color = request.getParameter("color");
        String price = request.getParameter("price");
        String categoryID = request.getParameter("categoryID");
        String imageURL = request.getParameter("imageURL");
        LocalDateTime createdAt = LocalDateTime.now();
        LocalDateTime updatedAt = createdAt;
        boolean isActive = true;

        boolean isAdded = false;
        boolean status = false;

        for (Product product : products) {
            if (product.getProductName().equals(productName)) {
                boolean statusProductVariant = productVariantDAO.addPVByProductID(product.getProductId(), size, color, 0, imageURL);
                boolean statusProductImage = productDAO.addImageByProductID(product.getProductId(), imageURL);

                status = statusProductVariant && statusProductImage;

                isAdded = true;
                break;
            }
        }

        if (!isAdded) {
            boolean statusProduct = productDAO.addProduct(productName, productDescription, Float.parseFloat(price), Integer.parseInt(categoryID), createdAt, updatedAt, isActive);
            boolean statusProductVariant = productVariantDAO.addPVByProductID(productDAO.getLastestID(), size, color, 0, imageURL);
            boolean statusProductImage = productDAO.addImageByProductID(productDAO.getLastestID(), imageURL);

            status = statusProduct && statusProductVariant && statusProductImage;
        }

        request.setAttribute("status", status);
        request.setAttribute("categories", categoryDAO.getAllCategories());

        request.getRequestDispatcher("/views/manager/product/add_product.jsp").forward(request, response);
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     * @throws SQLException
     */
    private void updateProductsGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        CategoryDAO categoryDAO = new CategoryDAO();
        ProductDAO productDAO = new ProductDAO();

        try {

            String productID = request.getParameter("productID");
            String size = request.getParameter("size");
            String color = request.getParameter("color");

            Product product = productDAO.getProductById(Integer.parseInt(productID));

            request.setAttribute("size", size);
            request.setAttribute("color", color);

            request.setAttribute("product", product);
            request.setAttribute("categories", categoryDAO.getAllCategories());

            request.getRequestDispatcher("/views/manager/product/update_product.jsp").forward(request, response);

        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/manager/product");
        }
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    private void addProductsGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        CategoryDAO categoryDAO = new CategoryDAO();

        List<Category> categories = categoryDAO.getAllCategories();

        request.setAttribute("categories", categories);

        request.getRequestDispatcher("/views/manager/product/add_product.jsp").forward(request, response);
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     * @throws SQLException
     */
    private void viewProductDetailsGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        String productID = request.getParameter("productID");

        Map<Category, ArrayList<Product>> list = new LinkedHashMap<>();

        ProductDAO productDAO = new ProductDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        Product product = productDAO.getProductById(Integer.parseInt(productID));
        List<Category> categories = categoryDAO.getAllCategories();

        categories.forEach(category -> {
            list.put(category, new ArrayList<>());
        });

        for (Map.Entry<Category, ArrayList<Product>> entry : list.entrySet()) {
            if (entry.getKey().getCategoryID() == product.getCategoryId()) {
                list.get(entry.getKey()).add(product);
                break;
            }
        }

        request.setAttribute("list", list);

        request.getRequestDispatcher("/views/manager/product/view_product_details.jsp").forward(request, response);
    }

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    private void viewProductsGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, SQLException {
        Map<Category, ArrayList<Product>> list = new LinkedHashMap<>();

        ProductDAO productDAO = new ProductDAO();
        CategoryDAO categoryDAO = new CategoryDAO();

        List<Product> products = productDAO.getAllExistingProduct();
        List<Category> categories = categoryDAO.getAllCategories();

        categories.forEach(category -> {
            list.put(category, new ArrayList<>());
        });

        products.forEach(product -> {
            for (Map.Entry<Category, ArrayList<Product>> entry : list.entrySet()) {
                if (entry.getKey().getCategoryID() == product.getCategoryId()) {
                    list.get(entry.getKey()).add(product);
                    break;
                }
            }
        });

        request.setAttribute("list", list);

        request.getRequestDispatcher("/views/manager/product/view_product.jsp").forward(request, response);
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
        try {
            String type = request.getParameter("type");
            String search = request.getParameter("search");

            if ((type == null || type.equals("")) && (search == null || search.equals(""))) {
                viewProductsGET(request, response);
                return;
            } else if ((type == null || type.equals("")) && !search.equals("")) {
                searchProductsGET(request, response);
                return;
            }

            String productID = request.getParameter("productID");

            switch (type) {
                case "add":
                    addProductsGET(request, response);
                    break;
                case "update":
                    if (productID == null || productID.equals("")) {
                        response.sendRedirect("/NaikiStore/manager/product");
                    }

                    request.setAttribute("productID", productID);

                    updateProductsGET(request, response);
                    break;
                case "detail":
                    if (productID == null || productID.equals("")) {
                        response.sendRedirect("/NaikiStore/manager/product");
                    }

                    viewProductDetailsGET(request, response);
                    break;

            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductsManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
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
        try {
            String type = request.getParameter("type");

            if (type == null || type.equals("")) {
                response.sendError(404, "Page not found");
                return;
            }

            String productID = request.getParameter("productID");

            switch (type) {
                case "add":
                    addProductsPOST(request, response);
                    break;
                case "update":
                    updateProductsPOST(request, response);
                    break;

                case "set_status":
                    if (productID == null || productID.equals("")) {
                        response.sendRedirect("/NaikiStore/manager/product");
                    }

                    setStatusProductsPOST(request, response);
                    break;
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductsManagerServlet.class.getName()).log(Level.SEVERE, null, ex);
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
