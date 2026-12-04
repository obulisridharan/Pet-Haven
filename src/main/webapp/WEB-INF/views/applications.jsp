<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.util.Map" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>My Applications | Pet Haven</title>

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

        .app-header {
            background: #fff;
            border-bottom: 1px solid #e5e7df;
        }

        .app-nav {
            width: min(1150px, 92%);
            min-height: 76px;
            margin: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
        }

        .app-brand {
            color: #244a3a;
            font-size: 25px;
            font-weight: 800;
            text-decoration: none;
        }

        .app-brand span {
            color: #c58b43;
        }

        .app-links {
            display: flex;
            align-items: center;
            gap: 24px;
        }

        .app-links a {
            color: #35483d;
            font-size: 14px;
            font-weight: 700;
            text-decoration: none;
        }

        .app-links a:hover {
            color: #b27b3d;
        }

        .app-logout {
            padding: 10px 18px;
            border: 0;
            border-radius: 8px;
            background: #244a3a;
            color: white;
            font-weight: 700;
            cursor: pointer;
        }

        .app-logout:hover {
            background: #18382b;
        }

        .app-main {
            width: min(1100px, 92%);
            min-height: calc(100vh - 160px);
            margin: auto;
            padding: 55px 0 70px;
        }

        .app-eyebrow {
            margin: 0 0 12px;
            color: #a36d2f;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
        }

        .app-main h1 {
            margin: 0;
            color: #244a3a;
            font-size: clamp(32px, 4vw, 44px);
            line-height: 1.2;
        }

        .app-description {
            margin: 14px 0 32px;
            color: #727a73;
            font-size: 16px;
            line-height: 1.7;
        }

        .app-stats {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
            padding: 20px 24px;
            border: 1px solid #e5e7df;
            border-radius: 14px;
            background: #fff;
        }

        .app-stat-icon {
            display: flex;
            width: 48px;
            height: 48px;
            flex-shrink: 0;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            background: #e8f0e9;
            font-size: 24px;
        }

        .app-stat-label {
            color: #727a73;
            font-size: 13px;
        }

        .app-stat-value {
            margin-top: 5px;
            color: #244a3a;
            font-size: 21px;
            font-weight: 800;
        }

        .app-table-card {
            overflow: hidden;
            border: 1px solid #e5e7df;
            border-radius: 16px;
            background: #fff;
            box-shadow: 0 12px 35px rgba(36, 74, 58, 0.06);
        }

        .app-table-heading {
            padding: 22px 25px;
            border-bottom: 1px solid #e5e7df;
        }

        .app-table-heading h2 {
            margin: 0;
            color: #244a3a;
            font-size: 19px;
        }

        .app-table-heading p {
            margin: 7px 0 0;
            color: #727a73;
            font-size: 13px;
        }

        .app-table-wrap {
            width: 100%;
            overflow-x: auto;
        }

        .app-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .app-table th {
            padding: 17px 22px;
            background: #f3f5ef;
            color: #526257;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            white-space: nowrap;
        }

        .app-table td {
            padding: 20px 22px;
            border-bottom: 1px solid #edf0e9;
            color: #48554b;
            font-size: 14px;
            white-space: nowrap;
        }

        .app-table tbody tr:last-child td {
            border-bottom: none;
        }

        .app-table tbody tr:hover {
            background: #fbfcf8;
        }

        .app-number {
            color: #244a3a;
            font-weight: 800;
        }

        .app-pet-name {
            color: #29352e;
            font-weight: 700;
        }

        .app-status {
            display: inline-block;
            padding: 7px 12px;
            border-radius: 30px;
            background: #fff2d9;
            color: #8a5a13;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        .app-status-approved {
            background: #e0f4e5;
            color: #23683a;
        }

        .app-status-rejected {
            background: #fde8e6;
            color: #a32d24;
        }

        .app-empty {
            padding: 55px 20px;
            text-align: center;
        }

        .app-empty-icon {
            font-size: 42px;
        }

        .app-empty h3 {
            margin: 15px 0 8px;
            color: #244a3a;
            font-size: 22px;
        }

        .app-empty p {
            margin: 0 0 22px;
            color: #727a73;
            line-height: 1.7;
        }

        .app-find-button {
            display: inline-block;
            padding: 13px 22px;
            border-radius: 9px;
            background: #244a3a;
            color: white;
            font-size: 14px;
            font-weight: 700;
            text-decoration: none;
        }

        .app-find-button:hover {
            background: #18382b;
        }

        .app-footer {
            padding: 27px 15px;
            background: #18382b;
            color: #e2e9e3;
            text-align: center;
            font-size: 13px;
        }

        .app-footer p {
            margin: 5px 0;
        }

        @media (max-width: 650px) {
            .app-nav {
                align-items: flex-start;
                flex-direction: column;
                padding: 17px 0;
            }

            .app-links {
                flex-wrap: wrap;
                gap: 15px;
            }

            .app-main {
                padding-top: 35px;
            }

            .app-stats {
                padding: 16px;
            }

            .app-table th,
            .app-table td {
                padding: 15px;
            }
        }
    </style>
