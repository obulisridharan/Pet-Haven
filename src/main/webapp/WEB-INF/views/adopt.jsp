<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.petadoption.model.Pet" %>
<%@ page import="jakarta.servlet.http.HttpServletResponse" %>
<%
    Pet pet = (Pet) request.getAttribute("pet");

    if (pet == null) {
        response.sendError(
            HttpServletResponse.SC_NOT_FOUND,
            "Pet not found"
        );
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Adopt <%= pet.getName() %> | Pet Haven</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f8f6f0;
            color: #29352e;
            font-family: Arial, Helvetica, sans-serif;
        }

        .adopt-header {
            background: #fff;
            border-bottom: 1px solid #e5e7df;
        }

        .adopt-nav {
            width: min(1150px, 92%);
            min-height: 76px;
            margin: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
        }

        .adopt-brand {
            color: #244a3a;
            font-size: 25px;
            font-weight: 800;
            text-decoration: none;
        }

        .adopt-brand span {
            color: #c58b43;
        }

        .adopt-links {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 22px;
        }

        .adopt-links a {
            color: #35483d;
            font-size: 14px;
            font-weight: 700;
            text-decoration: none;
        }

        .adopt-links a:hover {
            color: #b27b3d;
        }

        .adopt-main {
            width: min(1080px, 92%);
            margin: auto;
            padding: 48px 0 65px;
        }

        .adopt-heading {
            margin-bottom: 30px;
            text-align: center;
        }

        .adopt-eyebrow {
            color: #a36d2f;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
        }

        .adopt-heading h1 {
            margin: 12px 0;
            color: #244a3a;
            font-size: clamp(32px, 4vw, 45px);
            line-height: 1.2;
        }

        .adopt-heading p:last-child {
            color: #727a73;
            line-height: 1.7;
        }

        .adopt-layout {
            display: grid;
            grid-template-columns: 0.85fr 1.15fr;
            align-items: start;
            gap: 30px;
        }

        .pet-summary,
        .adopt-form-card {
            overflow: hidden;
            background: #fff;
            border: 1px solid #e5e7df;
            border-radius: 18px;
            box-shadow: 0 12px 35px rgba(36, 74, 58, 0.07);
        }

        .pet-summary-image {
            display: block;
            width: 100%;
            height: 280px;
            object-fit: cover;
            background: #e8f0e9;
        }

        .pet-summary-content {
            padding: 24px;
        }

        .pet-summary-label {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 30px;
            background: #e8f0e9;
            color: #244a3a;
            font-size: 12px;
            font-weight: 800;
        }

        .pet-summary h2 {
            margin: 13px 0 8px;
            color: #244a3a;
            font-size: 28px;
        }

        .pet-summary p {
            color: #727a73;
            font-size: 14px;
            line-height: 1.8;
        }

        .pet-fact {
            margin-top: 18px;
            padding-top: 15px;
            border-top: 1px solid #e5e7df;
            color: #35483d;
            font-size: 14px;
        }

        .adopt-form-card {
            padding: 30px;
        }

        .adopt-form-card h2 {
            margin: 0 0 8px;
            color: #244a3a;
            font-size: 26px;
        }

        .form-intro {
            margin: 0 0 22px;
            color: #727a73;
            font-size: 14px;
            line-height: 1.7;
        }

        .adopt-form label {
            display: block;
            margin: 18px 0 7px;
            color: #29352e;
            font-size: 14px;
            font-weight: 700;
        }

        .adopt-form input[type="tel"],
        .adopt-form textarea {
            display: block;
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #dfe4dc;
            border-radius: 9px;
            background: #fff;
            color: #29352e;
            font: inherit;
            font-size: 14px;
            outline: none;
        }

        .adopt-form textarea {
            min-height: 100px;
            resize: vertical;
            line-height: 1.6;
        }

        .adopt-form input:focus,
        .adopt-form textarea:focus {
            border-color: #244a3a;
            box-shadow: 0 0 0 3px rgba(36, 74, 58, 0.1);
        }

        .field-hint {
            display: block;
            margin-top: 6px;
            color: #727a73;
            font-size: 12px;
        }

        .adopt-error {
            margin: 15px 0;
            padding: 12px 14px;
            border-radius: 9px;
            background: #fff0ed;
            color: #a32d24;
            font-size: 14px;
            line-height: 1.6;
        }

        .adopt-submit {
            width: 100%;
            margin-top: 24px;
            padding: 14px;
            border: 0;
            border-radius: 9px;
            background: #244a3a;
            color: #fff;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s ease;
        }

        .adopt-submit:hover {
            background: #18382b;
        }

        .adopt-note {
            margin-top: 18px;
            color: #727a73;
            font-size: 12px;
            line-height: 1.7;
            text-align: center;
        }

        .adopt-footer {
            padding: 27px 15px;
            background: #18382b;
            color: #e2e9e3;
            text-align: center;
            font-size: 13px;
        }

        .adopt-footer p {
            margin: 5px 0;
        }

        @media (max-width: 760px) {
            .adopt-nav {
                align-items: flex-start;
                flex-direction: column;
                padding: 17px 0;
            }

            .adopt-layout {
                grid-template-columns: 1fr;
            }

            .pet-summary-image {
                height: 250px;
            }

            .adopt-form-card {
                padding: 23px;
            }
        }
    </style>
