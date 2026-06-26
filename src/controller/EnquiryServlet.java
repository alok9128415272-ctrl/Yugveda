package controller;

import dao.EnquiryDAO;
import model.Enquiry;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class EnquiryServlet extends HttpServlet {
    private final EnquiryDAO enquiryDAO = new EnquiryDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Enquiry enquiry = new Enquiry();
        enquiry.setProductId(Integer.parseInt(request.getParameter("productId")));
        enquiry.setName(request.getParameter("name"));
        enquiry.setEmail(request.getParameter("email"));
        enquiry.setPhone(request.getParameter("phone"));
        enquiry.setMessage(request.getParameter("message"));

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser != null) {
            enquiry.setUserId(currentUser.getId());
        }

        try {
            enquiryDAO.save(enquiry);
            response.sendRedirect(request.getContextPath() + "/product-details?id=" + enquiry.getProductId());
        } catch (SQLException e) {
            throw new ServletException("Unable to save enquiry", e);
        }
    }
}
