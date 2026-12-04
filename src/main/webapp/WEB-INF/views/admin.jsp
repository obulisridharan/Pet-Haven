<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.util.Map" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Dashboard | Pet Haven</title>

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

        .admin-header {
            background: #fff;
            border-bottom: 1px solid #e5e7df;
        }

        .admin-nav {
            width: min(1250px, 94%);
            min-height: 76px;
            margin: auto;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
        }

        .admin-brand {
            color: #244a3a;
            font-size: 25px;
            font-weight: 800;
            text-decoration: none;
            white-space: nowrap;
        }

        .admin-brand span {
            color: #c58b43;
        }

        .admin-links {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 22px;
        }

        .admin-links a {
            color: #35483d;
            font-size: 14px;
            font-weight: 700;
            text-decoration: none;
        }

        .admin-links a:hover {
            color: #b27b3d;
        }

        .admin-main {
            width: min(1250px, 94%);
            min-height: calc(100vh - 160px);
            margin: auto;
            padding: 45px 0 65px;
        }

        .admin-eyebrow {
            margin: 0 0 12px;
            color: #a36d2f;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
        }

        .admin-heading h1 {
            margin: 0;
            color: #244a3a;
            font-size: clamp(30px, 4vw, 43px);
            line-height: 1.2;
        }

        .admin-heading p:last-child {
            margin: 13px 0 28px;
            color: #727a73;
            line-height: 1.7;
        }

        .admin-notice {
            margin: 18px 0;
            padding: 14px 17px;
            border-radius: 10px;
            font-size: 14px;
            line-height: 1.6;
        }

        .admin-success {
            border: 1px solid #cce8d1;
            background: #eaf7ed;
            color: #236638;
        }

        .admin-error {
            border: 1px solid #f1cfca;
            background: #fff0ed;
            color: #a32d24;
        }

        .admin-summary {
            display: flex;
            align-items: center;
            gap: 16px;
            margin: 25px 0;
            padding: 22px 25px;
            border: 1px solid #e5e7df;
            border-radius: 15px;
            background: #fff;
        }

        .admin-summary-icon {
            display: flex;
            width: 52px;
            height: 52px;
            flex-shrink: 0;
            align-items: center;
            justify-content: center;
            border-radius: 13px;
            background: #e8f0e9;
            font-size: 25px;
        }

        .admin-summary-label {
            color: #727a73;
            font-size: 13px;
        }

        .admin-summary-value {
            margin-top: 5px;
            color: #244a3a;
            font-size: 24px;
            font-weight: 800;
        }

        .admin-table-card {
            overflow: hidden;
            border: 1px solid #e5e7df;
            border-radius: 16px;
            background: #fff;
            box-shadow: 0 12px 35px rgba(36, 74, 58, 0.06);
        }

        .admin-table-heading {
            padding: 23px 25px;
            border-bottom: 1px solid #e5e7df;
        }

        .admin-table-heading h2 {
            margin: 0;
            color: #244a3a;
            font-size: 20px;
        }

        .admin-table-heading p {
            margin: 7px 0 0;
            color: #727a73;
            font-size: 13px;
            line-height: 1.6;
        }

        .admin-table-wrap {
            width: 100%;
            overflow-x: auto;
        }

        .admin-table {
            width: 100%;
            min-width: 1050px;
            border-collapse: collapse;
            text-align: left;
        }

        .admin-table th {
            padding: 17px 18px;
            background: #f3f5ef;
            color: #526257;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            white-space: nowrap;
        }

        .admin-table td {
            padding: 20px 18px;
            border-bottom: 1px solid #edf0e9;
            color: #48554b;
            font-size: 13px;
            line-height: 1.7;
            vertical-align: top;
        }

        .admin-table tbody tr:last-child td {
            border-bottom: none;
        }

        .admin-table tbody tr:hover {
            background: #fbfcf8;
        }

        .admin-table strong {
            color: #29352e;
        }

        .admin-table small {
            display: inline-block;
            max-width: 220px;
            color: #727a73;
            overflow-wrap: anywhere;
        }

        .admin-reason {
            min-width: 180px;
            max-width: 270px;
            overflow-wrap: anywhere;
        }

        .admin-status {
            display: inline-block;
            padding: 6px 11px;
            border-radius: 30px;
            background: #fff2d9;
            color: #8a5a13;
            font-size: 11px;
            font-weight: 800;
            text-transform: uppercase;
        }

        .admin-status-approved {
            background: #e0f4e5;
            color: #23683a;
        }

        .admin-status-rejected {
            background: #fde8e6;
            color: #a32d24;
        }

        .admin-update-form {
            min-width: 135px;
            margin: 0;
        }

        .admin-update-form label {
            display: block;
            margin-bottom: 10px;
            color: #526257;
            font-size: 12px;
            font-weight: 700;
        }

        .admin-update-form select {
            display: block;
            width: 100%;
            margin-top: 6px;
            padding: 10px;
            border: 1px solid #dfe4dc;
            border-radius: 8px;
            background: #fff;
            color: #29352e;
            font-size: 13px;
        }

        .admin-update-form select:focus {
            border-color: #244a3a;
            outline: 2px solid #e8f0e9;
        }

        .admin-save {
            width: 100%;
            padding: 11px 12px;
            border: none;
            border-radius: 8px;
            background: #244a3a;
            color: #fff;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
        }

        .admin-save:hover {
            background: #18382b;
        }

        .admin-empty {
            padding: 55px 20px;
            text-align: center;
        }

        .admin-empty-icon {
            font-size: 42px;
        }

        .admin-empty h3 {
            margin: 15px 0 8px;
            color: #244a3a;
            font-size: 22px;
        }

        .admin-empty p {
            margin: 0;
            color: #727a73;
            line-height: 1.7;
        }

        .admin-back {
            display: inline-block;
            margin-top: 25px;
            color: #244a3a;
            font-size: 14px;
            font-weight: 700;
            text-decoration: none;
        }

        .admin-back:hover {
            color: #a36d2f;
        }

        .admin-footer {
            padding: 27px 15px;
            background: #18382b;
            color: #e2e9e3;
            text-align: center;
            font-size: 13px;
        }

        .admin-footer p {
            margin: 5px 0;
        }

        @media (max-width: 650px) {
            .admin-nav {
                align-items: flex-start;
                flex-direction: column;
                padding: 17px 0;
            }

            .admin-links {
                gap: 15px;
            }

            .admin-main {
                padding-top: 32px;
            }

            .admin-summary {
                padding: 17px;
            }

            .admin-table th,
            .admin-table td {
                padding: 14px;
            }
        }
    </style>
