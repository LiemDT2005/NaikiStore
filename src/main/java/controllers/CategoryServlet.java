package controllers;

import dao.CategoryDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import models.Category;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet(name = "ViewCategoryServlet", urlPatterns = {"/manager/category", "/category"})
public class CategoryServlet extends HttpServlet {

    /**
     * POST method of Add Category
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    private void addCategoryPOST(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String categoryName = request.getParameter("categoryName");
        String categoryDescription = request.getParameter("categoryDescription");

        CategoryDAO categoryDAO = new CategoryDAO();

        try {
            boolean status = categoryDAO.addCategory(categoryName, categoryDescription);

            request.setAttribute("status", status);
            request.getRequestDispatcher("/views/manager/category/add_category.jsp").forward(request, response);

        } catch (SQLException ex) {
            Logger.getLogger(CategoryServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * POST method of Update Category
     *
     * @param request
     * @param response
     * @throws IOException
     */
    private void updateCategoryPOST(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String categoryID = request.getParameter("categoryID");
        String categoryName = request.getParameter("categoryName");
        String categoryDescription = request.getParameter("categoryDescription");

        CategoryDAO categoryDAO = new CategoryDAO();

        try {
            categoryDAO.updateCategory(Integer.parseInt(categoryID), categoryName, categoryDescription);
        } catch (SQLException ex) {
            Logger.getLogger(CategoryServlet.class.getName()).log(Level.SEVERE, null, ex);
        }

        response.sendRedirect("/NaikiStore/manager/category");
    }

    /**
     * GET method of Update Category
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    private void updateCategoryGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String categoryID = request.getParameter("categoryID");
            String categoryName = request.getParameter("categoryName");
            
            request.setAttribute("categoryID", categoryID);
            request.setAttribute("categoryName", categoryName);

            request.getRequestDispatcher("/views/manager/category/update_category.jsp").forward(request, response);
        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/manager/category");
        }
    }

    /**
     * GET method of View Category
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    private void viewCategoryGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        CategoryDAO categoryDAO = new CategoryDAO();

        try {
            ArrayList<Category> categories = categoryDAO.getAllCategories();

            request.setAttribute("categories", categories);

            request.getRequestDispatcher("/views/manager/category/view_category.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    private void viewCategoryUserGET(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        CategoryDAO cDAO = new CategoryDAO();
        List<Category> listCategory;

        try {
            listCategory = cDAO.getAllCategories();
            session.setAttribute("listCategory", listCategory);
            request.getRequestDispatcher("/views/manager/category/category.jsp").include(request, response);
        } catch (SQLException e) {
            throw new RuntimeException(e);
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
        String type = request.getParameter("type");
        String role = request.getParameter("role");
        if ("user".equals(role)) {
            viewCategoryUserGET(request, response);
        } else {

            if (type == null || type.equals("")) {
                viewCategoryGET(request, response);
                return;
            }

            switch (type) {
                case "view":
                    viewCategoryGET(request, response);
                    break;

                case "add":
                    request.getRequestDispatcher("/views/manager/category/add_category.jsp").forward(request, response);
                    break;

                case "update":
                    updateCategoryGET(request, response);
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
            case "add":
                addCategoryPOST(request, response);
                break;

            case "update":
                updateCategoryPOST(request, response);
                break;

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
