<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Admin Dashboard");
%>
<jsp:include page="../jsp/header.jsp" />
<section class="section admin-shell">
    <div class="container">
        <h1 class="section-title">Admin Dashboard</h1>
        <div class="row g-4 mt-2">
            <div class="col-md-4"><div class="dashboard-card"><h4>Products</h4><p>Add and delete Ayurvedic products.</p><a class="btn btn-yugveda" href="<%= request.getContextPath() %>/admin/products">Manage Products</a></div></div>
            <div class="col-md-4"><div class="dashboard-card"><h4>Enquiries</h4><p>View product enquiries and update their status.</p><a class="btn btn-yugveda" href="<%= request.getContextPath() %>/admin/enquiries">Manage Enquiries</a></div></div>
            <div class="col-md-4"><div class="dashboard-card"><h4>Messages</h4><p>View and delete customer contact messages.</p><a class="btn btn-yugveda" href="<%= request.getContextPath() %>/admin/messages">Manage Messages</a></div></div>
        </div>
    </div>
</section>
<jsp:include page="../jsp/footer.jsp" />