</head>

<body>

<header class="app-header">
    <div class="app-nav">
        <a class="app-brand"
           href="${pageContext.request.contextPath}/">
            🐾 Pet <span>Haven</span>
        </a>

        <nav class="app-links">
            <a href="${pageContext.request.contextPath}/">
                Browse Pets
            </a>

            <form method="post"
                  action="${pageContext.request.contextPath}/logout"
                  style="margin: 0;">
                <button class="app-logout" type="submit">
                    Logout
                </button>
            </form>
        </nav>
    </div>
</header>

<main class="app-main">

    <p class="app-eyebrow">YOUR ADOPTION JOURNEY</p>

    <h1>My adoption applications</h1>

    <p class="app-description">
        Every application brings you one step closer to a new best friend.
        Track your adoption requests below.
    </p>

    <%
        List<Map<String, Object>> rows =
            (List<Map<String, Object>>) request.getAttribute("applications");

        int applicationCount = (rows == null) ? 0 : rows.size();
    %>

    <section class="app-stats">
        <div class="app-stat-icon">🐾</div>
        <div>
            <div class="app-stat-label">Total applications submitted</div>
            <div class="app-stat-value"><%= applicationCount %></div>
        </div>
    </section>

    <section class="app-table-card">

        <div class="app-table-heading">
            <h2>Application history</h2>
            <p>Review the current status of your adoption requests.</p>
        </div>

        <div class="app-table-wrap">
            <table class="app-table">
                <thead>
                    <tr>
                        <th>Application #</th>
                        <th>Pet</th>
                        <th>Status</th>
                        <th>Submitted</th>
                    </tr>
                </thead>

                <tbody>
                <% if (rows == null || rows.isEmpty()) { %>

                    <tr>
                        <td colspan="4">
                            <div class="app-empty">
                                <div class="app-empty-icon">🐶</div>
                                <h3>No applications yet</h3>
                                <p>
                                    Your future best friend is waiting.
                                    Browse our pets to get started.
                                </p>
                                <a class="app-find-button"
                                   href="${pageContext.request.contextPath}/">
                                    Find Your Best Friend
                                </a>
                            </div>
                        </td>
                    </tr>

                <% } else {
                    for (Map<String, Object> r : rows) {
                        String status = String.valueOf(r.get("status"));
                        String statusClass = "";

                        if ("APPROVED".equalsIgnoreCase(status)) {
                            statusClass = "app-status-approved";
                        } else if ("REJECTED".equalsIgnoreCase(status)) {
                            statusClass = "app-status-rejected";
                        }
                %>

                    <tr>
                        <td class="app-number">
                            #<%= r.get("id") %>
                        </td>

                        <td class="app-pet-name">
                            <%= r.get("petName") %>
                        </td>

                        <td>
                            <span class="app-status <%= statusClass %>">
                                <%= status %>
                            </span>
                        </td>

                        <td>
                            <%= r.get("createdAt") %>
                        </td>
                    </tr>

                <%  }
                   }
                %>
                </tbody>
            </table>
        </div>
    </section>

</main>

<footer class="app-footer">
    <p><strong>🐾 Pet Haven</strong></p>
    <p>Every pet deserves a loving home.</p>
    <p>&copy; Pet Haven</p>
</footer>

</body>
</html>