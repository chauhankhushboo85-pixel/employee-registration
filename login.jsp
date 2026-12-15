
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("username") != null) {
        String role = (String) session.getAttribute("role");

        if ("ADMIN".equals(role)) {
            response.sendRedirect(
                request.getContextPath() + "/adminDashboard.jsp");
        } else if ("OFFICER".equals(role)) {
            response.sendRedirect(
                request.getContextPath() + "/verification");
        } else if ("OPERATOR".equals(role)) {
            response.sendRedirect(
                request.getContextPath() + "/employeeForm.jsp");
        }
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Portal Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #edf2f7;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
        }
        .login-box {
            background: white;
            padding: 32px;
            width: 320px;
            max-width: calc(100% - 64px);
            border-radius: 12px;
            box-shadow: 0 8px 25px #00000015;
        }
        h2 { text-align: center; color: #17365d; }
        label { display: block; margin-top: 16px; }
        input {
            width: 100%;
            box-sizing: border-box;
            padding: 11px;
            margin-top: 7px;
            border: 1px solid #ccd4df;
            border-radius: 6px;
        }
        button {
            width: 100%;
            margin-top: 22px;
            padding: 12px;
            border: none;
            border-radius: 6px;
            color: white;
            background: #1769aa;
            cursor: pointer;
        }
        .error { color: #b42318; text-align: center; }
    </style>
</head>
<body>
 
    <div class="login-box">
        <h2>Employee Portal</h2>
        <p style="text-align:center">Sign in to your account</p>

        <% if ("1".equals(request.getParameter("error"))) { %>
            <p class="error">Invalid username or password.</p>
        <% } else if ("1".equals(request.getParameter("denied"))) { %>
            <p class="error">You are not allowed to access that page.</p>
        <% } %>

        <form action="${pageContext.request.contextPath}/login"
              method="post">
            <label for="username">EMAIL</label>
           <input type="email" id="username" name="username"
       autocomplete="username" required>
            <label for="password">Password</label>
            <input type="password" id="password" name="password"
                   autocomplete="current-password" required>

            <button type="submit">Sign In</button>
        </form>
    </div>
</body>
</html>
