<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Admin Login");
%>
<jsp:include page="../jsp/header.jsp" />
<section class="section admin-shell">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="form-panel p-4">
                    <h1 class="section-title">Admin Login</h1>
                    <p>Demo admin: <strong>admin</strong> / <strong>admin123</strong></p>
                    <% if (request.getParameter("error") != null) { %>
                    <div class="alert alert-danger">Invalid admin username or password.</div>
                    <% } %>
                    <form action="<%= request.getContextPath() %>/admin-login" method="post">
                        <div class="mb-3"><label class="form-label">Username</label><input class="form-control" name="username" required></div>
                        <div class="mb-3"><label class="form-label">Password</label><input class="form-control" type="password" name="password" required></div>
                        <button class="btn btn-yugveda" type="submit">Login</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>
<jsp:include page="../jsp/footer.jsp" />
