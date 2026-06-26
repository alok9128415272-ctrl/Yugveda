package controller;

import dao.EnquiryDAO;
import model.Enquiry;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class AdminEnquiryServlet extends HttpServlet {
    private final EnquiryDAO enquiryDAO = new EnquiryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<Enquiry> enquiries = enquiryDAO.getAllEnquiries();
            request.setAttribute("enquiries", enquiries);
            request.getRequestDispatcher("/admin/enquiries.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Unable to load enquiries", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        int id = Integer.parseInt(request.getParameter("id"));

        try {
            if ("status".equals(action)) {
                enquiryDAO.updateStatus(id, request.getParameter("status"));
            } else if ("delete".equals(action)) {
                enquiryDAO.deleteEnquiry(id);
            }
            response.sendRedirect(request.getContextPath() + "/admin/enquiries");
        } catch (SQLException e) {
            throw new ServletException("Unable to update enquiry", e);
        }
    }
}
