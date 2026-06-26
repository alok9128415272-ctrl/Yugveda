<%@ page import="java.util.List" %>
<%@ page import="model.Product" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Manage Products");
    List<Product> products = (List<Product>) request.getAttribute("products");
%>
<jsp:include page="../jsp/header.jsp" />
<section class="section admin-shell">
    <div class="container">
        <h1 class="section-title">Manage Products</h1>
        <div class="form-panel p-4 mb-4">
            <h4>Add Product</h4>
            <form action="<%= request.getContextPath() %>/admin/products" method="post">
                <input type="hidden" name="action" value="add">
                <div class="row g-3">
                    <div class="col-md-6"><input class="form-control" name="name" placeholder="Product name" required></div>
                    <div class="col-md-3"><input class="form-control" type="number" step="0.01" name="price" placeholder="Price" required></div>
                    <div class="col-md-3"><input class="form-control" name="imageUrl" placeholder="Image URL" required></div>
                    <div class="col-12"><textarea class="form-control" name="description" placeholder="Description" required></textarea></div>
                    <div class="col-md-6"><textarea class="form-control" name="ingredients" placeholder="Ingredients" required></textarea></div>
                    <div class="col-md-6"><textarea class="form-control" name="benefits" placeholder="Benefits" required></textarea></div>
                    <div class="col-12"><button class="btn btn-yugveda" type="submit">Add Product</button></div>
                </div>
            </form>
        </div>
        <div class="form-panel p-4">
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead><tr><th>Image</th><th>Name</th><th>Price</th><th>Action</th></tr></thead>
                    <tbody>
                    <% if (products != null) {
                        for (Product product : products) { %>
                    <tr>
                        <td><img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>"></td>
                        <td><%= product.getName() %></td>
                        <td>₹<%= product.getPrice() %></td>
                        <td>
                            <form action="<%= request.getContextPath() %>/admin/products" method="post" onsubmit="return confirm('Delete this product?');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<%= product.getId() %>">
                                <button class="btn btn-sm btn-danger" type="submit">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <%  }
                    } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</section>
<jsp:include page="../jsp/footer.jsp" />
