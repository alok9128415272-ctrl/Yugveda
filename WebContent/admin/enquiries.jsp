<%@ page import="java.util.List" %>
<%@ page import="model.Enquiry" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Manage Enquiries");
    List<Enquiry> enquiries = (List<Enquiry>) request.getAttribute("enquiries");
%>
<jsp:include page="../jsp/header.jsp" />
<section class="section admin-shell">
    <div class="container">
        <h1 class="section-title">Manage Enquiries</h1>
        <div class="form-panel p-4">
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead><tr><th>Product</th><th>Customer</th><th>Message</th><th>Status</th><th>Action</th></tr></thead>
                    <tbody>
                    <% if (enquiries != null && !enquiries.isEmpty()) {
                        for (Enquiry enquiry : enquiries) { %>
                    <tr>
                        <td><%= enquiry.getProductName() %></td>
                        <td><strong><%= enquiry.getName() %></strong><br><%= enquiry.getEmail() %><br><%= enquiry.getPhone() %></td>
                        <td><%= enquiry.getMessage() %><br><small><%= enquiry.getCreatedAt() %></small></td>
                        <td>
                            <form action="<%= request.getContextPath() %>/admin/enquiries" method="post" class="d-flex gap-2">
                                <input type="hidden" name="action" value="status">
                                <input type="hidden" name="id" value="<%= enquiry.getId() %>">
                                <select class="form-select form-select-sm" name="status">
                                    <option <%= "New".equals(enquiry.getStatus()) ? "selected" : "" %>>New</option>
                                    <option <%= "Contacted".equals(enquiry.getStatus()) ? "selected" : "" %>>Contacted</option>
                                    <option <%= "Closed".equals(enquiry.getStatus()) ? "selected" : "" %>>Closed</option>
                                </select>
                                <button class="btn btn-sm btn-yugveda" type="submit">Save</button>
                            </form>
                        </td>
                        <td>
                            <form action="<%= request.getContextPath() %>/admin/enquiries" method="post" onsubmit="return confirm('Delete this enquiry?');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<%= enquiry.getId() %>">
                                <button class="btn btn-sm btn-danger" type="submit">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <%  }
                    } else { %>
                    <tr><td colspan="5">No enquiries found.</td></tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</section>
<jsp:include page="../jsp/footer.jsp" />
