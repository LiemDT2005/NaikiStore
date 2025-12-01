/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dao.CategoryDAO;
import dao.FeedbackDAO;
import dao.ImageDAO;
import dao.ProductDAO;
import dao.ProductVariantDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import models.Category;
import models.Feedback;
import models.Product;
import utils.PaginationUtil;

/**
 *
 * @author Admin
 */
@WebServlet(name = "Product", urlPatterns = {"/product"})
public class ProductServlet extends HttpServlet {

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
            out.println("<title>Servlet Product</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet Product at " + request.getContextPath() + "</h1>");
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
        try {
            HttpSession session = request.getSession();
            String view = request.getParameter("view");
            ProductDAO productDAO = new ProductDAO();
            FeedbackDAO feedbackDAO = new FeedbackDAO();
            ImageDAO imageDAO = new ImageDAO();
            if (view == null || view.isEmpty()) {
                ProductDAO pDAO = new ProductDAO();
                FeedbackDAO fDAO = new FeedbackDAO();
                List<Product> listBestSeller = pDAO.getBestSeller();

                if (!listBestSeller.isEmpty()) {
                    request.setAttribute("listBestSeller", listBestSeller);
                }

                HashMap<Integer, Double> starAVGMapBestSeller = new HashMap<>();
                List<Integer> listBestID = new ArrayList<>();
                for (Product p : listBestSeller) {
                    double starAVG = 0;
                    double avg = fDAO.productsFeedbackStarAVG(p.getProductId());
                    if (!Double.isNaN(avg)) {
                        starAVG = avg;
                    }
                    starAVGMapBestSeller.put(p.getProductId(), starAVG);
                    listBestID.add(p.getProductId());
                }
                System.out.println(listBestID);
                request.setAttribute("starAVGMap", starAVGMapBestSeller);
                session.setAttribute("listBestID", listBestID);
                request.getRequestDispatcher("/views/bestseller.jsp").include(request, response);
            } else if ("detail".equalsIgnoreCase(view)) {

                ProductVariantDAO pvDAO = new ProductVariantDAO();

                int productId = Integer.parseInt(request.getParameter("productId"));
                request.setAttribute("productId", productId);

                Product product = productDAO.getProductById(productId);
                if (product == null) {
                    response.sendRedirect(request.getContextPath() + "/product?view=list");
                } else {
                    double starAVG = 0;
                    double avg = feedbackDAO.productsFeedbackStarAVG(productId);
                    if (!Double.isNaN(avg)) {
                        starAVG = avg;
                    }
                    String filterRating = request.getParameter("rating");

                    HashMap<String, List<String>> attributeProduct = new HashMap<>();
                    List<Feedback> listReview;
                    if (filterRating == null || filterRating.isEmpty()) {
                        listReview = feedbackDAO.listReview(productId);
                    } else {
                        listReview = feedbackDAO.listReviewByFilterRating(productId, Integer.parseInt(filterRating));
                    }
                    request.setAttribute("totalReviews", listReview.size());
                    request.setAttribute("listReview", listReview);
                    attributeProduct.put("listSize", productDAO.getAllSizeByProductId(productId));
                    attributeProduct.put("listColor", productDAO.getAllColorByProductId(productId));
                    attributeProduct.put("listImage", imageDAO.getAllImageByProductId(productId));
                    request.setAttribute("attributeProduct", attributeProduct);
                    request.setAttribute("starAVG", starAVG);
                    request.setAttribute("product", product);

                    // ===== nhận lựa chọn từ người dùng (nếu có) =====
                    String selectedSize = request.getParameter("size");
                    String selectedColor = request.getParameter("color");

                    // ===== tính tồn kho nếu chọn đủ size + color =====
                    Integer stock = null; // null => chưa chọn đủ 
                    if (selectedSize != null && !selectedSize.isBlank()
                            && selectedColor != null && !selectedColor.isBlank()) {
                        stock = pvDAO.getInventoryByAttr(productId, selectedSize, selectedColor);
                    }

                    // ===== set attributes cho JSP =====
                    request.setAttribute("selectedSize", selectedSize);
                    request.setAttribute("selectedColor", selectedColor);
                    request.setAttribute("stock", stock);

                    request.getRequestDispatcher("WEB-INF/jsp/customer/information-of-product.jsp").include(request, response);
                }
                //List product
            } else if ("list".equalsIgnoreCase(view)) {
                CategoryDAO categoryDAO = new CategoryDAO();
                FeedbackDAO fDAO = new FeedbackDAO();
                List<Product> listProduct;

                // --- Nhận tham số lọc từ request ---
                String keyword = request.getParameter("keyword");
                String categoryParam = request.getParameter("category");
                String minPriceStr = request.getParameter("minPrice");
                String maxPriceStr = request.getParameter("maxPrice");
                String rateParam = request.getParameter("rate");
                String pageParam = request.getParameter("page");

                Integer rate = null;
                if (rateParam != null && !rateParam.isEmpty()) {
                    try {
                        rate = Integer.parseInt(rateParam);
                    } catch (NumberFormatException e) {
                        rate = null;
                    }
                }

                //Parde filter price
                Double minPrice = null;
                Double maxPrice = null;
                String priceError = null;

                try {
                    if (minPriceStr != null && !minPriceStr.isEmpty()) {
                        minPrice = Double.parseDouble(minPriceStr);
                    }
                    if (maxPriceStr != null && !maxPriceStr.isEmpty()) {
                        maxPrice = Double.parseDouble(maxPriceStr);
                    }
                } catch (NumberFormatException e) {
                    // nhập không phải số -> bỏ filter giá
                    minPrice = null;
                    maxPrice = null;
                    priceError = "Price must be a number.";
                }

                if (minPrice != null && minPrice < 0) {
                    priceError = "Minimum price cannot be negative.";
                    minPrice = null; // bỏ filter min nếu sai
                }
                if (maxPrice != null && maxPrice < 0) {
                    priceError = "Maximum price cannot be negative.";
                    maxPrice = null; // bỏ filter max nếu sai
                }

                if (minPrice != null && maxPrice != null && minPrice > maxPrice) {
                    priceError = "Minimum price must be less than or equal to maximum price.";
                    // tuỳ bạn: hoặc đổi chỗ, hoặc bỏ filter. Ở đây mình bỏ filter cho safe:
                    minPrice = null;
                    maxPrice = null;
                }

                if (priceError != null) {
                    request.setAttribute("priceError", priceError);
                }

                // --- Phân trang ---
                int currentPage = 1;
                if (pageParam != null && !pageParam.isEmpty()) {
                    try {
                        currentPage = Math.max(1, Integer.parseInt(pageParam));
                    } catch (NumberFormatException e) {
                        currentPage = 1;
                    }
                }

                int offset = PaginationUtil.getOffset(currentPage, PaginationUtil.NUMBER_OF_ITEMS_PER_PAGE);

                // --- Lấy tổng số sản phẩm theo filter ---
                int totalItems = productDAO.countFilteredProducts(categoryParam, keyword, rate, minPrice, maxPrice);
                int totalPages = PaginationUtil.getTotalPages(totalItems);

                // --- Lấy danh sách sản phẩm theo filter + phân trang ---
                listProduct = productDAO.getFilteredProducts(categoryParam, keyword, rate, minPrice, maxPrice, offset, PaginationUtil.NUMBER_OF_ITEMS_PER_PAGE);

                // --- Lấy danh sách category ---
                ArrayList<Category> categoryList = new ArrayList<>();
                try {
                    categoryList = categoryDAO.getAllCategories();
                } catch (SQLException ex) {
                    Logger.getLogger(ProductServlet.class.getName()).log(Level.SEVERE, null, ex);
                }
                List<Integer> listBestID = (List<Integer>) session.getAttribute("listBestID");
                for (Product p : listProduct) {
                    if (listBestID.contains(p.getProductId())) {
                        p.setIsBestSeller(true);
                    }
                }

                HashMap<Integer, Double> starAVGMap = new HashMap<>();
                HashMap<Integer, Integer> soldQuantityMap = new HashMap<>();
                for (Product p : listProduct) {
                    double starAVG = 0;
                    double avg = feedbackDAO.productsFeedbackStarAVG(p.getProductId());
                    if (!Double.isNaN(avg)) {
                        starAVG = avg;
                    }
                    starAVGMap.put(p.getProductId(), starAVG);
                    int soldQuantity = productDAO.getSoldQuantity(p.getProductId());
                    soldQuantityMap.put(p.getProductId(), soldQuantity);
                }

                //Gửi dữ liệu sang JSP
                request.setAttribute("listProduct", listProduct);
                request.setAttribute("categoryList", categoryList);
                request.setAttribute("currentPage", currentPage);
                request.setAttribute("totalPages", totalPages);
                request.setAttribute("starAVGMap", starAVGMap);
                request.setAttribute("soldQuantityMap", soldQuantityMap);

                // Giữ lại filter cho JSP
                request.setAttribute("selectedCategory", categoryParam);
                request.setAttribute("selectedRate", rate);
                request.setAttribute("keyword", keyword);
                request.setAttribute("minPrice", minPriceStr);
                request.setAttribute("maxPrice", maxPriceStr);

                request.getRequestDispatcher("/views/viewProducts.jsp").forward(request, response);
            } else if (view.equalsIgnoreCase("hint-size")) {
                request.getRequestDispatcher("/views/how-to-choose-your-size.jsp").forward(request, response);
            } else if (view.equalsIgnoreCase("getStock")) {
                // API endpoint để lấy stock qua AJAX trả về JSon
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");

                try {
                    String productIdParam = request.getParameter("productId");
                    String size = request.getParameter("size");
                    String color = request.getParameter("color");

                    PrintWriter out = response.getWriter();

                    if (productIdParam == null || size == null || color == null
                            || productIdParam.isEmpty() || size.isEmpty() || color.isEmpty()) {
                        out.print("{\"stock\": null, \"message\": \"Please select both size and color\"}");
                        return;
                    }

                    int productId = Integer.parseInt(productIdParam);
                    ProductVariantDAO pvDAO = new ProductVariantDAO();
                    Integer stock = pvDAO.getInventoryByAttr(productId, size, color);

                    if (stock == null) {
                        out.print("{\"stock\": null, \"message\": \"This variant does not exist or has been discontinued\"}");
                    } else {
                        out.print("{\"stock\": " + stock + ", \"message\": \"\"}");
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                    PrintWriter out = response.getWriter();
                    out.print("{\"stock\": null, \"message\": \"Error retrieving stock\"}");
                }
                return;
            }

        } catch (ServletException | IOException | NumberFormatException e) {
            e.printStackTrace();
            request.getRequestDispatcher("/views/home.jsp").forward(request, response);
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
