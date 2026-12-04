```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login | Pet Adoption</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 24px;
            background: #f7f3e9;
            font-family: Arial, sans-serif;
            color: #244536;
        }

        .login-card {
            width: 100%;
            max-width: 430px;
            padding: 38px;
            background: #ffffff;
            border: 1px solid #e2e7dc;
            border-radius: 18px;
            box-shadow: 0 12px 35px rgba(36, 69, 54, 0.10);
        }

        .brand {
            text-align: center;
            font-size: 15px;
            font-weight: bold;
            color: #52765d;
            letter-spacing: 1px;
        }

        h1 {
            text-align: center;
            margin: 14px 0 8px;
            font-size: 28px;
        }

        .subtitle {
            text-align: center;
            color: #718075;
            font-size: 14px;
            margin-bottom: 28px;
        }

        label {
            display: block;
            margin: 16px 0 8px;
            font-size: 14px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #d7dfd5;
            border-radius: 9px;
            font-size: 15px;
        }

        input:focus {
            outline: 2px solid #9bbba0;
            border-color: #52765d;
        }

        button {
            width: 100%;
            margin-top: 24px;
            padding: 14px;
            border: none;
            border-radius: 9px;
            background: #244536;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #355e48;
        }

        .error {
            padding: 12px;
            margin-bottom: 16px;
            border-radius: 8px;
            background: #fff0ed;
            color: #a33425;
            font-size: 14px;
        }

        .back-link {
            display: block;
            margin-top: 22px;
            text-align: center;
            color: #52765d;
            text-decoration: none;
            font-size: 14px;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>
    <main class="login-card">
        <div class="brand">PET ADOPTION</div>

        <h1>Admin Login</h1>

        <p class="subtitle">
            Sign in to manage adoption applications.
        </p>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/admin-login"
              method="post">

            <label for="email">Admin Email</label>
            <input type="email"
                   id="email"
                   name="email"
                   placeholder="Enter admin email"
                   autocomplete="username"
                   required>

            <label for="password">Password</label>
            <input type="password"
                   id="password"
                   name="password"
                   placeholder="Enter password"
                   autocomplete="current-password"
                   required>

            <button type="submit">Sign In as Admin</button>
        </form>

        <a class="back-link"
           href="<%= request.getContextPath() %>/login">
            Back to User Login
        </a>
    </main>
</body>
</html>
```