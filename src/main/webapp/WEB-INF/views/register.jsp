<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Register | Pet Haven</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: #f8f6f0;
            font-family: Arial, Helvetica, sans-serif;
            color: #29352e;
        }

        .register-header {
            background: #fff;
            border-bottom: 1px solid #e5e7df;
        }

        .register-nav {
            width: min(1150px, 92%);
            min-height: 78px;
            margin: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
        }

        .register-brand {
            color: #244a3a;
            font-size: 25px;
            font-weight: 800;
            text-decoration: none;
        }

        .register-brand span {
            color: #c58b43;
        }

        .register-nav-links {
            display: flex;
            align-items: center;
            gap: 22px;
        }

        .register-nav-links a {
            color: #35483d;
            font-size: 14px;
            font-weight: 700;
            text-decoration: none;
        }

        .register-nav-links a:hover {
            color: #b27b3d;
        }

        .register-nav-links .nav-button {
            padding: 11px 18px;
            border-radius: 9px;
            background: #244a3a;
            color: #fff;
        }

        .register-nav-links .nav-button:hover {
            background: #18382b;
            color: #fff;
        }

        .register-main {
            width: min(1050px, 92%);
            min-height: calc(100vh - 150px);
            margin: auto;
            padding: 48px 0;
            display: grid;
            grid-template-columns: 1fr 0.9fr;
            align-items: center;
            gap: 55px;
        }

        .register-welcome .eyebrow {
            color: #a36d2f;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
        }

        .register-welcome h1 {
            margin: 17px 0;
            color: #244a3a;
            font-size: clamp(36px, 4vw, 53px);
            line-height: 1.13;
            letter-spacing: -1.5px;
        }

        .register-welcome h1 span {
            color: #b27b3d;
        }

        .register-welcome > p {
            max-width: 430px;
            color: #727a73;
            font-size: 16px;
            line-height: 1.8;
        }

        .register-benefits {
            display: grid;
            gap: 15px;
            margin-top: 27px;
        }

        .benefit {
            display: flex;
            align-items: center;
            gap: 13px;
            padding: 13px;
            background: #e8f0e9;
            border-radius: 11px;
            color: #244a3a;
            font-size: 14px;
            font-weight: 600;
        }

        .benefit-icon {
            display: grid;
            place-items: center;
            flex-shrink: 0;
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: #fff;
            font-size: 19px;
        }

        .register-card {
            padding: 34px;
            background: #fff;
            border: 1px solid #e5e7df;
            border-radius: 20px;
            box-shadow: 0 15px 45px rgba(36, 74, 58, 0.09);
        }

        .register-icon {
            display: grid;
            place-items: center;
            width: 52px;
            height: 52px;
            margin-bottom: 19px;
            background: #e8f0e9;
            border-radius: 14px;
            font-size: 25px;
        }

        .register-card h2 {
            margin: 0 0 8px;
            color: #244a3a;
            font-size: 28px;
        }

        .register-subtitle {
            margin: 0 0 24px;
            color: #727a73;
            font-size: 14px;
            line-height: 1.7;
        }

        .register-card label {
            display: block;
            margin: 17px 0 7px;
            color: #29352e;
            font-size: 14px;
            font-weight: 700;
        }

        .register-card input[type="text"],
        .register-card input[type="email"],
        .register-card input[type="password"] {
            display: block;
            width: 100%;
            min-height: 47px;
            padding: 12px 14px;
            border: 1px solid #dfe4dc;
            border-radius: 9px;
            background: #fff;
            color: #29352e;
            font-size: 14px;
            outline: none;
        }

        .register-card input:focus {
            border-color: #244a3a;
            box-shadow: 0 0 0 3px rgba(36, 74, 58, 0.1);
        }

        .password-hint {
            display: block;
            margin-top: 7px;
            color: #727a73;
            font-size: 12px;
        }

        .register-submit {
            width: 100%;
            min-height: 48px;
            margin-top: 24px;
            border: none;
            border-radius: 9px;
            background: #244a3a;
            color: #fff;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s ease;
        }

        .register-submit:hover {
            background: #18382b;
        }

        .register-error {
            margin: 15px 0;
            padding: 12px 14px;
            border-radius: 9px;
            background: #fff0ed;
            color: #a32d24;
            font-size: 14px;
            line-height: 1.6;
        }

        .register-login {
            margin: 22px 0 0;
            color: #727a73;
            font-size: 14px;
            text-align: center;
        }

        .register-login a {
            color: #244a3a;
            font-weight: 700;
            text-decoration: none;
        }

        .register-login a:hover {
            text-decoration: underline;
        }

        .register-footer {
            padding: 23px 15px;
            background: #18382b;
            color: #e2e9e3;
            font-size: 13px;
            text-align: center;
        }

        .register-footer p {
            margin: 5px 0;
        }

        @media (max-width: 760px) {
            .register-main {
                grid-template-columns: 1fr;
                gap: 30px;
                padding: 38px 0;
            }

            .register-welcome h1 {
                font-size: 40px;
            }

            .register-card {
                padding: 26px;
            }
        }

        @media (max-width: 450px) {
            .register-nav {
                align-items: flex-start;
                flex-direction: column;
                padding: 17px 0;
            }

            .register-nav-links {
                gap: 15px;
            }
        }
    </style>
