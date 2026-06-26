<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "About Us");
%>
<jsp:include page="header.jsp" />
<section class="section">
    <div class="container">
        <div class="row g-5 align-items-center">
            <div class="col-lg-6">
                <h1 class="section-title">About Yugveda</h1>
                <p>Yugveda is an Ayurvedic wellness company concept built to show a professional real-world Java web project. The brand focuses on traditional herbs, honest communication, and modern customer experience.</p>
                <p>For portfolio and interview purposes, this page demonstrates static content, responsive layout, Bootstrap usage, and reusable JSP includes.</p>
            </div>
            <div class="col-lg-6">
                <img class="img-fluid rounded-3" src="https://images.unsplash.com/photo-1512290923902-8a9f81dc236c?auto=format&fit=crop&w=1000&q=80" alt="Ayurveda herbs">
            </div>
        </div>
    </div>
</section>
<section class="section soft-band">
    <div class="container">
        <div class="row g-4">
            <div class="col-md-4"><div class="feature-card"><h4>Mission</h4><p>To make Ayurvedic wellness simple, trustworthy, and accessible for daily life.</p></div></div>
            <div class="col-md-4"><div class="feature-card"><h4>Vision</h4><p>To become a modern wellness brand rooted in India’s traditional healing knowledge.</p></div></div>
            <div class="col-md-4"><div class="feature-card"><h4>Trust</h4><p>Customers trust clear product details, natural ingredients, and responsive support.</p></div></div>
        </div>
    </div>
</section>
<jsp:include page="footer.jsp" />
