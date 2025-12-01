package controllers;

import dao.VoucherDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Voucher;

import java.io.IOException;
import java.sql.Date;
import java.util.List;
import java.util.Map;
import java.util.LinkedHashMap;
import java.math.BigDecimal;
/**
 *
 * @author Tran Gia Dat - CE190694
 */
@WebServlet(name = "VoucherServlet", urlPatterns = {
        "/myvouchers",
        "/voucherdetail",
        "/managevouchers",
        "/managevoucherdetail",
        "/addvoucher",
        "/updatevoucher",
        "/deletevoucher"
})
public class VoucherServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/myvouchers":
                handleCustomerList(req, resp);
                break;
            case "/voucherdetail":
                handleCustomerDetail(req, resp);
                break;
            case "/managevouchers":
                handleAdminList(req, resp);
                break;
            case "/managevoucherdetail":
                handleAdminDetail(req, resp);
                break;
            case "/addvoucher":
                showAddForm(req, resp);
                break;
            case "/updatevoucher":
                showUpdateForm(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        switch (path) {
            case "/addvoucher":
                handleAdd(req, resp);
                break;
            case "/updatevoucher":
                handleUpdate(req, resp);
                break;
            case "/deletevoucher":
                handleDelete(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
        }
    }

    private void handleCustomerList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        VoucherDAO dao = new VoucherDAO();
        List<Voucher> all = dao.getAllAvailableVouchers();
        int total = all != null ? all.size() : 0;

        int pageSize = parseIntParam(req.getParameter("pageSize"), 10);
        if (!(pageSize == 10 || pageSize == 20 || pageSize == 50)) {
            pageSize = 10; // enforce allowed values
        }
        if (pageSize <= 0) pageSize = 10;

        int totalPages = total == 0 ? 0 : (total + pageSize - 1) / pageSize;

        int page = parseIntParam(req.getParameter("page"), 1);
        if (page < 1) page = 1;
        if (totalPages > 0 && page > totalPages) page = totalPages;

        int startIndex = (page - 1) * pageSize;
        int endExclusive = Math.min(startIndex + pageSize, total);

        List<Voucher> pageList;
        if (startIndex >= total || startIndex < 0) {
            pageList = java.util.Collections.emptyList();
            startIndex = 0;
            endExclusive = 0;
        } else {
            pageList = all.subList(startIndex, endExclusive);
        }

        req.setAttribute("voucherList", pageList); // only current page
        req.setAttribute("total", total);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("page", page);
        req.setAttribute("pageSize", pageSize);
        req.setAttribute("startIndex", startIndex); // zero-based
        req.setAttribute("endIndex", endExclusive); // exclusive end

        req.getRequestDispatcher("/WEB-INF/jsp/customer/myVouchers.jsp").forward(req, resp);
    }

    private void handleCustomerDetail(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        Voucher voucher = null;
        if (idParam != null) {
            try {
                int id = Integer.parseInt(idParam);
                VoucherDAO dao = new VoucherDAO();
                voucher = dao.getVoucherById(id);
            } catch (NumberFormatException ignored) {}
        }
        req.setAttribute("voucher", voucher);
        req.getRequestDispatcher("/WEB-INF/jsp/customer/voucherDetail.jsp").forward(req, resp);
    }

    private void handleAdminList(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String status = req.getParameter("status");
        String sortBy = req.getParameter("sortBy");
        VoucherDAO dao = new VoucherDAO();
        List<Voucher> vouchers = dao.getAllVouchersForManager(keyword, status, sortBy);
        req.setAttribute("voucherList", vouchers);
        req.setAttribute("keyword", keyword);
        req.setAttribute("status", status);
        req.setAttribute("sortBy", sortBy);
        req.getRequestDispatcher("/WEB-INF/jsp/admin/voucherManagement.jsp").forward(req, resp);
    }

    private void handleAdminDetail(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idRaw = req.getParameter("id");
        Voucher voucher = null;
        if (idRaw != null) {
            try {
                int id = Integer.parseInt(idRaw);
                VoucherDAO dao = new VoucherDAO();
                voucher = dao.getVoucherById(id);
            } catch (Exception ignored) {}
        }
        req.setAttribute("voucher", voucher);
        req.getRequestDispatcher("/WEB-INF/jsp/admin/voucherDetail.jsp").forward(req, resp);
    }

    private void showAddForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/jsp/admin/addVoucher.jsp").forward(req, resp);
    }

    private void handleAdd(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.removeAttribute("errors");
            session.removeAttribute("error");
            session.removeAttribute("submitted");
        }
        String name = req.getParameter("name");
        String code = firstNonBlank(req.getParameter("code"), req.getParameter("voucherCode"), req.getParameter("voucher_code"));
        String description = req.getParameter("description");
        String discountStr = req.getParameter("discountPercentage");
        String maxReducingStr = req.getParameter("maxReducing");
        String minOrderStr = req.getParameter("minOrderValue");
        String startDateStr = req.getParameter("startDate");
        String expiryDateStr = req.getParameter("expiryDate");
        String quantityStr = req.getParameter("quantity");
        String maxUsagePerUserStr = req.getParameter("maxUsagePerUser");
        String activeStr = firstNonBlank(req.getParameter("isActive"), req.getParameter("active"));

        Map<String, String> errors = new LinkedHashMap<>();

        // Normalize code to uppercase first
        String normalizedCode = code != null ? code.trim().toUpperCase() : null;

        if (name == null || name.trim().isEmpty()) errors.put("name", "Voucher name is required.");
        if (code == null || code.trim().isEmpty()) {
            errors.put("code", "Voucher code is required.");
        } else {
            // Validate code format: only uppercase letters and numbers, 4-20 characters
            String codePattern = "^[A-Z0-9]{4,20}$";
            if (!normalizedCode.matches(codePattern)) {
                errors.put("code", "Voucher code must be 4-20 characters, only uppercase letters and numbers (e.g., SAVE2025)");
                System.out.println("DEBUG: Code format validation failed for: '" + normalizedCode + "'");
            }
        }

        BigDecimal discount = parsePercent(discountStr, errors);
        BigDecimal maxReducing = parseNonNegativeDecimal(maxReducingStr, "maxReducing", errors);
        BigDecimal minOrderValue = parseNonNegativeDecimal(minOrderStr, "minOrderValue", errors);
        Date startDate = parseDate(startDateStr, "startDate", errors);
        Date expiryDate = parseDate(expiryDateStr, "expiryDate", errors);
        if (startDate != null && expiryDate != null && startDate.after(expiryDate)) {
            errors.put("expiryDate", "Expiry date must be on or after start date.");
        }
        Integer quantity = parseMinInt(quantityStr, 1, "quantity", errors);
        Integer maxUsagePerUser = parseMinInt(maxUsagePerUserStr, 1, "maxUsagePerUser", errors);
        boolean isActive = isTrue(activeStr);

        VoucherDAO dao = new VoucherDAO();
        // Only check for duplicates if code format is valid (no format error in errors map)
        if (normalizedCode != null && !errors.containsKey("code")) {
            if (dao.isCodeExists(normalizedCode)) {
                errors.put("code", "Voucher code already exists. Please choose a different code.");
                System.out.println("DEBUG: Code already exists: " + normalizedCode);
            } else {
                System.out.println("DEBUG: Code is available: " + normalizedCode);
            }
        }

        if (!errors.isEmpty()) {
            // Preserve the normalized code for display
            req.setAttribute("normalizedCode", normalizedCode);
            req.setAttribute("errors", errors);
            req.setAttribute("error", "Please correct the highlighted fields.");
            req.setAttribute("submitted", true);
            System.out.println("DEBUG: Validation failed. Errors: " + errors);
            req.getRequestDispatcher("/WEB-INF/jsp/admin/addVoucher.jsp").forward(req, resp);
            return;
        }

        System.out.println("DEBUG: All validation passed. Adding voucher with code: " + normalizedCode);

        System.out.println("DEBUG: All validation passed. Adding voucher with code: " + normalizedCode);

        Voucher v = new Voucher();
        v.setName(name != null ? name.trim() : null);
        v.setCode(normalizedCode); // Use normalized uppercase code
        v.setDescription(description != null ? description.trim() : null);
        if (discount != null) v.setDiscountPercentage(discount);
        if (maxReducing != null) v.setMaxReducing(maxReducing);
        if (minOrderValue != null) v.setMinOrderValue(minOrderValue);
        if (startDate != null) v.setStartDate(startDate);
        if (expiryDate != null) v.setExpiryDate(expiryDate);
        v.setQuantity(quantity != null ? quantity : 0);
        v.setMaxUsagePerUser(maxUsagePerUser);
        v.setActive(isActive);
        v.setUsageCount(0);

        System.out.println("DEBUG: Voucher object created. Name: " + v.getName() + ", Code: " + v.getCode() + ", Quantity: " + v.getQuantity());

        boolean ok = dao.addVoucher(v);
        System.out.println("DEBUG: addVoucher returned: " + ok);

        if (ok) {
            System.out.println("DEBUG: Voucher added successfully. Redirecting...");
            resp.sendRedirect(req.getContextPath() + "/managevouchers");
            return;
        } else {
            // If failed but code not duplicate now, it's a general DB failure.
            System.out.println("DEBUG: addVoucher failed. Possible DB error.");
            errors.put("db", "Database error while adding voucher.");
        }
        req.setAttribute("errors", errors);
        req.setAttribute("error", "Failed to add voucher. Please check your input.");
        req.setAttribute("submitted", true);
        req.getRequestDispatcher("/WEB-INF/jsp/admin/addVoucher.jsp").forward(req, resp);
    }

    private void showUpdateForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        try {
            int id = Integer.parseInt(idStr);
            VoucherDAO dao = new VoucherDAO();
            Voucher voucher = dao.getVoucherById(id);
            req.setAttribute("voucher", voucher);
        } catch (Exception e) {
            req.setAttribute("error", "Invalid voucher id");
        }
        req.getRequestDispatcher("/WEB-INF/jsp/admin/editVoucher.jsp").forward(req, resp);
    }

    private void handleUpdate(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        // Clear session errors
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.removeAttribute("errors");
            session.removeAttribute("error");
            session.removeAttribute("submitted");
        }

        String idStr = req.getParameter("voucherId");
        VoucherDAO dao = new VoucherDAO();
        Map<String, String> errors = new LinkedHashMap<>();
        Voucher v = new Voucher();

        try {
            int id = Integer.parseInt(idStr);
            v.setVoucherID(id);

            String name = req.getParameter("name");
            String code = req.getParameter("code");
            String description = req.getParameter("description");
            String discountStr = req.getParameter("discountPercentage");
            String maxReducingStr = req.getParameter("maxReducing");
            String minOrderStr = req.getParameter("minOrderValue");
            String startStr = req.getParameter("startDate");
            String expiryStr = req.getParameter("expiryDate");
            String quantityStr = req.getParameter("quantity");
            String maxUsagePerUserStr = req.getParameter("maxUsagePerUser");
            String activeStr = firstNonBlank(req.getParameter("active"), req.getParameter("isActive"));

            // Normalize code to uppercase first
            String normalizedCode = code != null ? code.trim().toUpperCase() : null;

            // Required field validation
            if (name == null || name.trim().isEmpty()) {
                errors.put("name", "Voucher name is required.");
            } else {
                v.setName(name.trim());
            }

            if (code == null || code.trim().isEmpty()) {
                errors.put("code", "Voucher code is required.");
            } else {
                // Validate code format: only uppercase letters and numbers, 4-20 characters
                String codePattern = "^[A-Z0-9]{4,20}$";
                if (!normalizedCode.matches(codePattern)) {
                    errors.put("code", "Voucher code must be 4-20 characters, only uppercase letters and numbers (e.g., SAVE2025)");
                    System.out.println("DEBUG UPDATE: Code format validation failed for: '" + normalizedCode + "'");
                } else {
                    // Check if code already exists for a different voucher
                    Voucher existing = dao.getVoucherById(id);
                    if (existing != null && !normalizedCode.equals(existing.getCode().toUpperCase())) {
                        // Code is being changed, check if new code already exists
                        if (dao.isCodeExists(normalizedCode)) {
                            errors.put("code", "Voucher code already exists. Please choose a different code.");
                        }
                    }
                    v.setCode(normalizedCode);
                }
            }

            v.setDescription(description != null ? description.trim() : null);

            // Use shared validation helpers
            BigDecimal discount = parsePercent(discountStr, errors);
            if (discount != null) v.setDiscountPercentage(discount);

            BigDecimal maxReducing = parseNonNegativeDecimal(maxReducingStr, "maxReducing", errors);
            if (maxReducing != null) v.setMaxReducing(maxReducing);

            BigDecimal minOrderValue = parseNonNegativeDecimal(minOrderStr, "minOrderValue", errors);
            if (minOrderValue != null) v.setMinOrderValue(minOrderValue);

            // Dates
            Date startDate = parseDate(startStr, "startDate", errors);
            if (startDate != null) v.setStartDate(startDate);

            Date expiryDate = parseDate(expiryStr, "expiryDate", errors);
            if (expiryDate != null) v.setExpiryDate(expiryDate);

            if (startDate != null && expiryDate != null && startDate.after(expiryDate)) {
                errors.put("expiryDate", "Expiry date must be on or after start date.");
            }

            // Integers - for update, allow 0 or greater
            Integer quantity = parseMinInt(quantityStr, 0, "quantity", errors);
            if (quantity != null) v.setQuantity(quantity);

            Integer maxUsagePerUser = parseMinInt(maxUsagePerUserStr, 0, "maxUsagePerUser", errors);
            if (maxUsagePerUser != null) v.setMaxUsagePerUser(maxUsagePerUser);

            v.setActive(isTrue(activeStr));

            if (!errors.isEmpty()) {
                req.setAttribute("voucher", v);
                req.setAttribute("errors", errors);
                req.setAttribute("error", "Please correct the highlighted fields.");
                req.setAttribute("submitted", true);
                System.out.println("DEBUG UPDATE: Validation failed. Errors: " + errors);
                req.getRequestDispatcher("/WEB-INF/jsp/admin/editVoucher.jsp").forward(req, resp);
                return;
            }

            boolean ok = dao.updateVoucher(v);
            if (ok) {
                System.out.println("DEBUG UPDATE: Voucher updated successfully");
                resp.sendRedirect(req.getContextPath() + "/managevouchers");
            } else {
                errors.put("db", "Failed to update voucher. Database error occurred.");
                req.setAttribute("voucher", v);
                req.setAttribute("errors", errors);
                req.setAttribute("error", "Failed to update voucher. Please check your input.");
                req.setAttribute("submitted", true);
                req.getRequestDispatcher("/WEB-INF/jsp/admin/editVoucher.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            req.setAttribute("voucher", v);
            req.setAttribute("error", "Invalid input: " + e.getMessage());
            req.setAttribute("submitted", true);
            System.err.println("DEBUG UPDATE: Exception occurred: " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/jsp/admin/editVoucher.jsp").forward(req, resp);
        }
    }

    private void handleDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idStr = req.getParameter("voucherId");
        try {
            int id = Integer.parseInt(idStr);
            VoucherDAO dao = new VoucherDAO();
            boolean ok = dao.deleteVoucher(id);
            if (ok) {
                resp.sendRedirect(req.getContextPath() + "/managevouchers");
            } else {
                // Redirect back to the list with an error so the page can display a message
                resp.sendRedirect(req.getContextPath() + "/managevouchers?error=delete_failed");
            }
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/managevouchers?error=invalid_id");
        }
    }

    private boolean notBlank(String s) {
        return s != null && !s.trim().isEmpty();
    }

    private boolean isTrue(String s) {
        if (s == null) return false;
        String v = s.trim();
        return "true".equalsIgnoreCase(v) || "1".equals(v) || "on".equalsIgnoreCase(v);
    }

    private String firstNonBlank(String... values) {
        if (values == null) return null;
        for (String v : values) {
            if (v != null && !v.trim().isEmpty()) return v;
        }
        return null;
    }

    private BigDecimal parsePercent(String value, Map<String,String> errors) {
        if (!notBlank(value)) return null;
        try {
            BigDecimal bd = new BigDecimal(value.trim());
            if (bd.compareTo(BigDecimal.ZERO) < 0 || bd.compareTo(new BigDecimal("100")) > 0) {
                errors.put("discountPercentage", "Discount must be between 0 and 100.");
                return null;
            }
            return bd;
        } catch (NumberFormatException e) {
            errors.put("discountPercentage", "Discount must be a valid number.");
            return null;
        }
    }
    private BigDecimal parseNonNegativeDecimal(String value, String field, Map<String,String> errors) {
        if (!notBlank(value)) return null;
        try {
            BigDecimal bd = new BigDecimal(value.trim());
            if (bd.compareTo(BigDecimal.ZERO) < 0) {
                errors.put(field, "Value must be greater than or equal to 0.");
                return null;
            }
            return bd;
        } catch (NumberFormatException e) {
            errors.put(field, "Value must be a valid number.");
            return null;
        }
    }
    private Date parseDate(String value, String field, Map<String,String> errors) {
        if (!notBlank(value)) return null;
        try {
            return Date.valueOf(value.trim());
        } catch (IllegalArgumentException e) {
            errors.put(field, "Date is invalid.");
            return null;
        }
    }
    private Integer parseMinInt(String value, int min, String field, Map<String,String> errors) {
        if (!notBlank(value)) return null;
        try {
            int v = Integer.parseInt(value.trim());
            if (v < min) {
                errors.put(field, "Value must be at least " + min + ".");
                return null;
            }
            return v;
        } catch (NumberFormatException e) {
            errors.put(field, "Value must be a valid integer.");
            return null;
        }
    }
    private int parseIntParam(String raw, int def) {
        if (raw == null) return def;
        try {
            // Only accept integer numbers; decimal like 2.2 will throw and fallback to default.
            return Integer.parseInt(raw.trim());
        } catch (NumberFormatException e) {
            return def;
        }
    }
}
