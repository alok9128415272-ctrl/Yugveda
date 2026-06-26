<%@ page import="model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Profile");
    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/user/login.jsp");
        return;
    }
%>
<jsp:include page="../jsp/header.jsp" />
<section class="section">
    <div class="container">
        <div class="form-panel p-4">
            <h1 class="section-title">My Profile</h1>
            <p><strong>Name:</strong> <%= user.getFullName() %></p>
            <p><strong>Email:</strong> <%= user.getEmail() %></p>
            <p><strong>Phone:</strong> <%= user.getPhone() %></p>
            <p><strong>Address:</strong> <%= user.getAddress() %></p>
        </div>
    </div>
</section>
<jsp:include page="../jsp/footer.jsp" />
