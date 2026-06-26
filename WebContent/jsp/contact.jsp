<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Contact");
%>
<jsp:include page="header.jsp" />
<section class="section">
    <div class="container">
        <div class="row g-5">
            <div class="col-lg-5">
                <h1 class="section-title">Contact Yugveda</h1>
                <p>Have a product question, business enquiry, or feedback? Send us a message and it will be stored in MySQL through a Servlet and DAO.</p>
                <p><strong>Email:</strong> care@yugveda.in</p>
                <p><strong>Phone:</strong> +91 98765 43210</p>
            </div>
            <div class="col-lg-7">
                <div class="form-panel p-4">
                    <% if (request.getParameter("success") != null) { %>
                    <div class="alert alert-success" data-auto-hide="true">Message sent successfully.</div>
                    <% } %>
                    <form action="<%= request.getContextPath() %>/contact" method="post">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Name</label>
                                <input class="form-control" type="text" name="name" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Email</label>
                                <input class="form-control" type="email" name="email" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Subject</label>
                                <input class="form-control" type="text" name="subject" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Message</label>
                                <textarea class="form-control" name="message" rows="5" required></textarea>
                            </div>
                            <div class="col-12">
                                <button class="btn btn-yugveda" type="submit">Send Message</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>
<jsp:include page="footer.jsp" />
