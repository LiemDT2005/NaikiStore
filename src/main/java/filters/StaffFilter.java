package filters;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import models.Staff;

/**
 * Filter để kiểm tra quyền truy cập Staff
 * Cho phép cả ADMIN và STAFF truy cập
 * 
 * @author HUy
 */
public class StaffFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Khởi tạo filter nếu cần
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        // Kiểm tra session tồn tại
        if (session == null) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
            return;
        }
        
        // Kiểm tra có Staff trong session không
        Staff staff = (Staff) session.getAttribute("staff");
        
        if (staff == null) {
            // Không phải staff, chuyển về trang login
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
            return;
        }
        
        // Kiểm tra role có phải ADMIN hoặc STAFF không
        if (staff.getRole() != Staff.Role.ADMIN && staff.getRole() != Staff.Role.STAFF) {
            // Không có quyền truy cập
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
            return;
        }
        
        // Kiểm tra status có phải ACTIVE không
        if (staff.getStatus() != Staff.Status.ACTIVE) {
            // Account bị banned hoặc deleted
            session.invalidate();
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
            return;
        }
        
        // Cho phép truy cập
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // Cleanup nếu cần
    }
}
