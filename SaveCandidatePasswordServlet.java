
package employee;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/saveCandidatePassword")
public class SaveCandidatePasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String idText = request.getParameter("id");
        String password = request.getParameter("password");

        if (idText == null || password == null
                || password.isBlank()) {
            response.sendError(400, "Candidate ID and password are required.");
            return;
        }

        if (password.length() < 8 || password.length() > 128) {
            response.sendError(400,
                "Password must contain 8 to 128 characters.");
            return;
        }

        int id;

        try {
            id = Integer.parseInt(idText);
        } catch (NumberFormatException ex) {
            response.sendError(400, "Invalid candidate ID.");
            return;
        }

        String sql =
            "UPDATE employees SET password_hash = ? WHERE id = ?";

        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String hashedPassword =
                PasswordHash.hashPassword(password);

            ps.setString(1, hashedPassword);
            ps.setInt(2, id);

            int updated = ps.executeUpdate();

            if (updated == 0) {
                response.sendError(404, "Candidate not found.");
                return;
            }

            response.sendRedirect(
                request.getContextPath() + "/candidates?saved=1"
            );

        } catch (Exception e) {
            throw new ServletException(
                "Unable to save candidate password.", e);
        }
    }
}