</head>

<body>

<header class="admin-header">
    <div class="admin-nav">
        <a class="admin-brand"
           href="${pageContext.request.contextPath}/">
            🐾 Pet <span>Haven</span>
        </a>

        <nav class="admin-links">
            <a href="${pageContext.request.contextPath}/">
                Public Website
            </a>

            <a href="${pageContext.request.contextPath}/admin">
                Admin Dashboard
            </a>

            <a href="${pageContext.request.contextPath}/admin/pets">
                Manage Pets
            </a>
        </nav>
    </div>
</header>

<main class="admin-main">

    <section class="admin-heading">
        <p class="admin-eyebrow">ADMINISTRATION</p>

        <h1>Adoption Request Management</h1>

        <p>
            Review applications, learn about potential pet owners,
            and manage each adoption request.
        </p>
    </section>

    <%
        List<Map<String, Object>> rows =
            (List<Map<String, Object>>) request.getAttribute("requests");

        String message = (String) request.getAttribute("message");
        String error = (String) request.getAttribute("error");

        int requestCount = (rows == null) ? 0 : rows.size();
    %>

    <% if (message != null) { %>
        <div class="admin-notice admin-success">
            <%= message %>
        </div>
    <% } %>

    <% if (error != null) { %>
        <div class="admin-notice admin-error">
            <%= error %>
        </div>
    <% } %>

    <section class="admin-summary">
        <div class="admin-summary-icon">📋</div>
        <div>
            <div class="admin-summary-label">
                Total adoption requests
            </div>
            <div class="admin-summary-value">
                <%= requestCount %>
            </div>
        </div>
    </section>

    <section class="admin-table-card">

        <div class="admin-table-heading">
            <h2>Adoption applications</h2>
            <p>
                Review applicant details and update the status
                using the controls in the last column.
            </p>
        </div>

        <div class="admin-table-wrap">
            <table class="admin-table">
                <thead>
                    <tr>
                        <th>Application ID</th>
                        <th>Applicant</th>
                        <th>Pet</th>
                        <th>Contact Details</th>
                        <th>Reason for Adoption</th>
                        <th>Current Status</th>
                        <th>Update Status</th>
                    </tr>
                </thead>

                <tbody>
                    <% if (rows == null || rows.isEmpty()) { %>
                        <tr>
                            <td colspan="7">
                                <div class="admin-empty">
                                    <div class="admin-empty-icon">🐾</div>
                                    <h3>No applications yet</h3>
                                    <p>
                                        Adoption applications will appear here
                                        when users submit their requests.
                                    </p>
                                </div>
                            </td>
                        </tr>
                    <% } else {
                        for (Map<String, Object> r : rows) {
                            String currentStatus =
                                String.valueOf(r.get("status"));

                            String statusClass = "";

                            if ("APPROVED".equalsIgnoreCase(currentStatus)) {
                                statusClass = "admin-status-approved";
                            } else if ("REJECTED".equalsIgnoreCase(currentStatus)) {
                                statusClass = "admin-status-rejected";
                            }
                    %>

                        <tr>
                            <td>
                                <strong>#<%= r.get("id") %></strong>
                            </td>

                            <td>
                                <strong><%= r.get("full_name") %></strong>
                                <br>
                                <small><%= r.get("email") %></small>
                            </td>

                            <td>
                                <strong><%= r.get("pet_name") %></strong>
                            </td>

                            <td>
                                <strong><%= r.get("phone") %></strong>
                                <br>
                                <small><%= r.get("address") %></small>
                            </td>

                            <td class="admin-reason">
                                <%= r.get("reason") %>
                            </td>

                            <td>
                                <span class="admin-status <%= statusClass %>">
                                    <%= currentStatus %>
                                </span>
                            </td>

                            <td>
                                <form class="admin-update-form"
                                      method="post"
                                      action="${pageContext.request.contextPath}/admin">

                                    <input type="hidden"
                                           name="requestId"
                                           value="<%= r.get("id") %>">

                                    <label>
                                        Status

                                        <select name="status" required>
                                            <option value="PENDING"
                                                <%= "PENDING".equalsIgnoreCase(currentStatus)
                                                    ? "selected" : "" %>>
                                                Pending
                                            </option>

                                            <option value="APPROVED"
                                                <%= "APPROVED".equalsIgnoreCase(currentStatus)
                                                    ? "selected" : "" %>>
                                                Approved
                                            </option>

                                            <option value="REJECTED"
                                                <%= "REJECTED".equalsIgnoreCase(currentStatus)
                                                    ? "selected" : "" %>>
                                                Rejected
                                            </option>
                                        </select>
                                    </label>

                                    <button class="admin-save" type="submit">
                                        Save Status
                                    </button>
                                </form>
                            </td>
                        </tr>

                    <%  }
                       }
                    %>
                </tbody>
            </table>
        </div>
    </section>

    <a class="admin-back"
       href="${pageContext.request.contextPath}/">
        &larr; Back to Pet Haven
    </a>

</main>

<footer class="admin-footer">
    <p><strong>🐾 Pet Haven</strong></p>
    <p>Adopt with care. Give every pet a loving home.</p>
    <p>&copy; Pet Haven</p>
</footer>

</body>
</html>
