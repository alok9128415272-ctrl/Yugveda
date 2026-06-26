<%@ page import="java.util.List" %>
<%@ page import="model.Product" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Products");
    List<Product> products = (List<Product>) request.getAttribute("products");
%>
<jsp:include page="header.jsp" />
<section class="section">
    <div class="container">
        <div class="d-flex justify-content-between align-items-end mb-4 flex-wrap gap-3">
            <div>
                <h1 class="section-title">Yugveda Products</h1>
                <p class="mb-0">These products are loaded dynamically from MySQL using JDBC.</p>
            </div>
        </div>
        <div class="row g-4">
            <% if (products != null && !products.isEmpty()) {
                for (Product product : products) { %>
            <div class="col-md-6 col-lg-4">
                <div class="product-card">
                    <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>">
                    <div class="p-4">
                        <h5><%= product.getName() %></h5>
                        <p><%= product.getDescription() %></p>
                        <p class="price">₹<%= product.getPrice() %></p>
                        <a class="btn btn-yugveda" href="<%= request.getContextPath() %>/product-details?id=<%= product.getId() %>">View Details</a>
                    </div>
                </div>
            </div>
            <%  }
            } else { %>
            <div class="col-12">
                <div class="alert alert-warning">No products found. Please run the SQL script first.</div>
            </div>
            <% } %>
        </div>
    </div>
</section>
<jsp:include page="footer.jsp" />
