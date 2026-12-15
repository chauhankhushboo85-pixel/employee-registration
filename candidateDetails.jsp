
<%@ page import="employee.Employee" %>
<%@ page import="java.util.List" %>

<%
    List<Employee> candidates =
        (List<Employee>) request.getAttribute("candidates");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Candidate Details</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f3f5f9;
            margin: 0;
            padding: 25px;
        }

        h2 {
            text-align: center;
            color: #24344d;
            margin-bottom: 25px;
        }

        .container {
            background: white;
            padding: 20px;
            border-radius: 10px;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }

        th {
            background: #24344d;
            color: white;
        }

        tr:nth-child(even) {
            background: #f7f9fc;
        }

        input[type="password"] {
            width: 145px;
            padding: 8px;
            border: 1px solid #bbb;
            border-radius: 5px;
            box-sizing: border-box;
        }

        button {
            padding: 9px 15px;
            background: #176b50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #10533e;
        }

        .message {
            text-align: center;
            color: #176b50;
            font-weight: bold;
        }

        .empty {
            text-align: center;
            padding: 20px;
        }
    </style>
</head>

<body>

<h2>Submitted Candidate Details</h2>

<% if ("1".equals(request.getParameter("saved"))) { %>
    <p class="message">Password saved successfully!</p>
<% } %>

<div class="container">

<table>
    <thead>
        <tr>
            <th>Identity No.</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Designation</th>
            <th>Email</th>
            <th>Employment</th>
            <th>Password</th>
            <th>Action</th>
        </tr>
    </thead>

    <tbody>

    <% if (candidates != null && !candidates.isEmpty()) { %>

        <% for (Employee e : candidates) { %>

        <tr>
            <td><%= e.identity %></td>
            <td><%= e.firstname %></td>
            <td><%= e.lastname %></td>
            <td><%= e.designation %></td>
            <td><%= e.email %></td>
            <td><%= e.employment %></td>

            <td>
                <form id="passwordForm<%= e.id %>"
                      action="<%= request.getContextPath() %>/saveCandidatePassword"
                      method="post">

                    <input type="hidden"
                           name="id"
                           value="<%= e.id %>">

                    <input type="password"
                           name="password"
                           placeholder="Enter password"
                           minlength="8"
                           maxlength="128"
                           autocomplete="new-password"
                           required>
                </form>
            </td>

            <td>
                <button type="submit"
                        form="passwordForm<%= e.id %>">
                    Save
                </button>
            </td>
        </tr>

        <% } %>

    <% } else { %>

        <tr>
            <td colspan="8" class="empty">
                No submitted candidates found.
            </td>
        </tr>

    <% } %>

    </tbody>
</table>

</div>

<script>
    document.querySelectorAll("form[id^='passwordForm']")
        .forEach(function(form) {

            form.addEventListener("submit", function() {
                alert("Password form submitted!");
            });

        });
</script>

</body>
</html>
