<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String pageTitle = (String) request.getAttribute("pageTitle");
    if (pageTitle == null) {
        pageTitle = "Yugveda";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= pageTitle %> | Ayurvedic Wellness</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="<%= request.getContextPath() %>/index.jsp">Yugveda</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="mainNavbar">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/jsp/about.jsp">About</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/products">Products</a></li>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/jsp/contact.jsp">Contact</a></li>
                <%
                    Object currentUser = session.getAttribute("currentUser");
                    if (currentUser == null) {
                %>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/user/login.jsp">Login</a></li>
                <li class="nav-item"><a class="btn btn-yugveda ms-lg-2" href="<%= request.getContextPath() %>/user/register.jsp">Register</a></li>
                <%
                    } else {
                %>
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/user/profile.jsp">Profile</a></li>
                <li class="nav-item"><a class="btn btn-outline-yugveda ms-lg-2" href="<%= request.getContextPath() %>/logout">Logout</a></li>
                <%
                    }
                %>
            </ul>
        </div>
    </div>
</nav>
