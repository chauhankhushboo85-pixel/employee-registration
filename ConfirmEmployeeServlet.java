
package employee;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/confirmEmployee")
public class ConfirmEmployeeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String identity = request.getParameter("identity");

        if (identity == null || identity.trim().isEmpty()) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Employee identity is required."
            );
            return;
        }

        String sql = "UPDATE employees SET status = 'Confirmed' "
                   + "WHERE identity_no = ? AND status = 'Pending'";

        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, identity);

            int updated = ps.executeUpdate();

            if (updated == 0) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Pending employee not found."
                );
                return;
            }

            response.sendRedirect(
                request.getContextPath() + "/verification"
            );

        } catch (Exception e) {
            throw new ServletException(
                "Unable to confirm employee.", e
            );
        }
    }}