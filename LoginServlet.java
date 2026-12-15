
package employee;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("username");
        String password = request.getParameter("password");

        String sql = "SELECT id, name, email, password_hash, role "
                   + "FROM portal_users WHERE email = ?";

        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String storedPassword = rs.getString("password_hash");

                    if (PasswordHash.verifyPassword(
                            password, storedPassword)) {

                        String role = rs.getString("role");

                        HttpSession session = request.getSession();
                        session.setAttribute("userId", rs.getInt("id"));
                        session.setAttribute("username", rs.getString("name"));
                        session.setAttribute("email", rs.getString("email"));
                        session.setAttribute("role", role);

                        if ("ADMIN".equals(role)) {
                            response.sendRedirect(
                                request.getContextPath() + "/form.jsp");

                        } else if ("OFFICER".equals(role)) {
                            response.sendRedirect(
                                request.getContextPath() + "/verification");

                        }  else if ("OPERATOR".equals(role)) {
                            response.sendRedirect(
                                    request.getContextPath() + "/candidates");
         

                        } else {
                            session.invalidate();
                            response.sendRedirect(
                                request.getContextPath() + "/login.jsp?error=1");
                        }

                    } else {
                        response.sendRedirect(
                            request.getContextPath() + "/login.jsp?error=1");
                    }

                } else {
                    response.sendRedirect(
                        request.getContextPath() + "/login.jsp?error=1");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Login failed. Please try again.");
        }
    }
}