</head>

<body>

<header class="register-header">
    <div class="register-nav">
        <a class="register-brand"
           href="${pageContext.request.contextPath}/">
            🐾 Pet <span>Haven</span>
        </a>

        <nav class="register-nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a class="nav-button"
               href="${pageContext.request.contextPath}/login">Login</a>
        </nav>
    </div>
</header>

<main class="register-main">

    <section class="register-welcome">
        <p class="eyebrow">JOIN OUR COMMUNITY</p>

        <h1>A little step towards a lot of <span>love.</span></h1>

        <p>
            Create your Pet Haven account and begin your journey towards
            finding a loyal companion. Your future best friend could be
            waiting for you.
        </p>

        <div class="register-benefits">
            <div class="benefit">
                <span class="benefit-icon">🐾</span>
                <span>Discover pets looking for loving homes</span>
            </div>

            <div class="benefit">
                <span class="benefit-icon">♡</span>
                <span>Submit and track adoption applications</span>
            </div>

            <div class="benefit">
                <span class="benefit-icon">🏡</span>
                <span>Take the first step towards a new friendship</span>
            </div>
        </div>
    </section>

    <section class="register-card">
        <div class="register-icon">🐾</div>

        <h2>Create your account</h2>
        <p class="register-subtitle">
            Fill in your details to join the Pet Haven community.
        </p>

        <% if (request.getAttribute("error") != null) { %>
            <p class="register-error">
                <%= request.getAttribute("error") %>
            </p>
        <% } %>

        <form method="post"
              action="${pageContext.request.contextPath}/register">

            <label for="fullName">Full name</label>
            <input
                type="text"
                id="fullName"
                name="fullName"
                required
                maxlength="100"
                autocomplete="name"
                placeholder="Enter your full name">

            <label for="email">Email address</label>
            <input
                type="email"
                id="email"
                name="email"
                required
                maxlength="160"
                autocomplete="email"
                placeholder="you@example.com">

            <label for="password">Password</label>
            <input
                type="password"
                id="password"
                name="password"
                required
                minlength="8"
                autocomplete="new-password"
                placeholder="Create a password">

            <span class="password-hint">
                Use at least 8 characters.
            </span>

            <button class="register-submit" type="submit">
                Create Account &rarr;
            </button>
        </form>

        <p class="register-login">
            Already registered?
            <a href="${pageContext.request.contextPath}/login">Log in</a>
        </p>
    </section>

</main>

<footer class="register-footer">
    <p><strong>🐾 Pet Haven</strong></p>
    <p>Adopt with care. Give every pet a loving home.</p>
    <p>&copy; Pet Haven</p>
</footer>

</body>
</html>
