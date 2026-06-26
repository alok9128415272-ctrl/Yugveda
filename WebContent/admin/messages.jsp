<%@ page import="java.util.List" %>
<%@ page import="model.ContactMessage" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Manage Messages");
    List<ContactMessage> messages = (List<ContactMessage>) request.getAttribute("messages");
%>
<jsp:include page="../jsp/header.jsp" />
<section class="section admin-shell">
    <div class="container">
        <h1 class="section-title">Manage Contact Messages</h1>
        <div class="form-panel p-4">
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead><tr><th>Customer</th><th>Subject</th><th>Message</th><th>Action</th></tr></thead>
                    <tbody>
                    <% if (messages != null && !messages.isEmpty()) {
                        for (ContactMessage message : messages) { %>
                    <tr>
                        <td><strong><%= message.getName() %></strong><br><%= message.getEmail() %><br><small><%= message.getCreatedAt() %></small></td>
                        <td><%= message.getSubject() %></td>
                        <td><%= message.getMessage() %></td>
                        <td>
                            <form action="<%= request.getContextPath() %>/admin/messages" method="post" onsubmit="return confirm('Delete this message?');">
                                <input type="hidden" name="id" value="<%= message.getId() %>">
                                <button class="btn btn-sm btn-danger" type="submit">Delete</button>
                            </form>
                        </td>
                    </tr>
                    <%  }
                    } else { %>
                    <tr><td colspan="4">No messages found.</td></tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</section>
<jsp:include page="../jsp/footer.jsp" />
