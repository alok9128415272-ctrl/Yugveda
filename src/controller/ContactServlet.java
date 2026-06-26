package controller;

import dao.ContactDAO;
import model.ContactMessage;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class ContactServlet extends HttpServlet {
    private final ContactDAO contactDAO = new ContactDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ContactMessage contact = new ContactMessage();
        contact.setName(request.getParameter("name"));
        contact.setEmail(request.getParameter("email"));
        contact.setSubject(request.getParameter("subject"));
        contact.setMessage(request.getParameter("message"));

        try {
            contactDAO.save(contact);
            response.sendRedirect(request.getContextPath() + "/jsp/contact.jsp?success=true");
        } catch (SQLException e) {
            throw new ServletException("Unable to save contact message", e);
        }
    }
}
