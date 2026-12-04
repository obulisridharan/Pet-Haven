<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,com.petadoption.model.Pet" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Pet Haven | Find Your Best Friend</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">

    <style>
        /* Homepage-specific design */
        .site-header {
            position: sticky;
            top: 0;
            z-index: 10;
            background: rgba(255, 255, 255, 0.96);
            box-shadow: 0 3px 18px rgba(24, 56, 43, 0.06);
        }

        .site-header-inner {
            max-width: 1180px;
            width: 92%;
            min-height: 78px;
            margin: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 22px;
        }

        .brand {
            font-size: 25px;
            font-weight: 800;
            color: #244a3a;
            white-space: nowrap;
        }

        .brand span {
            color: #c58b43;
        }

        .site-nav {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            flex-wrap: wrap;
            gap: 20px;
        }

        .site-nav > a:not(.nav-cta) {
            color: #35483d;
            font-size: 14px;
            font-weight: 600;
        }

        .site-nav > a:hover {
            color: #b27b3d;
        }

        .nav-cta,
        .primary-btn {
            display: inline-flex;
            justify-content: center;
            align-items: center;
            gap: 8px;
            padding: 13px 21px;
            background: #244a3a;
            color: #fff;
            border-radius: 9px;
            font-weight: 700;
            border: 1px solid #244a3a;
            transition: 0.2s ease;
        }

        .nav-cta:hover,
        .primary-btn:hover {
            background: #18382b;
            color: #fff;
            transform: translateY(-2px);
        }

        .inline-form {
            display: inline;
            width: auto;
            margin: 0;
        }

        .logout-btn {
            border: 0;
            padding: 0;
            background: transparent;
            color: #35483d;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

        .logout-btn:hover {
            background: transparent;
            color: #b27b3d;
            transform: none;
        }

        .welcome-label {
            color: #68776d;
            font-size: 14px;
        }

        .hero-section {
            padding: 65px 0;
            background: linear-gradient(125deg, #f8f6f0 0%, #edf2e9 100%);
        }

        .hero-inner {
            width: min(1180px, 92%);
            margin: auto;
            display: grid;
            grid-template-columns: 1fr 0.9fr;
            align-items: center;
            gap: 55px;
        }

        .hero-copy .eyebrow {
            color: #a36d2f;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
        }

        .hero-copy h1 {
            margin: 16px 0;
            color: #244a3a;
            font-size: clamp(40px, 5vw, 66px);
            line-height: 1.08;
            letter-spacing: -2px;
        }

        .hero-copy h1 span {
            color: #b27b3d;
        }

        .hero-copy > p:not(.eyebrow) {
            max-width: 510px;
            color: #68776d;
            font-size: 17px;
            line-height: 1.8;
        }

        .hero-actions {
            display: flex;
            align-items: center;
            gap: 14px;
            flex-wrap: wrap;
            margin-top: 28px;
        }

        .secondary-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 13px 21px;
            border: 1px solid #244a3a;
            border-radius: 9px;
            color: #244a3a;
            font-weight: 700;
        }

        .secondary-btn:hover {
            background: #e8f0e9;
        }

        .hero-image-wrap {
            position: relative;
        }

        .hero-image {
            display: block;
            width: 100%;
            height: 420px;
            object-fit: cover;
            border-radius: 25px;
            box-shadow: 0 20px 50px rgba(36, 74, 58, 0.16);
        }

        .hero-note {
            position: absolute;
            left: -18px;
            bottom: 22px;
            padding: 14px 19px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(36, 74, 58, 0.12);
            color: #244a3a;
            font-weight: 700;
        }

        .pets-section {
            padding: 75px 0;
            background: #fff;
        }

        .pets-inner {
            width: min(1180px, 92%);
            margin: auto;
        }

        .pets-heading {
            margin-bottom: 36px;
            text-align: center;
        }

        .pets-heading .eyebrow {
            color: #a36d2f;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
        }

        .pets-heading h2 {
            margin: 9px 0;
            color: #244a3a;
            font-size: clamp(30px, 4vw, 43px);
        }

        .pets-heading p {
            color: #727a73;
        }

        .pet-grid-new {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 26px;
        }

        .pet-card-new {
            overflow: hidden;
            background: #fff;
            border: 1px solid #e5e7df;
            border-radius: 18px;
            transition: transform 0.25s ease, box-shadow 0.25s ease;
        }

        .pet-card-new:hover {
            transform: translateY(-6px);
            box-shadow: 0 15px 35px rgba(36, 74, 58, 0.12);
        }

        .pet-photo {
            position: relative;
            height: 245px;
            overflow: hidden;
            background: #e8f0e9;
        }

        .pet-photo img {
            display: block;
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.35s ease;
        }

        .pet-card-new:hover .pet-photo img {
            transform: scale(1.04);
        }

        .pet-type {
            position: absolute;
            top: 14px;
            left: 14px;
            padding: 6px 12px;
            border-radius: 30px;
            background: #fff;
            color: #244a3a;
            font-size: 12px;
            font-weight: 800;
        }

        .pet-details {
            padding: 22px;
        }

        .pet-details h3 {
            margin: 0 0 6px;
            color: #244a3a;
            font-size: 23px;
        }

        .pet-meta {
            margin: 0 0 13px;
            color: #8a7560;
            font-size: 13px;
            font-weight: 700;
        }

        .pet-description {
            min-height: 48px;
            color: #727a73;
            font-size: 14px;
            line-height: 1.7;
        }

        .pet-adopt-link {
            display: block;
            margin-top: 18px;
            padding: 12px;
            background: #244a3a;
            color: #fff;
            border-radius: 9px;
            text-align: center;
            font-weight: 700;
        }

        .pet-adopt-link:hover {
            background: #18382b;
            color: #fff;
        }

        .empty-state {
            grid-column: 1 / -1;
            padding: 45px 20px;
            border: 1px dashed #b8c8b9;
            border-radius: 16px;
            background: #f8f6f0;
            text-align: center;
        }

        .empty-state h3 {
            color: #244a3a;
        }

        .empty-state p {
            color: #727a73;
        }

        .bottom-cta {
            padding: 48px 20px;
            background: #e8f0e9;
            text-align: center;
        }

        .bottom-cta h2 {
            margin: 0 0 12px;
            color: #244a3a;
            font-size: 30px;
        }

        .bottom-cta p {
            margin-bottom: 22px;
            color: #68776d;
        }

        .site-footer {
            padding: 32px 20px;
            background: #18382b;
            color: #fff;
            text-align: center;
        }

        .site-footer strong {
            font-size: 22px;
        }

        .site-footer p {
            margin: 7px 0;
            color: #e0e9e1;
            font-size: 14px;
        }

        @media (max-width: 850px) {
            .site-header-inner {
                padding: 16px 0;
                align-items: flex-start;
                flex-direction: column;
            }

            .site-nav {
                justify-content: flex-start;
                gap: 14px;
            }

            .hero-inner {
                grid-template-columns: 1fr;
                gap: 30px;
            }

            .hero-image {
                height: 340px;
            }

            .hero-note {
                left: 12px;
            }

            .pet-grid-new {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 560px) {
            .hero-section {
                padding: 45px 0;
            }

            .hero-copy h1 {
                font-size: 43px;
            }

            .hero-image {
                height: 270px;
            }

            .pet-grid-new {
                grid-template-columns: 1fr;
            }

            .pet-photo {
                height: 260px;
            }

            .pets-section {
                padding: 50px 0;
            }
        }
    </style>
</head>

<body>

<header class="site-header">
    <div class="site-header-inner">
        <a class="brand"
           href="${pageContext.request.contextPath}/">🐾 Pet <span>Haven</span></a>

        <nav class="site-nav">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/#pets">Find Pets</a>

            <% if (session.getAttribute("userId") == null) { %>
                <a href="${pageContext.request.contextPath}/login">Login</a>
                <a class="nav-cta"
                   href="${pageContext.request.contextPath}/register">Join Us</a>
            <% } else { %>
                <span class="welcome-label">
                    Hello, <%= session.getAttribute("userName") %>
                </span>

                <a href="${pageContext.request.contextPath}/my-applications">
                    My Applications
                </a>

                <% if ("ADMIN".equals(session.getAttribute("userRole"))) { %>
                    <a href="${pageContext.request.contextPath}/admin">Admin</a>
                <% } %>

                <form class="inline-form" method="post"
                      action="${pageContext.request.contextPath}/logout">
                    <button class="logout-btn" type="submit">Logout</button>
                </form>
            <% } %>
        </nav>
    </div>
</header>

<main>
    <section class="hero-section">
        <div class="hero-inner">
            <div class="hero-copy">
                <p class="eyebrow">A HOME FOR EVERY HEART</p>

                <h1>Find your new <span>best friend.</span></h1>

                <p>
                    Love comes with four paws, a wagging tail, or a gentle
                    purr. Meet wonderful pets waiting for a family to call
                    their own.
                </p>

                <div class="hero-actions">
                    <a class="primary-btn" href="#pets">Meet Our Pets &rarr;</a>
                    <a class="secondary-btn"
                       href="${pageContext.request.contextPath}/register">
                        Get Started
                    </a>
                </div>
            </div>

            <div class="hero-image-wrap">
                <img class="hero-image"
                     src="https://images.unsplash.com/photo-1450778869180-41d0601e046e?auto=format&fit=crop&w=1100&q=85"
                     alt="Happy dogs enjoying time together"
                     onerror="this.style.display='none'">

                <div class="hero-note">♡ Find love. Adopt a friend.</div>
            </div>
        </div>
    </section>

    <section class="pets-section" id="pets">
        <div class="pets-inner">
            <div class="pets-heading">
                <p class="eyebrow">MEET YOUR NEW COMPANION</p>
                <h2>Friends waiting for you</h2>
                <p>Your new best friend could be just one click away.</p>
            </div>

            <div class="pet-grid-new">
                <%
                    List<Pet> pets = (List<Pet>) request.getAttribute("pets");

                    if (pets == null || pets.isEmpty()) {
                %>
                    <div class="empty-state">
                        <h3>No pets available just yet</h3>
                        <p>Please check again soon. Your new friend may arrive any day.</p>
                    </div>
                <%
                    } else {
                        for (Pet p : pets) {
                %>
                    <article class="pet-card-new">
                        <div class="pet-photo">
                            <% if (p.getImageUrl() != null
                                    && !p.getImageUrl().trim().isEmpty()) { %>
                                <img src="<%= p.getImageUrl() %>"
                                     alt="Photo of <%= p.getName() %>"
                                     loading="lazy"
                                     onerror="this.style.display='none'">
                            <% } %>

                            <span class="pet-type"><%= p.getSpecies() %></span>
                        </div>

                        <div class="pet-details">
                            <h3><%= p.getName() %></h3>

                            <p class="pet-meta">
                                <%= p.getBreed() == null
                                        ? "Breed not specified"
                                        : p.getBreed() %>
                                &middot;
                                <%= p.getAgeYears() %>
                                year(s) old
                            </p>

                            <p class="pet-description">
                                <%= p.getDescription() == null
                                        || p.getDescription().trim().isEmpty()
                                        ? "A lovely companion is waiting to meet you."
                                        : p.getDescription() %>
                            </p>

                            <a class="pet-adopt-link"
                               href="${pageContext.request.contextPath}/adopt?petId=<%= p.getId() %>">
                                Meet <%= p.getName() %> &rarr;
                            </a>
                        </div>
                    </article>
                <%
                        }
                    }
                %>
            </div>
        </div>
    </section>

    <section class="bottom-cta">
        <h2>Ready to make a difference?</h2>
        <p>A loving home can change an animal's whole world.</p>
        <a class="primary-btn"
           href="${pageContext.request.contextPath}/register">
            Start Your Adoption Journey
        </a>
    </section>
</main>

<footer class="site-footer">
    <strong>🐾 Pet Haven</strong>
    <p>Adopt with care. Give every pet a loving home.</p>
    <p>&copy; Pet Haven. Every paw deserves love.</p>
</footer>

</body>
</html>
