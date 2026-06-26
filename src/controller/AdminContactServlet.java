package controller;

import dao.ContactDAO;
import model.ContactMessage;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class AdminContactServlet extends HttpServlet {
    private final ContactDAO contactDAO = new ContactDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<ContactMessage> messages = contactDAO.getAllMessages();
            request.setAttribute("messages", messages);
            request.getRequestDispatcher("/admin/messages.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Unable to load contact messages", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        try {
            contactDAO.deleteMessage(id);
            response.sendRedirect(request.getContextPath() + "/admin/messages");
        } catch (SQLException e) {
            throw new ServletException("Unable to delete contact message", e);
        }
    }
}
