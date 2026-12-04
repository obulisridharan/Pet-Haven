
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login | Pet Haven</title>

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

        .login-header {
            background: #ffffff;
            border-bottom: 1px solid #e5e7df;
        }

        .login-nav {
            width: min(1150px, 92%);
            min-height: 78px;
            margin: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
        }

        .login-brand {
            color: #244a3a;
            font-size: 25px;
            font-weight: 800;
            text-decoration: none;
        }

        .login-brand span {
            color: #c58b43;
        }

        .login-nav-links {
            display: flex;
            align-items: center;
            gap: 24px;
        }

        .login-nav-links a {
            color: #35483d;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
        }

        .login-nav-links a:hover {
            color: #b27b3d;
        }

        .register-link {
            padding: 11px 18px;
            background: #244a3a;
            color: #ffffff !important;
            border-radius: 9px;
        }

        .register-link:hover {
            background: #18382b;
        }

        .login-main {
            width: min(1050px, 92%);
            min-height: calc(100vh - 150px);
            margin: auto;
            padding: 55px 0;
            display: grid;
            grid-template-columns: 1fr 0.85fr;
            align-items: center;
            gap: 55px;
        }

        .login-welcome .eyebrow {
            color: #a36d2f;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
        }

        .login-welcome h1 {
            margin: 18px 0;
            color: #244a3a;
            font-size: clamp(36px, 4vw, 53px);
            line-height: 1.13;
            letter-spacing: -1.5px;
        }

        .login-welcome h1 span {
            color: #b27b3d;
        }

        .login-welcome > p {
            max-width: 420px;
            color: #727a73;
            font-size: 16px;
            line-height: 1.8;
        }

        .welcome-note {
            margin-top: 28px;
            padding: 16px 18px;
            background: #e8f0e9;
            border-left: 4px solid #244a3a;
            border-radius: 8px;
            color: #244a3a;
            line-height: 1.7;
        }

        .login-card {
            padding: 35px;
            background: #ffffff;
            border: 1px solid #e5e7df;
            border-radius: 20px;
            box-shadow: 0 15px 45px rgba(36, 74, 58, 0.09);
        }

        .card-icon {
            width: 52px;
            height: 52px;
            display: grid;
            place-items: center;
            margin-bottom: 20px;
            background: #e8f0e9;
            border-radius: 14px;
            font-size: 25px;
        }

        .login-card h2 {
            margin: 0 0 8px;
            color: #244a3a;
            font-size: 28px;
        }

        .card-subtitle {
            margin: 0 0 24px;
            color: #727a73;
            font-size: 14px;
            line-height: 1.6;
        }

        .login-card label {
            display: block;
            margin: 17px 0 7px;
            color: #29352e;
            font-size: 14px;
            font-weight: 700;
        }

        .login-card input[type="email"],
        .login-card input[type="password"] {
            display: block;
            width: 100%;
            min-height: 47px;
            padding: 12px 14px;
            border: 1px solid #dfe4dc;
            border-radius: 9px;
            background: #ffffff;
            color: #29352e;
            font-size: 14px;
            outline: none;
        }

        .login-card input:focus {
            border-color: #244a3a;
            box-shadow: 0 0 0 3px rgba(36, 74, 58, 0.1);
        }

        .login-submit {
            width: 100%;
            min-height: 48px;
            margin-top: 24px;
            border: none;
            border-radius: 9px;
            background: #244a3a;
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s ease;
        }

        .login-submit:hover {
            background: #18382b;
        }

        .login-message {
            margin: 15px 0;
            padding: 12px 14px;
            border-radius: 9px;
            font-size: 14px;
            line-height: 1.6;
        }

        .login-success {
            background: #e8f0e9;
            color: #244a3a;
        }

        .login-error {
            background: #fff0ed;
            color: #a32d24;
        }

        .login-register {
            margin: 22px 0 0;
            color: #727a73;
            font-size: 14px;
            text-align: center;
        }

        .login-register a {
            color: #244a3a;
            font-weight: 700;
            text-decoration: none;
        }

        .login-register a:hover {
            text-decoration: underline;
        }

        .login-footer {
            padding: 23px 15px;
            background: #18382b;
            color: #e2e9e3;
            font-size: 13px;
            text-align: center;
        }

        .login-footer p {
            margin: 5px 0;
        }

        @media (max-width: 760px) {
            .login-main {
                grid-template-columns: 1fr;
                gap: 30px;
                padding: 38px 0;
            }

            .login-welcome h1 {
                font-size: 40px;
            }

            .login-card {
                padding: 26px;
            }
        }

        @media (max-width: 450px) {
            .login-nav {
                align-items: flex-start;
                flex-direction: column;
                padding: 17px 0;
            }

            .login-nav-links {
                gap: 15px;
            }
        }
    </style>
</head>

<body>

<header class="login-header">
    <div class="login-nav">
        <a class="login-brand"
           href="${pageContext.request.contextPath}/">
            🐾 Pet <span>Haven</span>
        </a>

        <nav class="login-nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a class="register-link"
               href="${pageContext.request.contextPath}/register">
                Create Account
            </a>
        </nav>
    </div>
</header>

<main class="login-main">

    <section class="login-welcome">
        <p class="eyebrow">WELCOME BACK TO PET HAVEN</p>

        <h1>Your next chapter of <span>love</span> starts here.</h1>

        <p>
            Sign in to continue your adoption journey, meet wonderful
            companions, and keep track of your applications.
        </p>

        <div class="welcome-note">
            🐾 Every pet deserves a safe, caring, and loving home.
        </div>
    </section>

    <section class="login-card">
        <div class="card-icon">🐾</div>

        <h2>Welcome back!</h2>
        <p class="card-subtitle">
            Enter your account details to continue.
        </p>

        <% if ("1".equals(request.getParameter("registered"))) { %>
            <p class="login-message login-success">
                Account created successfully. You can log in now.
            </p>
        <% } %>

        <% if (request.getAttribute("error") != null) { %>
            <p class="login-message login-error">
                <%= request.getAttribute("error") %>
            </p>
        <% } %>

        <form method="post"
              action="${pageContext.request.contextPath}/login">

            <label for="email">Email address</label>
            <input
                type="email"
                id="email"
                name="email"
                required
                autocomplete="email"
                maxlength="160"
                placeholder="you@example.com">

            <label for="password">Password</label>
            <input
                type="password"
                id="password"
                name="password"
                required
                autocomplete="current-password"
                placeholder="Enter your password">

            <button class="login-submit" type="submit">
                Log In &rarr;
            </button>
        </form>

        ```jsp
<p class="login-register">
    Don't have an account?
    <a href="${pageContext.request.contextPath}/register">
        Create one
    </a>
</p>

<p class="login-register" style="margin-top: 16px;">
    Managing Pet Haven?
    <a href="${pageContext.request.contextPath}/admin-login">
        Admin Login
    </a>
</p>
```
    </section>

</main>

<footer class="login-footer">
    <p><strong>🐾 Pet Haven</strong></p>
    <p>Adopt with care. Give every pet a loving home.</p>
    <p>&copy; Pet Haven</p>
</footer>

</body>
</html>
```