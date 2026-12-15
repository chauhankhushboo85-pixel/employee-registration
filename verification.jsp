
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="employee.Employee" %>
<%@ page import="java.util.List" %>

<%
    List<Employee> employees =
        (List<Employee>) request.getAttribute("employees");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Verification</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 25px;
        }

        h2 {
            text-align: center;
            color: #243447;
            margin-bottom: 25px;
        }

        .table-container {
            width: 100%;
            overflow-x: auto;
            background-color: white;
            padding: 15px;
            border-radius: 8px;
            box-sizing: border-box;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        table {
            width: 100%;
            min-width: 1400px;
            border-collapse: collapse;
            background-color: white;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
            white-space: nowrap;
        }

        th {
            background-color: #24476b;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f6fa;
        }

        tr:hover {
            background-color: #e5eef7;
        }

        .status {
            color: #9a6700;
            background-color: #fff1c2;
            padding: 5px 10px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: bold;
        }

        .empty-message {
            text-align: center;
            padding: 25px;
            color: #555;
            background-color: white;
            border: 1px solid #ddd;
        }

        .back-button {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 18px;
            background-color: #24476b;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .back-button:hover {
            background-color: #18334e;
        }
    </style>
</head>

<body>
  <a href="logout">Logout</a>
    <h2>Employee Verification</h2>

    <div class="table-container">

        <table>
            <thead>
                <tr>
                    <th>Identity No.</th>
                    <th>First Name</th>
                    <th>Middle Name</th>
                    <th>Last Name</th>
                    <th>Designation</th>
                    <th>Gender</th>
                    <th>Date of Birth</th>
                    <th>Mobile</th>
                    <th>Email</th>
                    <th>Directorate</th>
                    <th>Region</th>
                    <th>Employment</th>
                    <th>Validity</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>

                <% if (employees != null && !employees.isEmpty()) {
                    for (Employee e : employees) { %>

                <tr>
                    <td><%= e.identity != null ? e.identity : "" %></td>
                    <td><%= e.firstname != null ? e.firstname : "" %></td>
                    <td><%= e.middlename != null ? e.middlename : "" %></td>
                    <td><%= e.lastname != null ? e.lastname : "" %></td>
                    <td><%= e.designation != null ? e.designation : "" %></td>
                    <td><%= e.gender != null ? e.gender : "" %></td>
                    <td><%= e.dob != null ? e.dob : "" %></td>
                    <td><%= e.mobile != null ? e.mobile : "" %></td>
                    <td><%= e.email != null ? e.email : "" %></td>
                    <td><%= e.directorate != null ? e.directorate : "" %></td>
                    <td><%= e.region != null ? e.region : "" %></td>
                    <td><%= e.employment != null ? e.employment : "" %></td>
                    <td><%= e.validity != null ? e.validity : "" %></td>
                    <td><span class="status">Pending</span></td>
                    <td>
    <form action="<%= request.getContextPath() %>/confirmEmployee"
          method="post">

        <input type="hidden"
               name="identity"
               value="<%= e.identity %>">

        <button type="submit"
                onclick="return confirm('Confirm this employee?');">
            Confirm
        </button>

    </form>
</td>
                </tr>

                <%  }
                   } else { %>

                <tr>
                    <td colspan="15" class="empty-message">
                        No pending employees found.
                    </td>
                </tr>

                <% } %>

            </tbody>
        </table>

    </div>

    <a href="javascript:history.back()" class="back-button">
        Back
    </a>

</body>
</html>