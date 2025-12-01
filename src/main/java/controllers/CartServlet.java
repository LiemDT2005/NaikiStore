/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dao.CartItemDAO;
import dao.ProductVariantDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;
import models.CartItem;
import models.Customer;

/**
 * CartServlet - Quản lý hiển thị & thao tác giỏ hàng Dang Thanh Liem - CE190697
 */
@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Customer user = (Customer) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String customerID = user.getCustomerId();
        CartItemDAO cartDAO = new CartItemDAO();

        try {
            List<CartItem> listCartItems = cartDAO.getAllCartByCustomerId(customerID);
            request.setAttribute("listCartItems", listCartItems);

            if (!listCartItems.isEmpty()) {
                BigDecimal total = cartDAO.getTotalByCustomerId(customerID);
                request.setAttribute("total", total);
            } else {
                session.setAttribute("flashMessage", "Cart is empty!");
            }

            int cartCount = cartDAO.getCartItemCountByCustomerId(customerID);
            session.setAttribute("cartCount", cartCount);

            request.getRequestDispatcher("/WEB-INF/jsp/customer/cart.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error loading cart data", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Customer user = (Customer) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String customerID = user.getCustomerId();
        String productStr = request.getParameter("productID");
        String action = request.getParameter("action");
        System.out.println("🧩 CartServlet nhận action = " + action);
        CartItemDAO cartDAO = new CartItemDAO();
        ProductVariantDAO productVRDAO = new ProductVariantDAO();
        String message = null;
        int rowsAffected = 0;

        try {
            switch (action) {
                case "increase": {
                    int cartId = Integer.parseInt(request.getParameter("cartId"));
                    int currentQty = Integer.parseInt(request.getParameter("quantity"));
                    System.out.println("🧩 cartId=" + cartId + ", quantity=" + currentQty);
                    CartItem cartItem = cartDAO.findCartItemByCartId(cartId);
                    System.out.println("🧩 findCartItem -> " + cartItem);
                    if (cartItem == null) {
                        break;
                    }

                    int variantId = cartItem.getProductVariantID();
                    int stock = productVRDAO.getStockByVariantId(variantId);

                    if (currentQty + 1 > stock) {
                        session.setAttribute("flashMessage", "Cannot exceed stock (" + stock + ")!");
                        break;
                    }

                    rowsAffected = cartDAO.updateQuantity(cartId, currentQty + 1);
                    break;
                }

                case "decrease": {
                    int cartId = Integer.parseInt(request.getParameter("cartId"));
                    int currentQty = Integer.parseInt(request.getParameter("quantity"));

                    if (currentQty > 1) {
                        rowsAffected = cartDAO.updateQuantity(cartId, currentQty - 1);
                    } else {
                        rowsAffected = cartDAO.deleteCartById(cartId);
                    }
                    break;
                }

                case "updateQuantity": {
                    int cartId = Integer.parseInt(request.getParameter("cartId"));
                    String newQtyStr = request.getParameter("quantity");
                    CartItem cartItem = cartDAO.findCartItemByCartId(cartId);
                    if (cartItem == null) {
                        break;
                    }

                    int newQty;
                    String regex = "^\\d+$";  // integer (hỗ trợ số âm)
                    if (!newQtyStr.matches(regex)) {
                        session.setAttribute("flashMessage", "Quantity must be a integer!");
                        response.sendRedirect(request.getContextPath() + "/cart");
                        return;
                    } else {
                        newQty = Integer.parseInt(newQtyStr);
                    }

                    int variantId = cartItem.getProductVariantID();
                    int stock = productVRDAO.getStockByVariantId(variantId);

                    if (newQty <= 0) {
                        rowsAffected = cartDAO.deleteCartById(cartId);
                    } else if (newQty > stock) {
                        session.setAttribute("flashMessage", "Cannot exceed stock (" + stock + ")!");
                    } else {
                        rowsAffected = cartDAO.updateQuantity(cartId, newQty);
                    }
                    break;
                }

                case "delete": {
                    int cartId = Integer.parseInt(request.getParameter("cartId"));
                    rowsAffected = cartDAO.deleteCartById(cartId);
                    break;
                }

                case "add": {
                    String size = request.getParameter("size");
                    String color = request.getParameter("color");
                    String qtyStr = request.getParameter("quantity");

                    String regex = "^-?\\d+$";  // integer (hỗ trợ số âm)

                    if (productStr == null || productStr.isEmpty()) {
                        message = "Missing product information!";
                        break;
                    }

                    int productID = Integer.parseInt(productStr);
                    int quantityAdd;
                    if (!qtyStr.matches(regex)) {
                        session.setAttribute("status", "error");
                        session.setAttribute("message", "Quantity must be a positive integer!");
                        response.sendRedirect(request.getContextPath() + "/product?view=detail&productId=" + productID);
                        return;
                    } else {
                        quantityAdd = Integer.parseInt(qtyStr);
                    }

                    int productVariantID = productVRDAO.getPVId(productID, size, color);

                    if (productVariantID <= 0) {
                        session.setAttribute("status", "error");
                        session.setAttribute("message", "Invalid product variant!");
                        response.sendRedirect(request.getContextPath() + "/product?view=detail&productId=" + productID);
                        return;
                    }

                    CartItem cartItem = cartDAO.findCartItem(customerID, productVariantID);
                    int quantityInCart = (cartItem != null) ? cartItem.getQuantity() : 0;
                    int stock = productVRDAO.getStockByVariantId(productVariantID);

                    if ((quantityAdd + quantityInCart) > stock) {
                        session.setAttribute("status", "error");
                        session.setAttribute("message", "Cannot exceed stock (" + stock + ")!");
                        response.sendRedirect(request.getContextPath() + "/product?view=detail&productId=" + productID);
                        return;
                    }

                    rowsAffected = cartDAO.addToCart(customerID, productVariantID, quantityAdd);
                    if (rowsAffected > 0) {
                        int cartCount = cartDAO.getCartItemCountByCustomerId(customerID);
                        session.setAttribute("status", "successful");
                        session.setAttribute("message", "Product added to cart successfully!");
                        session.setAttribute("cartCount", cartCount);
                    } else {
                        session.setAttribute("message", "Failed to add product to cart.");
                    }
                    session.setAttribute("typePopup", "AddToCart");
                    response.sendRedirect(request.getContextPath() + "/product?view=detail&productId=" + productID);
                    return;
                }

                default:
                    message = "Invalid action!";
                    break;
            }

            // Cập nhật lại số lượng giỏ hàng trên icon
            int cartCount = cartDAO.getCartItemCountByCustomerId(customerID);
            session.setAttribute("cartCount", cartCount);

            if (message != null && session.getAttribute("status") == null) {
                session.setAttribute("status", "successful");
                session.setAttribute("message", message);
            }

            response.sendRedirect(request.getContextPath() + "/cart");

        } catch (SQLException e) {
            throw new ServletException("Database error while updating cart", e);
        } catch (NumberFormatException e) {
            throw new ServletException("Invalid quantity format", e);
        }
    }

    @Override
    public String getServletInfo() {
        return "CartServlet - manage user's shopping cart";
    }
}
