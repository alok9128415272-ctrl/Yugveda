<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Register");
%>
<jsp:include page="../jsp/header.jsp" />
<section class="section">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-7">
                <div class="form-panel p-4">
                    <h1 class="section-title">Create Account</h1>
                    <% if (request.getParameter("error") != null) { %>
                    <div class="alert alert-danger">Registration failed. Email may already exist.</div>
                    <% } %>
                    <form action="<%= request.getContextPath() %>/register" method="post">
                        <div class="row g-3">
                            <div class="col-md-6"><label class="form-label">Full Name</label><input class="form-control" name="fullName" required></div>
                            <div class="col-md-6"><label class="form-label">Email</label><input class="form-control" type="email" name="email" required></div>
                            <div class="col-md-6"><label class="form-label">Password</label><input class="form-control" type="password" name="password" required></div>
                            <div class="col-md-6"><label class="form-label">Phone</label><input class="form-control" name="phone"></div>
                            <div class="col-12"><label class="form-label">Address</label><textarea class="form-control" name="address" rows="3"></textarea></div>
                            <div class="col-12"><button class="btn btn-yugveda" type="submit">Register</button></div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>
<jsp:include page="../jsp/footer.jsp" />
