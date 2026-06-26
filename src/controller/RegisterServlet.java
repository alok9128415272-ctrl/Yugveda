package controller;

import dao.UserDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class RegisterServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = new User();
        user.setFullName(request.getParameter("fullName"));
        user.setEmail(request.getParameter("email"));
        user.setPassword(request.getParameter("password"));
        user.setPhone(request.getParameter("phone"));
        user.setAddress(request.getParameter("address"));

        try {
            if (userDAO.register(user)) {
                response.sendRedirect(request.getContextPath() + "/user/login.jsp?registered=true");
            } else {
                response.sendRedirect(request.getContextPath() + "/user/register.jsp?error=true");
            }
        } catch (SQLException e) {
            response.sendRedirect(request.getContextPath() + "/user/register.jsp?error=true");
        }
    }
}
