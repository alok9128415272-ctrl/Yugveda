<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Login");
%>
<jsp:include page="../jsp/header.jsp" />
<section class="section">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-5">
                <div class="form-panel p-4">
                    <h1 class="section-title">Customer Login</h1>
                    <% if (request.getParameter("error") != null) { %>
                    <div class="alert alert-danger">Invalid email or password.</div>
                    <% } %>
                    <% if (request.getParameter("registered") != null) { %>
                    <div class="alert alert-success">Registration successful. Please login.</div>
                    <% } %>
                    <form action="<%= request.getContextPath() %>/login" method="post">
                        <div class="mb-3"><label class="form-label">Email</label><input class="form-control" type="email" name="email" required></div>
                        <div class="mb-3"><label class="form-label">Password</label><input class="form-control" type="password" name="password" required></div>
                        <button class="btn btn-yugveda" type="submit">Login</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>
<jsp:include page="../jsp/footer.jsp" />
