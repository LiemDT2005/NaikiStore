/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import dao.CartItemDAO;
import dao.OrderDAO;
import dao.OrderDetailDAO;
import dao.ProductVariantDAO;
import dao.VoucherDAO;
import models.OrderWithDetails;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import models.CartItem;
import models.Customer;
import models.Order;
import models.OrderDetail;
import models.OrderDetailVM;
import models.Voucher;
import utils.PaginationUtil;
import utils.ValidationUtil;
import utils.Config;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.TimeZone;
import utils.Config;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.TimeZone;

/**
 *
 * @author Dang Thanh Liem - CE190697
 */
@WebServlet(name = "OrderServlet", urlPatterns = {"/order"})
public class OrderServlet extends HttpServlet {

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
            out.println("<title>Servlet OrderServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet OrderServlet at " + request.getContextPath() + "</h1>");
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
        Customer user = (Customer) session.getAttribute("user");
        String action = request.getParameter("action");

        // --------- View Order ---------
        if (action == null || action.isEmpty()) {
            String customerID = user.getCustomerId();
            try {
                OrderDAO orderDAO = new OrderDAO();
                OrderDetailDAO detailDAO = new OrderDetailDAO();
                ProductVariantDAO productVariantDAO = new ProductVariantDAO();
                // Đếm tổng số đơn hàng
                int totalOrders = orderDAO.countOrdersByCustomerId(customerID);
                int totalPages = PaginationUtil.getTotalPages(totalOrders, PaginationUtil.NUMBER_OF_ITEMS_PER_PAGE);

                // Trang hiện tại
                int currentPage = 1;
                String pageParam = request.getParameter("page");
                if (pageParam != null) {
                    try {
                        currentPage = Integer.parseInt(pageParam);
                        if (currentPage < 1) {
                            currentPage = 1;
                        }
                        if (currentPage > totalPages) {
                            currentPage = totalPages;
                        }
                    } catch (NumberFormatException ignored) {
                    }
                }

                int offset = PaginationUtil.getOffset(currentPage, PaginationUtil.NUMBER_OF_ITEMS_PER_PAGE);

                //Lấy danh sách đơn hàng + dữ liệu hiển thị
                List<Order> orderList = orderDAO.getOrdersByCustomerIdWithPaging(
                        customerID, offset, PaginationUtil.NUMBER_OF_ITEMS_PER_PAGE);
                if (orderList == null || orderList.isEmpty()) {
                    request.setAttribute("orders", new ArrayList<Order>());
                    request.setAttribute("currentPage", currentPage);
                    request.setAttribute("totalPages", totalPages);
                    request.getRequestDispatcher("/WEB-INF/jsp/customer/order.jsp").forward(request, response);
                    return;
                } else {

                    List<OrderWithDetails> ordersWithDetails = new ArrayList<>();

                    for (Order order : orderList) {
                        List<String> productNames = detailDAO.getProductNamesByOrderId(order.getOrderID());
                        String imageURL = productVariantDAO.getFirstProductImageByOrderId(order.getOrderID());
                        if (imageURL == null) {
                            imageURL = "default.jpg";
                        }

                        OrderWithDetails dto = new OrderWithDetails();
                        dto.setOrder(order);
                        dto.setProductNames(productNames);
                        dto.setImageURL(imageURL);

                        ordersWithDetails.add(dto);
                    }

                    // Gửi dữ liệu sang JSP
                    request.setAttribute("orders", ordersWithDetails);
                    request.setAttribute("currentPage", currentPage);
                    request.setAttribute("totalPages", totalPages);
                    request.getRequestDispatcher("/WEB-INF/jsp/customer/order.jsp").forward(request, response);
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Unable to load order list.");
                request.getRequestDispatcher("/WEB-INF/jsp/customer/order.jsp").forward(request, response);
            }
            //  ---------Checkout--------
        } else if (action.equalsIgnoreCase("checkout")) {
            String mode = request.getParameter("mode");
            ProductVariantDAO variantDAO = new ProductVariantDAO();
            CartItemDAO cartDAO = new CartItemDAO();

            try {
                // --- Nếu mode=buyNow → thêm nhanh vào cart rồi redirect sang byAll ---
                if ("buyNow".equalsIgnoreCase(mode)) {
                    int productId = Integer.parseInt(request.getParameter("productID"));
                    String size = request.getParameter("size");
                    String color = request.getParameter("color");
                    int quantity = Integer.parseInt(request.getParameter("quantity"));

                    // 1. Lấy variant ID
                    Integer variantId = variantDAO.getPVId(productId, size, color);
                    if (variantId == null) {
                        session.setAttribute("flashMessage", "This product variant is unavailable.");
                        response.sendRedirect(request.getHeader("Referer"));
                        return;
                    }

                    // 2. Check stock
                    Integer stock = variantDAO.getStockByVariantId(variantId);
                    if (stock == null || stock <= 0) {
                        session.setAttribute("flashMessage", "This product variant is out of stock.");
                        response.sendRedirect(request.getHeader("Referer"));
                        return;
                    }

                    if (quantity > stock) {
                        session.setAttribute("flashMessage", "Cannot exceed inventory (" + stock + ").");
                        response.sendRedirect(request.getHeader("Referer"));
                        return;
                    }

                    // 3. Tìm xem variant này đã có trong cart chưa
                    CartItem existingItem = cartDAO.findCartItem(user.getCustomerId(), variantId);

                    Integer cartItemId;
                    if (existingItem != null) {
                        // Buy Now = replace quantity
                        cartDAO.updateQuantity(existingItem.getCartItemID(), quantity);
                        cartItemId = existingItem.getCartItemID();
                    } else {
                        // Thêm mới
                        cartItemId = cartDAO.addToCartReturningId(user.getCustomerId(), variantId, quantity);
                        if (cartItemId == null) {
                            session.setAttribute("flashMessage", "Cannot add to cart.");
                            response.sendRedirect(request.getHeader("Referer"));
                            return;
                        }
                    }

                    // 4. Redirect sang checkout, không đụng session
                    response.sendRedirect(
                            request.getContextPath() + "/order?action=checkout&onlyCartItemId=" + cartItemId
                    );
                    return;
                }

                // --- Mặc định checkout từ giỏ ---
                String onlyId = request.getParameter("onlyCartItemId");
                if (onlyId != null && !onlyId.isBlank()) {
                    OrderDetailVM one = cartDAO.getCartItemVMByCartItemId(Integer.parseInt(onlyId));
                    List<OrderDetailVM> list = new ArrayList<>();
                    if (one != null) {
                        list.add(one);
                    }
                    if (list.isEmpty()) {
                        request.setAttribute("error", "Selected item not found.");
                    }
                    request.setAttribute("cart", list);
                    request.setAttribute("onlyCartItemId", onlyId);
                } else {
                    List<OrderDetailVM> list = cartDAO.getCartAsOrderDetailVM(user.getCustomerId());
                    if (list == null || list.isEmpty()) {
                        request.setAttribute("error", "Your cart is empty.");
                    }
                    request.setAttribute("cart", list);
                }

                request.getRequestDispatcher("/WEB-INF/jsp/customer/checkout.jsp").forward(request, response);

            } catch (Exception e) {
                e.printStackTrace();
                response.sendError(500, "Cannot load checkout page.");
            }
        } else if (action.equalsIgnoreCase("success")) {
            String orderIdStr = request.getParameter("orderId");
            if (orderIdStr == null) {
                response.sendRedirect(request.getContextPath() + "/order"); // fallback
                return;
            }

            int orderId = Integer.parseInt(orderIdStr);

            // load nhẹ thông tin đơn hiển thị
            OrderDAO orderDAO = new OrderDAO();
            Order order = orderDAO.getOrderById(orderId, user.getCustomerId());
            request.setAttribute("order", order);
            request.setAttribute("orderId", orderId);

            request.getRequestDispatcher("/WEB-INF/jsp/customer/order-success.jsp")
                    .forward(request, response);
            return;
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
        HttpSession session = request.getSession();
        Customer user = (Customer) session.getAttribute("user");
        String action = request.getParameter("action");

        // ===== CHECKOUT =====
        if (action.equalsIgnoreCase("checkout")) {
            try {
                String address = request.getParameter("address");
                String phone = request.getParameter("phone");
                String voucherCode = request.getParameter("voucher");
                String paymentMethod = request.getParameter("paymentMethod");

                if (ValidationUtil.isValidVNPhone(phone).equals("phone")) {
                    session.setAttribute("flashMessage", "Invalid phone number.");
                    response.sendRedirect(request.getHeader("Referer"));
                    return;
                }

                if (ValidationUtil.isValidAddress(address).equals("address")) {
                    session.setAttribute("flashMessage", "Invalid address.");
                    response.sendRedirect(request.getHeader("Referer"));
                    return;
                }

                ProductVariantDAO variantDAO = new ProductVariantDAO();
                CartItemDAO cartDAO = new CartItemDAO();
                OrderDAO orderDAO = new OrderDAO();
                OrderDetailDAO detailDAO = new OrderDetailDAO();
                VoucherDAO voucherDAO = new VoucherDAO();

                String onlyCartItemIdParam = request.getParameter("onlyCartItemId");
                List<OrderDetailVM> items = new ArrayList<>();

                if (onlyCartItemIdParam != null && !onlyCartItemIdParam.isBlank()) {
                    int onlyCartItemId = Integer.parseInt(onlyCartItemIdParam);
                    OrderDetailVM vm = cartDAO.getCartItemVMByCartItemId(onlyCartItemId);
                    if (vm == null) {
                        session.setAttribute("flashMessage", "Selected item not found.");
                        response.sendRedirect(request.getHeader("Referer"));
                        return;
                    }
                    items.add(vm);
                } else {
                    items = cartDAO.getCartAsOrderDetailVM(user.getCustomerId());
                    if (items == null || items.isEmpty()) {
                        session.setAttribute("flashMessage", "Your cart is empty.");
                        response.sendRedirect(request.getContextPath() + "/cart");
                        return;
                    }
                }

                BigDecimal subtotal = BigDecimal.ZERO;
                for (OrderDetailVM it : items) {
                    Integer stock = variantDAO.getStockByVariantId(it.getProductVariantId());
                    if (stock == null || stock < it.getQuantity()) {
                        session.setAttribute("flashMessage", "Insufficient inventory for " + it.getProductName());
                        response.sendRedirect(request.getHeader("Referer"));
                        return;
                    }
                    subtotal = subtotal.add(it.getSubtotal());
                }

                BigDecimal discount = BigDecimal.ZERO;
                Integer voucherId = null;
                if (voucherCode != null && !voucherCode.isBlank()) {
                    Voucher v = voucherDAO.findActiveByCode(voucherCode.trim());
                    if (v == null) {
                        session.setAttribute("flashMessage", "Voucher not found.");
                        response.sendRedirect(request.getHeader("Referer"));
                        return;
                    }
                    if (v.getMinOrderValue() == null || subtotal.compareTo(v.getMinOrderValue()) >= 0) {
                        BigDecimal byPercent = subtotal.multiply(v.getDiscountPercentage())
                                .divide(new BigDecimal("100"), 2, java.math.RoundingMode.HALF_UP);
                        BigDecimal cap = (v.getMaxReducing() != null) ? v.getMaxReducing() : byPercent;
                        discount = byPercent.min(cap);
                        voucherId = v.getVoucherID();
                        voucherDAO.increaseUsageCount(voucherId, 1);
                    } else {
                        session.setAttribute("flashMessage", "Order total below voucher minimum.");
                        response.sendRedirect(request.getHeader("Referer"));
                        return;
                    }
                }

                BigDecimal total = subtotal.subtract(discount).max(BigDecimal.ZERO);

                // Tạo đơn hàng
                Order order = new Order();
                order.setCustomerID(user.getCustomerId());
                order.setVoucherID(voucherId);
                order.setAddress(address);
                order.setPhone(phone);
                order.setTotalPrice(total);

                // Xử lý theo phương thức thanh toán
                if ("vnpay".equalsIgnoreCase(paymentMethod)) {
                    // === THANH TOÁN VNPAY ===
                    order.setStatus("pending");
                    order.setPaymentMethod("bank transfer");

                    // Insert order trước
                    int orderId = orderDAO.insertOrder(order);
                    if (orderId <= 0) {
                        session.setAttribute("flashMessage", "Cannot create order. Please try again.");
                        response.sendRedirect(request.getHeader("Referer"));
                        return;
                    }

                    // Insert order details
                    for (OrderDetailVM it : items) {
                        detailDAO.insertDetail(orderId, it.getProductVariantId(), it.getPrice(), it.getQuantity());
                        variantDAO.decreaseStock(it.getProductVariantId(), it.getQuantity());
                    }

                    // Xoá giỏ hàng
                    if (onlyCartItemIdParam != null && !onlyCartItemIdParam.isBlank()) {
                        try {
                            int itemId = Integer.parseInt(onlyCartItemIdParam);
                            cartDAO.deleteCartById(itemId);
                            // Xóa session buyNowCartItemId nếu đây là Buy Now item
                            session.removeAttribute("buyNowCartItemId");
                        } catch (NumberFormatException ignored) {
                        }
                    } else {
                        cartDAO.clearItems(user.getCustomerId());
                        // Xóa session buyNowCartItemId khi clear toàn bộ cart
                        session.removeAttribute("buyNowCartItemId");
                    }

                    // Tạo URL thanh toán VNPay
                    String vnp_Version = "2.1.0";
                    String vnp_Command = "pay";
                    String orderType = "other";
                    long amount = total.multiply(BigDecimal.valueOf(100)).longValue();
                    String bankCode = "NCB";

                    String vnp_TxnRef = String.valueOf(orderId); // Sử dụng OrderID làm transaction reference
                    String vnp_IpAddr = Config.getIpAddress(request);
                    String vnp_TmnCode = Config.vnp_TmnCode;

                    Map<String, String> vnp_Params = new HashMap<>();
                    vnp_Params.put("vnp_Version", vnp_Version);
                    vnp_Params.put("vnp_Command", vnp_Command);
                    vnp_Params.put("vnp_TmnCode", vnp_TmnCode);
                    vnp_Params.put("vnp_Amount", String.valueOf(amount));
                    vnp_Params.put("vnp_CurrCode", "VND");
                    vnp_Params.put("vnp_BankCode", bankCode);
                    vnp_Params.put("vnp_TxnRef", vnp_TxnRef);
                    vnp_Params.put("vnp_OrderInfo", "Thanh toan don hang #" + orderId);
                    vnp_Params.put("vnp_OrderType", orderType);
                    vnp_Params.put("vnp_Locale", "vn");

                    String returnURL = Config.vnp_ReturnUrl + "?orderId=" + orderId;
                    vnp_Params.put("vnp_ReturnUrl", returnURL);
                    vnp_Params.put("vnp_IpAddr", vnp_IpAddr);

                    Calendar cld = Calendar.getInstance(TimeZone.getTimeZone("Etc/GMT+7"));
                    SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
                    String vnp_CreateDate = formatter.format(cld.getTime());
                    vnp_Params.put("vnp_CreateDate", vnp_CreateDate);

                    cld.add(Calendar.MINUTE, 15);
                    String vnp_ExpireDate = formatter.format(cld.getTime());
                    vnp_Params.put("vnp_ExpireDate", vnp_ExpireDate);

                    List fieldNames = new ArrayList(vnp_Params.keySet());
                    Collections.sort(fieldNames);
                    StringBuilder hashData = new StringBuilder();
                    StringBuilder query = new StringBuilder();
                    Iterator itr = fieldNames.iterator();
                    while (itr.hasNext()) {
                        String fieldName = (String) itr.next();
                        String fieldValue = (String) vnp_Params.get(fieldName);
                        if ((fieldValue != null) && (fieldValue.length() > 0)) {
                            hashData.append(fieldName);
                            hashData.append('=');
                            hashData.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));
                            query.append(URLEncoder.encode(fieldName, StandardCharsets.US_ASCII.toString()));
                            query.append('=');
                            query.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));
                            if (itr.hasNext()) {
                                query.append('&');
                                hashData.append('&');
                            }
                        }
                    }
                    String queryUrl = query.toString();
                    String vnp_SecureHash = Config.hmacSHA512(Config.secretKey, hashData.toString());
                    queryUrl += "&vnp_SecureHash=" + vnp_SecureHash;
                    String paymentUrl = Config.vnp_PayUrl + "?" + queryUrl;

                    response.sendRedirect(paymentUrl);
                    return;

                } else {
                    // === THANH TOÁN COD ===
                    order.setStatus("waiting");
                    order.setPaymentMethod("cash");

                    int orderId = orderDAO.insertOrder(order);
                    if (orderId <= 0) {
                        session.setAttribute("flashMessage", "Cannot create order. Please try again.");
                        response.sendRedirect(request.getHeader("Referer"));
                        return;
                    }

                    for (OrderDetailVM it : items) {
                        detailDAO.insertDetail(orderId, it.getProductVariantId(), it.getPrice(), it.getQuantity());
                        variantDAO.decreaseStock(it.getProductVariantId(), it.getQuantity());
                    }

                    // Xoá giỏ theo mode
                    if (onlyCartItemIdParam != null && !onlyCartItemIdParam.isBlank()) {
                        try {
                            int itemId = Integer.parseInt(onlyCartItemIdParam);
                            cartDAO.deleteCartById(itemId);
                        } catch (NumberFormatException ignored) {
                        }
                    } else {
                        cartDAO.clearItems(user.getCustomerId());
                    }

                    response.sendRedirect(request.getContextPath() + "/order?action=success&orderId=" + orderId);
                }

            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("flashMessage", "Checkout failed.");
                response.sendRedirect(request.getContextPath() + "/cart");
            }
        } // ====== CANCEL ORDER======
        else if (action.equalsIgnoreCase("cancelOrder")) {
            String orderIdStr = request.getParameter("orderID");
            if (orderIdStr == null || orderIdStr.isBlank()) {
                session.setAttribute("flashMessage", "Order ID is missing.");
                response.sendRedirect(request.getHeader("Referer"));
                return;
            }

            int orderId;
            try {
                orderId = Integer.parseInt(orderIdStr);
            } catch (NumberFormatException e) {
                session.setAttribute("flashMessage", "Invalid Order ID.");
                response.sendRedirect(request.getHeader("Referer"));
                return;
            }

            OrderDAO orderDAO = new OrderDAO();
            OrderDetailDAO detailDAO = new OrderDetailDAO();
            ProductVariantDAO variantDAO = new ProductVariantDAO();
            VoucherDAO voucherDAO = new VoucherDAO();

            //Logic
            Order order = orderDAO.getOrderById(orderId, user.getCustomerId());
            if (order == null) {
                session.setAttribute("flashMessage", "Order not found or not yours.");
                response.sendRedirect(request.getHeader("Referer"));
            }

            //Lay chi tiet de tang inventoy
            List<OrderDetail> list = detailDAO.getVariantAndQtyForUpdate(orderId);
            for (OrderDetail item : list) {
                variantDAO.increaseStock(item.getProductVariantID(), item.getQuantity());
            }

            //Giam luot sdung voucher
            if (order.getVoucherID() != null) {
                voucherDAO.decreaseUsageCount(order.getVoucherID(), 1);
            }

            orderDAO.updateStatus(orderId, "cancelled");

            session.setAttribute("successMessage", "Order was cancelled successfully.");
            response.sendRedirect(request.getContextPath() + "/orderDetail?orderID=" + orderId);
            return;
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
