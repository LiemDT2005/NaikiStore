package controllers;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Staff;
import dao.StaffsDAO;
import utils.PasswordUtils;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

/**
 * @author Do Ho Gia Huy - CE191293
 */
@WebServlet(name="StaffServlet", urlPatterns={"/staff"})
public class StaffServlet extends HttpServlet {
   
    private StaffsDAO staffDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        staffDAO = new StaffsDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        String view = request.getParameter("view");
        
        if (view == null || view.equalsIgnoreCase("list")) {
            // LIST VIEW
            try {
                // Get and clean parameters
                String keyword = getCleanParam(request, "keyword");
                String roleFilter = getCleanParam(request, "role");
                String hireDateFromStr = getCleanParam(request, "hireDateFrom");
                String hireDateToStr = getCleanParam(request, "hireDateTo");
                
                // Parse dates
                LocalDate hireDateFrom = parseDate(hireDateFromStr);
                LocalDate hireDateTo = parseDate(hireDateToStr);
                
                // Get pagination parameters
                int page = getIntParam(request, "page", 1);
                int size = getIntParam(request, "size", 15);
                if (size > 100) size = 100;
                
                // Get staff list from database
                List<Staff> allStaffList = (keyword != null && !keyword.isEmpty()) 
                    ? staffDAO.getSearchStaffs(keyword)
                    : staffDAO.getAllStaffs("all", "all");
                
                // Apply role filter
                if (roleFilter != null && !roleFilter.isEmpty()) {
                    Staff.Role filterRole = Staff.Role.valueOf(roleFilter.toUpperCase());
                    allStaffList = allStaffList.stream()
                        .filter(s -> s.getRole() == filterRole)
                        .collect(Collectors.toList());
                }
                
                // Apply hire date filter
                allStaffList = filterByHireDate(allStaffList, hireDateFrom, hireDateTo);
                
                // Calculate pagination
                int totalStaff = allStaffList.size();
                int totalPages = Math.max(1, (int) Math.ceil((double) totalStaff / size));
                
                // Redirect if page exceeds total pages
                if (page > totalPages && totalStaff > 0) {
                    response.sendRedirect(buildRedirectUrl(request, totalPages, size));
                    return;
                }
                
                // Apply pagination
                int startIndex = (page - 1) * size;
                int endIndex = Math.min(startIndex + size, totalStaff);
                List<Staff> staffList = allStaffList.subList(startIndex, endIndex);
                
                // Set attributes for JSP
                request.setAttribute("staffList", staffList);
                request.setAttribute("currentPage", page);
                request.setAttribute("totalPages", totalPages);
                request.setAttribute("totalStaff", totalStaff);
                request.setAttribute("size", size);
                
                request.getRequestDispatcher("/WEB-INF/jsp/admin/staffManagement.jsp")
                       .forward(request, response);
                       
            } catch (Exception e) {
                e.printStackTrace();
                setErrorAttributes(request);
                request.getRequestDispatcher("/WEB-INF/jsp/admin/staffManagement.jsp")
                       .forward(request, response);
            }
            
        } else if (view.equalsIgnoreCase("detail")) {
            // DETAIL VIEW (EDIT)
            String staffId = request.getParameter("id");
            
            System.out.println("DEBUG - View: detail");
            System.out.println("DEBUG - Staff ID parameter: " + staffId);
            
            try {
                Staff staff = staffDAO.getStaffById(staffId);
                
                System.out.println("DEBUG - Staff found: " + (staff != null ? staff.getStaffName() : "NULL"));
                
                if (staff != null) {
                    request.setAttribute("staffToEdit", staff);
                    System.out.println("DEBUG - Forwarding to editStaff.jsp");
                    request.getRequestDispatcher("/WEB-INF/jsp/admin/editStaff.jsp")
                           .forward(request, response);
                } else {
                    System.out.println("DEBUG - Staff is null, redirecting to list");
                    response.sendRedirect(request.getContextPath() + "/staff");
                }
            } catch (Exception e) {
                System.out.println("DEBUG - Exception occurred: " + e.getMessage());
                e.printStackTrace();
                response.sendRedirect(request.getContextPath() + "/staff");
            }
            
        } else if (view.equalsIgnoreCase("add")) {
            // ADD VIEW
            request.getRequestDispatcher("/WEB-INF/jsp/admin/addStaff.jsp")
                   .forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/staff");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        HttpSession session = request.getSession();
        Staff loggedUser = (Staff) session.getAttribute("staff");
                
        String action = request.getParameter("action");
        
        if (action == null || action.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/staff");
            return;
        }
        
        if (action.equalsIgnoreCase("add")) {
            // ADD STAFF
            try {
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                String roleStr = request.getParameter("role");
                String genderStr = request.getParameter("gender");
                String phone = request.getParameter("phone");
                String address = request.getParameter("address");
                String citizenID = request.getParameter("citizenID");
                
                // Validate Name
                if (name == null || !name.matches("^[\\p{L}]+([ -][\\p{L}]+)*$")) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Name must contain only letters, spaces, or hyphens (supports Vietnamese characters).");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                } 
                // Validate Email
                else if (email == null || !email.matches("^[a-zA-Z0-9]+([._+-][a-zA-Z0-9]+)*@[a-zA-Z0-9]+([.-][a-zA-Z0-9]+)*\\.[a-zA-Z]{2,}$")) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Invalid email format. Example: user@example.com");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                } 
                // Check email exists
                else if (staffDAO.isEmailExists(email.trim())) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Email already exists.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                } 
                // Validate Password
                else if (password == null || !password.matches("^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@#$%^&+=!]).{6,20}$")) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Password must be 6-20 characters with at least one uppercase letter, one lowercase letter, one number, and one special character (@#$%^&+=!).");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                } 
                // Validate Phone (optional)
                else if (phone != null && !phone.trim().isEmpty() && !phone.matches("^(03[2-9]|05[689]|07[06-9]|08[1-9]|09[0-46-9])[0-9]{7}$")) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Phone number must be 10 digits and start with valid Vietnamese mobile.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                } 
                // Validate Address (optional)
                else if (address != null && !address.trim().isEmpty() && !address.matches("^(?=.*\\p{L})(?!.*[,/.-]{2})[\\p{L}0-9]+(?:[ \\p{L}0-9,/-]*[\\p{L}0-9])?$")) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Address must contain at least one letter and can include letters, numbers, spaces, comma, dash, and slash. No consecutive special characters allowed.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                } 
                // Validate Citizen ID
                else if (citizenID == null || !citizenID.matches("^[0-9]{9}$|^[0-9]{12}$")) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Citizen ID must be 9 or 12 digits.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                } 
                // Check citizen ID exists
                else if (staffDAO.checkCitizenIDExists(citizenID.trim(), null)) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Citizen ID already exists.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                } 
                // Validate Gender
                else if (genderStr == null || genderStr.trim().isEmpty()) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Please select a gender.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                }
                // Validate Role
                else if (roleStr == null || roleStr.trim().isEmpty()) {
                    session.setAttribute("enteredName", name);
                    session.setAttribute("enteredEmail", email);
                    session.setAttribute("enteredRole", roleStr);
                    session.setAttribute("enteredGender", genderStr);
                    session.setAttribute("enteredPhone", phone);
                    session.setAttribute("enteredAddress", address);
                    session.setAttribute("enteredCitizenID", citizenID);
                    session.setAttribute("errorMessage", "Please select a role.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=add");
                } 
                else {
                    // All validations passed - Create new staff
                    Staff newStaff = new Staff();
                    newStaff.setStaffName(name.trim());
                    newStaff.setEmail(email.trim());
                    newStaff.setPassword(PasswordUtils.hashPassword(password));
                    newStaff.setRole(Staff.Role.valueOf(roleStr.trim().toUpperCase()));
                    newStaff.setGender(Staff.Gender.valueOf(genderStr.trim().toUpperCase()));
                    newStaff.setPhone(phone != null && !phone.trim().isEmpty() ? phone.trim() : null);
                    newStaff.setAddress(address != null && !address.trim().isEmpty() ? address.trim() : null);
                    newStaff.setCitizenID(citizenID.trim());
                    newStaff.setStatus(Staff.Status.ACTIVE);
                    newStaff.setAvatar("login/DefaultManagerAvatar.png");
                    
                    staffDAO.addStaff(newStaff);
                    
                    // Xóa các session attributes cũ
                    session.removeAttribute("errorMessage");
                    session.removeAttribute("enteredName");
                    session.removeAttribute("enteredEmail");
                    session.removeAttribute("enteredRole");
                    session.removeAttribute("enteredGender");
                    session.removeAttribute("enteredPhone");
                    session.removeAttribute("enteredAddress");
                    session.removeAttribute("enteredCitizenID");
                    
                    session.setAttribute("message", "Staff added successfully!");
                    response.sendRedirect(request.getContextPath() + "/staff");
                }
                
            } catch (IllegalArgumentException e) {
                session.setAttribute("errorMessage", "Invalid input: " + e.getMessage());
                response.sendRedirect(request.getContextPath() + "/staff?view=add");
            } catch (Exception e) {
                e.printStackTrace();
                String errorMsg = e.getMessage() != null ? e.getMessage() : "An unexpected error occurred";
                session.setAttribute("errorMessage", "Error while adding staff: " + errorMsg);
                response.sendRedirect(request.getContextPath() + "/staff?view=add");
            }
            
        } else if (action.equalsIgnoreCase("update")) {
            // UPDATE STAFF
            try {
                String staffId = request.getParameter("staffId");
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String roleStr = request.getParameter("role");
                String genderStr = request.getParameter("gender");
                String phone = request.getParameter("phone");
                String address = request.getParameter("address");
                String citizenID = request.getParameter("citizenID");
                String statusStr = request.getParameter("status");
                
                // Validate Name
                if (name == null || !name.matches("^[\\p{L}]+([ -][\\p{L}]+)*$")) {
                    session.setAttribute("errorMessage", "Name must contain only letters, spaces, or hyphens (supports Vietnamese characters).");
                    response.sendRedirect(request.getContextPath() + "/staff?view=detail&id=" + staffId);
                } 
                // Validate Email
                else if (email == null || !email.matches("^[a-zA-Z0-9]+([._+-][a-zA-Z0-9]+)*@[a-zA-Z0-9]+([.-][a-zA-Z0-9]+)*\\.[a-zA-Z]{2,}$")) {
                    session.setAttribute("errorMessage", "Invalid email format. Example: user@example.com");
                    response.sendRedirect(request.getContextPath() + "/staff?view=detail&id=" + staffId);
                } 
                // Validate Phone (optional)
                else if (phone != null && !phone.trim().isEmpty() && !phone.matches("^(03[2-9]|05[689]|07[06-9]|08[1-9]|09[0-46-9])[0-9]{7}$")) {
                    session.setAttribute("errorMessage", "Phone number must be 10 digits and start with valid Vietnamese mobile.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=detail&id=" + staffId);
                } 
                // Validate Address (optional)
                else if (address != null && !address.trim().isEmpty() && !address.matches("^(?=.*\\p{L})(?!.*[,/.-]{2})[\\p{L}0-9]+(?:[ \\p{L}0-9,/-]*[\\p{L}0-9])?$")) {
                    session.setAttribute("errorMessage", "Address must contain at least one letter and can include letters, numbers, spaces, comma, dash, and slash. No consecutive special characters allowed.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=detail&id=" + staffId);
                } 
                // Validate Citizen ID
                else if (citizenID == null || !citizenID.matches("^[0-9]{9}$|^[0-9]{12}$")) {
                    session.setAttribute("errorMessage", "Citizen ID must be 9 or 12 digits.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=detail&id=" + staffId);
                } 
                // Validate Role
                else if (roleStr == null || roleStr.trim().isEmpty()) {
                    session.setAttribute("errorMessage", "Please select a role.");
                    response.sendRedirect(request.getContextPath() + "/staff?view=detail&id=" + staffId);
                } 
                else {
                    // All validations passed - Get staff and update
                    Staff staff = staffDAO.getStaffById(staffId);
                    
                    if (staff != null) {
                        // Check email duplication
                        if (!staff.getEmail().equals(email.trim())) {
                            Staff existingStaff = staffDAO.getStaffByEmail(email.trim());
                            if (existingStaff != null && !existingStaff.getStaffID().equals(staffId)) {
                                session.setAttribute("errorMessage", "Email already exists.");
                                response.sendRedirect(request.getContextPath() + "/staff?view=detail&id=" + staffId);
                                return;
                            }
                        }
                        
                        // Check citizen ID duplication
                        if (!staff.getCitizenID().equals(citizenID.trim()) && 
                            staffDAO.checkCitizenIDExists(citizenID.trim(), staffId)) {
                            session.setAttribute("errorMessage", "Citizen ID already exists.");
                            response.sendRedirect(request.getContextPath() + "/staff?view=detail&id=" + staffId);
                            return;
                        }
                        
                        // Update staff information
                        staff.setStaffName(name.trim());
                        staff.setEmail(email.trim());
                        staff.setRole(Staff.Role.valueOf(roleStr.trim().toUpperCase()));
                        
                        if (genderStr != null && !genderStr.trim().isEmpty()) {
                            staff.setGender(Staff.Gender.valueOf(genderStr.trim().toUpperCase()));
                        }
                        
                        staff.setPhone(phone != null && !phone.trim().isEmpty() ? phone.trim() : null);
                        staff.setAddress(address != null && !address.trim().isEmpty() ? address.trim() : null);
                        staff.setCitizenID(citizenID.trim());
                        
                        if (statusStr != null && !statusStr.trim().isEmpty()) {
                            staff.setStatus(Staff.Status.valueOf(statusStr.trim().toUpperCase()));
                        }
                        
                        staffDAO.updateStaff(staff);
                        
                        session.setAttribute("message", "Staff updated successfully!");
                        response.sendRedirect(request.getContextPath() + "/staff");
                    } else {
                        session.setAttribute("errorMessage", "Staff not found.");
                        response.sendRedirect(request.getContextPath() + "/staff");
                    }
                }
                
            } catch (IllegalArgumentException e) {
                session.setAttribute("errorMessage", "Invalid input: " + e.getMessage());
                response.sendRedirect(request.getContextPath() + "/staff");
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("errorMessage", "Error: " + e.getMessage());
                response.sendRedirect(request.getContextPath() + "/staff");
            }
            
        } else if (action.equalsIgnoreCase("delete")) {
            // DELETE STAFF
            try {
                String staffId = request.getParameter("staffId");
                
                if (staffId == null || staffId.trim().isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/staff");
                    return;
                }
                
                // Prevent self-deletion
                if (loggedUser != null && loggedUser.getStaffID().equals(staffId)) {
                    session.setAttribute("errorMessage", "You cannot delete your own account.");
                    response.sendRedirect(request.getContextPath() + "/staff");
                    return;
                }
                
                boolean success = staffDAO.deleteStaffById(staffId);
                
                if (success) {
                    session.setAttribute("message", "Staff deleted successfully!");
                } else {
                    session.setAttribute("errorMessage", "Failed to delete staff.");
                }
                
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("errorMessage", "Error: " + e.getMessage());
            }
            
            response.sendRedirect(request.getContextPath() + "/staff");
            
        } else {
            response.sendRedirect(request.getContextPath() + "/staff");
        }
    }
    
    // ============== HELPER METHODS ==============
    
    private String getCleanParam(HttpServletRequest request, String paramName) {
        String param = request.getParameter(paramName);
        if (param != null) {
            param = param.trim();
            if (param.isEmpty()) {
                param = null;
            }
        }
        return param;
    }
    
    private LocalDate parseDate(String dateStr) {
        if (dateStr == null || dateStr.trim().isEmpty()) {
            return null;
        }
        try {
            return LocalDate.parse(dateStr);
        } catch (Exception e) {
            return null;
        }
    }
    
    private int getIntParam(HttpServletRequest request, String paramName, int defaultValue) {
        String param = request.getParameter(paramName);
        if (param != null && !param.isEmpty()) {
            try {
                int value = Integer.parseInt(param);
                return value < 1 ? defaultValue : value;
            } catch (NumberFormatException e) {
                return defaultValue;
            }
        }
        return defaultValue;
    }
    
    private List<Staff> filterByHireDate(List<Staff> staffList, LocalDate fromDate, LocalDate toDate) {
        if (fromDate == null && toDate == null) {
            return staffList;
        }
        
        return staffList.stream()
            .filter(staff -> {
                if (staff.getHireDate() == null) {
                    return false;
                }
                
                LocalDate staffHireDate = staff.getHireDate()
                    .toInstant()
                    .atZone(ZoneId.systemDefault())
                    .toLocalDate();
                
                if (fromDate != null && staffHireDate.isBefore(fromDate)) {
                    return false;
                }
                
                if (toDate != null && staffHireDate.isAfter(toDate)) {
                    return false;
                }
                
                return true;
            })
            .collect(Collectors.toList());
    }
    
    private String buildRedirectUrl(HttpServletRequest request, int page, int size) {
        StringBuilder url = new StringBuilder(request.getContextPath() + "/staff?page=" + page + "&size=" + size);
        
        String[] params = {"keyword", "role", "hireDateFrom", "hireDateTo"};
        for (String param : params) {
            String value = request.getParameter(param);
            if (value != null && !value.trim().isEmpty()) {
                url.append("&").append(param).append("=").append(value);
            }
        }
        
        return url.toString();
    }
    
    private void setErrorAttributes(HttpServletRequest request) {
        request.setAttribute("errorMessage", "Error loading staff list");
        request.setAttribute("staffList", new ArrayList<Staff>());
        request.setAttribute("currentPage", 1);
        request.setAttribute("totalPages", 1);
        request.setAttribute("totalStaff", 0);
        request.setAttribute("size", 15);
    }
    
    @Override
    public String getServletInfo() {
        return "Staff Management Servlet";
    }
}