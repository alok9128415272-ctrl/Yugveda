<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("pageTitle", "Home");
%>
<jsp:include page="jsp/header.jsp" />

<section class="hero">
    <div class="container">
        <p class="text-uppercase fw-bold mb-2">Pure Ayurvedic Wellness</p>
        <h1>Yugveda</h1>
        <p class="lead">Ancient Ayurvedic care crafted for modern families, with honest ingredients, clear benefits, and a calm wellness experience.</p>
        <div class="d-flex gap-3 flex-wrap mt-4">
            <a class="btn btn-yugveda btn-lg" href="<%= request.getContextPath() %>/products">Explore Products</a>
            <a class="btn btn-outline-light btn-lg" href="<%= request.getContextPath() %>/jsp/about.jsp">Our Story</a>
        </div>
    </div>
</section>

<section class="section">
    <div class="container">
        <div class="row align-items-center g-5">
            <div class="col-lg-6">
                <h2 class="section-title">Ayurveda for everyday balance</h2>
                <p>Ayurveda focuses on natural balance through food, herbs, routine, and mindful living. Yugveda brings this wisdom into simple wellness products that customers can understand and trust.</p>
                <p>Our approach is clean, educational, and practical: clear ingredients, clear benefits, and a customer-first experience.</p>
            </div>
            <div class="col-lg-6">
                <div class="row g-3">
                    <div class="col-sm-6"><div class="feature-card"><h5>Natural Herbs</h5><p class="mb-0">Traditional ingredients selected for daily wellness.</p></div></div>
                    <div class="col-sm-6"><div class="feature-card"><h5>Quality First</h5><p class="mb-0">Focused on consistency, hygiene, and trust.</p></div></div>
                    <div class="col-sm-6"><div class="feature-card"><h5>Modern Design</h5><p class="mb-0">A clean website experience for real customers.</p></div></div>
                    <div class="col-sm-6"><div class="feature-card"><h5>Customer Care</h5><p class="mb-0">Simple enquiry and contact flow for support.</p></div></div>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="section soft-band">
    <div class="container">
        <div class="d-flex justify-content-between align-items-end mb-4 flex-wrap gap-3">
            <div>
                <h2 class="section-title">Featured Products</h2>
                <p class="mb-0">Connect MySQL to show the full dynamic catalogue.</p>
            </div>
            <a href="<%= request.getContextPath() %>/products" class="btn btn-outline-yugveda">View All</a>
        </div>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="product-card">
                    <img src="https://images.unsplash.com/photo-1600428877878-1a0fd85beda0?auto=format&fit=crop&w=900&q=80" alt="Immunity Rasayan">
                    <div class="p-4">
                        <h5>Immunity Rasayan</h5>
                        <p>Daily herbal wellness blend with Amla, Giloy, Tulsi, and Ashwagandha.</p>
                        <span class="price">₹599</span>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="product-card">
                    <img src="https://images.unsplash.com/photo-1611078489935-0cb964de46d6?auto=format&fit=crop&w=900&q=80" alt="Digestive Churna">
                    <div class="p-4">
                        <h5>Digestive Churna</h5>
                        <p>Classic digestive support with Triphala, Jeera, Ajwain, and Saunf.</p>
                        <span class="price">₹249</span>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="product-card">
                    <img src="https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?auto=format&fit=crop&w=900&q=80" alt="Stress Relief Oil">
                    <div class="p-4">
                        <h5>Stress Relief Oil</h5>
                        <p>A calming herbal oil for relaxation and body care routines.</p>
                        <span class="price">₹449</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="section">
    <div class="container">
        <div class="row g-4">
            <div class="col-md-4"><div class="testimonial"><p>"Yugveda feels trustworthy and easy to understand."</p><strong>- Meera S.</strong></div></div>
            <div class="col-md-4"><div class="testimonial"><p>"The product information is clear and beginner friendly."</p><strong>- Arjun P.</strong></div></div>
            <div class="col-md-4"><div class="testimonial"><p>"A modern Ayurvedic brand with a professional look."</p><strong>- Kavya R.</strong></div></div>
        </div>
    </div>
</section>

<section class="section soft-band">
    <div class="container">
        <div class="form-panel p-4 p-md-5">
            <div class="row align-items-center g-4">
                <div class="col-lg-7">
                    <h2 class="section-title">Join the Yugveda wellness list</h2>
                    <p class="mb-0">Newsletter UI is ready. Later you can connect it to a database table or email service.</p>
                </div>
                <div class="col-lg-5">
                    <form class="d-flex gap-2">
                        <input class="form-control" type="email" placeholder="Enter email">
                        <button class="btn btn-yugveda" type="button">Join</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>

<jsp:include page="jsp/footer.jsp" />
