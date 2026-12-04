<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.util.Map" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Pets | Pet Haven</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            background: #f8f6f0;
            font-family: Arial, Helvetica, sans-serif;
            color: #29352e;
        }

        .topbar {
            padding: 20px 4%;
            background: #fff;
            border-bottom: 1px solid #e5e7df;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            flex-wrap: wrap;
        }

        .brand {
            color: #244a3a;
            font-size: 23px;
            font-weight: 800;
            text-decoration: none;
        }

        .top-links {
            display: flex;
            gap: 18px;
            flex-wrap: wrap;
        }

        .top-links a {
            color: #244a3a;
            font-weight: bold;
            text-decoration: none;
        }

        .container {
            width: min(1200px, 94%);
            margin: 35px auto;
        }

        h1, h2, h3 { color: #244a3a; }

        .intro { color: #727a73; line-height: 1.7; }

        .panel {
            margin: 25px 0;
            padding: 26px;
            background: #fff;
            border: 1px solid #e5e7df;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(36, 74, 58, 0.06);
        }

        .pet-form {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 17px;
        }

        .field { display: flex; flex-direction: column; gap: 7px; }

        .field.full { grid-column: 1 / -1; }

        label {
            font-size: 14px;
            font-weight: bold;
        }

        input, select, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #dfe4dc;
            border-radius: 8px;
            background: #fff;
            color: #29352e;
            font: inherit;
        }

        textarea { min-height: 90px; resize: vertical; }

        .btn {
            display: inline-block;
            padding: 11px 16px;
            border: 0;
            border-radius: 8px;
            background: #244a3a;
            color: #fff;
            font-weight: bold;
            text-decoration: none;
            cursor: pointer;
            text-align: center;
        }

        .btn:hover { background: #18382b; }

        .btn-secondary { background: #68776d; }
        .btn-warning { background: #a36d2f; }
        .btn-danger { background: #a33425; }

        .pet-list {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .pet-item {
            padding: 20px;
            border: 1px solid #e5e7df;
            border-radius: 13px;
            background: #fff;
            min-width: 0;
        }

        .pet-item h3 { margin-top: 0; }

        .pet-item p {
            overflow-wrap: anywhere;
            color: #68776d;
            line-height: 1.6;
        }

        .pet-image {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 9px;
            background: #e8f0e9;
        }

        .status {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            background: #e8f0e9;
            color: #244a3a;
            font-size: 12px;
            font-weight: bold;
        }

        .status.unavailable {
            background: #fff0ed;
            color: #a33425;
        }

        .actions {
            display: flex;
            flex-wrap: wrap;
            gap: 9px;
            margin-top: 15px;
        }

        .edit-form {
            margin-top: 16px;
            padding-top: 16px;
            border-top: 1px solid #e5e7df;
        }

        .edit-form summary {
            cursor: pointer;
            color: #244a3a;
            font-weight: bold;
        }

        .notice {
            padding: 13px;
            margin: 15px 0;
            border-radius: 8px;
            background: #e8f0e9;
            color: #244a3a;
        }

        .empty {
            padding: 25px;
            border: 1px dashed #b8c8b9;
            border-radius: 12px;
            color: #68776d;
        }

        @media (max-width: 700px) {
            .pet-form, .pet-list { grid-template-columns: 1fr; }
            .field.full { grid-column: auto; }
            .panel { padding: 18px; }
        }
    </style>
</head>

<body>

<header class="topbar">
    <a class="brand" href="${pageContext.request.contextPath}/">
        🐾 Pet Haven
    </a>

    <nav class="top-links">
        <a href="${pageContext.request.contextPath}/admin">Adoption Requests</a>
        <a href="${pageContext.request.contextPath}/">View Website</a>
    </nav>
</header>

<main class="container">
    <h1>Manage Pets</h1>
    <p class="intro">
        Add pets, update their details, and manage which pets are available
        for adoption.
    </p>

    <% if ("1".equals(request.getParameter("success"))) { %>
        <div class="notice">Your changes were saved successfully.</div>
    <% } %>

    <section class="panel">
        <h2>Add a New Pet</h2>

        <form class="pet-form"
              method="post"
              action="${pageContext.request.contextPath}/admin/pets">

            <input type="hidden" name="action" value="add">

            <div class="field">
                <label for="name">Pet Name *</label>
                <input id="name" name="name" maxlength="80" required>
            </div>

            <div class="field">
                <label for="species">Species *</label>
                <input id="species" name="species"
                       placeholder="Dog, Cat, Rabbit..." maxlength="40" required>
            </div>

            <div class="field">
                <label for="breed">Breed</label>
                <input id="breed" name="breed" maxlength="80">
            </div>

            <div class="field">
                <label for="age_years">Age (years)</label>
                <input id="age_years" name="age_years"
                       type="number" min="0" max="100" value="0" required>
            </div>

            <div class="field full">
                <label for="description">Description</label>
                <textarea id="description" name="description"
                          maxlength="1000"></textarea>
            </div>

            <div class="field full">
                <label for="image_url">Photo URL</label>
                <input id="image_url" name="image_url" type="url"
                       maxlength="500"
                       placeholder="https://example.com/pet.jpg">
                <small>For now, enter an image URL. Local photo upload will be added separately.</small>
            </div>

            <div class="field full">
                <button class="btn" type="submit">+ Add Pet</button>
            </div>
        </form>
    </section>

    <section class="panel">
        <h2>Existing Pets</h2>

        <%
            List<Map<String, Object>> pets =
                (List<Map<String, Object>>) request.getAttribute("pets");

            if (pets == null || pets.isEmpty()) {
        %>
            <div class="empty">No pets were found in the database.</div>
        <%
            } else {
                for (Map<String, Object> pet : pets) {
                    long id = ((Number) pet.get("id")).longValue();
                    String name = String.valueOf(pet.get("name"));
                    String species = String.valueOf(pet.get("species"));
                    String breed = pet.get("breed") == null ? "" :
                                   String.valueOf(pet.get("breed"));
                    String description = pet.get("description") == null ? "" :
                                         String.valueOf(pet.get("description"));
                    String imageUrl = pet.get("image_url") == null ? "" :
                                      String.valueOf(pet.get("image_url"));
                    int age = ((Number) pet.get("age_years")).intValue();
                    boolean available = Boolean.TRUE.equals(pet.get("available"));
        %>

        <article class="pet-item">
            <% if (!imageUrl.isBlank()) { %>
                <img class="pet-image"
                     src="<%= imageUrl %>"
                     alt="Pet photo"
                     onerror="this.style.display='none'">
            <% } %>

            <h3><%= name %></h3>
            <p>
                <strong>Species:</strong> <%= species %><br>
                <strong>Breed:</strong>
                <%= breed.isBlank() ? "Not specified" : breed %><br>
                <strong>Age:</strong> <%= age %> year(s)
            </p>

            <p><%= description.isBlank() ? "No description provided." : description %></p>

            <span class="status <%= available ? "" : "unavailable" %>">
                <%= available ? "AVAILABLE" : "UNAVAILABLE / ADOPTED" %>
            </span>

            <details class="edit-form">
                <summary>Edit Pet Details</summary>

                <form class="pet-form"
                      method="post"
                      action="${pageContext.request.contextPath}/admin/pets">

                    <input type="hidden" name="action" value="edit">
                    <input type="hidden" name="id" value="<%= id %>">

                    <div class="field">
                        <label>Name *</label>
                        <input name="name" value="<%= name %>"
                               maxlength="80" required>
                    </div>

                    <div class="field">
                        <label>Species *</label>
                        <input name="species" value="<%= species %>"
                               maxlength="40" required>
                    </div>

                    <div class="field">
                        <label>Breed</label>
                        <input name="breed" value="<%= breed %>" maxlength="80">
                    </div>

                    <div class="field">
                        <label>Age (years)</label>
                        <input name="age_years" type="number"
                               min="0" max="100" value="<%= age %>" required>
                    </div>

                    <div class="field full">
                        <label>Description</label>
                        <textarea name="description"
                                  maxlength="1000"><%= description %></textarea>
                    </div>

                    <div class="field full">
                        <label>Photo URL</label>
                        <input name="image_url" type="url"
                               value="<%= imageUrl %>" maxlength="500">
                    </div>

                    <div class="field full">
                        <button class="btn" type="submit">Save Changes</button>
                    </div>
                </form>
            </details>

            <div class="actions">
                <form method="post"
                      action="${pageContext.request.contextPath}/admin/pets">
                    <input type="hidden" name="action" value="availability">
                    <input type="hidden" name="id" value="<%= id %>">
                    <input type="hidden" name="available"
                           value="<%= available ? "false" : "true" %>">
                    <button class="btn btn-warning" type="submit">
                        <%= available ? "Mark Adopted / Unavailable" : "Mark Available" %>
                    </button>
                </form>

                <form method="post"
                      action="${pageContext.request.contextPath}/admin/pets"
                      onsubmit="return confirm('Delete this pet permanently? This may fail if adoption requests refer to this pet. Mark it unavailable instead to preserve history.');">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="<%= id %>">
                    <button class="btn btn-danger" type="submit">Delete Pet</button>
                </form>
            </div>
        </article>

        <%
                }
            }
        %>
    </section>
</main>

</body>
</html>
