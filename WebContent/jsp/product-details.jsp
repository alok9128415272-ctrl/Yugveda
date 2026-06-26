<%@ page import="model.Product" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Product product = (Product) request.getAttribute("product");
    request.setAttribute("pageTitle", product == null ? "Product Details" : product.getName());
%>
<jsp:include page="header.jsp" />
<section class="section">
    <div class="container">
        <% if (product == null) { %>
        <div class="alert alert-danger">Product not found.</div>
        <% } else { %>
        <div class="row g-5">
            <div class="col-lg-6">
                <img class="img-fluid rounded-3" src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>">
            </div>
            <div class="col-lg-6">
                <h1 class="section-title"><%= product.getName() %></h1>
                <p><%= product.getDescription() %></p>
                <p class="price">₹<%= product.getPrice() %></p>
                <h5>Ingredients</h5>
                <p><%= product.getIngredients() %></p>
                <h5>Benefits</h5>
                <p><%= product.getBenefits() %></p>
                <div class="form-panel p-4 mt-4">
                    <h4>Product Enquiry</h4>
                    <form action="<%= request.getContextPath() %>/enquiry" method="post">
                        <input type="hidden" name="productId" value="<%= product.getId() %>">
                        <div class="row g-3">
                            <div class="col-md-6"><input class="form-control" name="name" placeholder="Name" required></div>
                            <div class="col-md-6"><input class="form-control" type="email" name="email" placeholder="Email" required></div>
                            <div class="col-md-6"><input class="form-control" name="phone" placeholder="Phone"></div>
                            <div class="col-12"><textarea class="form-control" name="message" rows="4" placeholder="Your message" required></textarea></div>
                            <div class="col-12"><button class="btn btn-yugveda" type="submit">Send Enquiry</button></div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <% } %>
    </div>
</section>
<jsp:include page="footer.jsp" />
