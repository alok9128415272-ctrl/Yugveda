<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<footer class="footer">
    <div class="container">
        <div class="row g-4">
            <div class="col-md-5">
                <h4>Yugveda</h4>
                <p>Traditional Ayurvedic wisdom presented through clean, trustworthy, modern wellness products.</p>
            </div>
            <div class="col-md-3">
                <h6>Company</h6>
                <p><a href="<%= request.getContextPath() %>/jsp/about.jsp">About Us</a></p>
                <p><a href="<%= request.getContextPath() %>/products">Products</a></p>
                <p><a href="<%= request.getContextPath() %>/jsp/contact.jsp">Contact</a></p>
            </div>
            <div class="col-md-4">
                <h6>Contact</h6>
                <p>Email: care@yugveda.in</p>
                <p>Phone: +91 98765 43210</p>
                <p>Made for learning JSP, Servlet, JDBC, and MySQL.</p>
            </div>
        </div>
        <hr>
        <p class="mb-0">&copy; 2026 Yugveda. All rights reserved.</p>
    </div>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="<%= request.getContextPath() %>/js/main.js"></script>
</body>
</html>