</head>

<body>

<header class="adopt-header">
    <div class="adopt-nav">
        <a class="adopt-brand"
           href="${pageContext.request.contextPath}/">
            🐾 Pet <span>Haven</span>
        </a>

        <nav class="adopt-links">
            <a href="${pageContext.request.contextPath}/">Browse Pets</a>
            <a href="${pageContext.request.contextPath}/my-applications">
                My Applications
            </a>
        </nav>
    </div>
</header>

<main class="adopt-main">

    <div class="adopt-heading">
        <p class="adopt-eyebrow">MAKE A DIFFERENCE</p>
        <h1>Give <%= pet.getName() %> a loving home</h1>
        <p>Tell us a little about yourself and the home you can provide.</p>
    </div>

    <div class="adopt-layout">

        <section class="pet-summary">
            <% if (pet.getImageUrl() != null
                    && !pet.getImageUrl().trim().isEmpty()) { %>
                <img class="pet-summary-image"
                     src="<%= pet.getImageUrl() %>"
                     alt="Photo of <%= pet.getName() %>"
                     onerror="this.style.display='none'">
            <% } %>

            <div class="pet-summary-content">
                <span class="pet-summary-label">
                    <%= pet.getSpecies() %>
                </span>

                <h2>Meet <%= pet.getName() %></h2>

                <p>
                    <strong>Breed:</strong>
                    <%= pet.getBreed() == null
                            ? "Not specified"
                            : pet.getBreed() %>
                    <br>

                    <strong>Age:</strong>
                    <%= pet.getAgeYears() %> year(s)
                </p>

                <p>
                    <%= pet.getDescription() == null
                            || pet.getDescription().trim().isEmpty()
                            ? "A wonderful companion is waiting for a loving home."
                            : pet.getDescription() %>
                </p>

                <div class="pet-fact">
                    ♡ Adoption starts with care, patience, and commitment.
                </div>
            </div>
        </section>

        <section class="adopt-form-card">
            <h2>Adoption application</h2>
            <p class="form-intro">
                Complete the details below to submit your application.
            </p>

            <% if (request.getAttribute("error") != null) { %>
                <p class="adopt-error">
                    <%= request.getAttribute("error") %>
                </p>
            <% } %>

            <form class="adopt-form"
                  method="post"
                  action="${pageContext.request.contextPath}/adopt">

                <input type="hidden"
                       name="petId"
                       value="<%= pet.getId() %>">

                <label for="phone">Phone number</label>
                <input type="tel"
                       id="phone"
                       name="phone"
                       required
                       maxlength="30"
                       placeholder="Enter your phone number"
                       autocomplete="tel">

                <label for="address">Home address</label>
                <textarea id="address"
                          name="address"
                          required
                          maxlength="500"
                          rows="3"
                          placeholder="Enter your home address"></textarea>

                <label for="reason">
                    Why would you like to adopt <%= pet.getName() %>?
                </label>
                <textarea id="reason"
                          name="reason"
                          required
                          maxlength="1000"
                          rows="4"
                          placeholder="Tell us about the home you can provide"></textarea>

                <button class="adopt-submit" type="submit">
                    Submit Application &rarr;
                </button>
            </form>

            <p class="adopt-note">
                Please make sure your details are correct before submitting.
                Your application will be handled by the Pet Haven team.
            </p>
        </section>

    </div>
</main>

<footer class="adopt-footer">
    <p><strong>🐾 Pet Haven</strong></p>
    <p>Adopt with care. Give every pet a loving home.</p>
    <p>&copy; Pet Haven</p>
</footer>

</body>
</html>
