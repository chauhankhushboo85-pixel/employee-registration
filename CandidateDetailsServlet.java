package employee;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;

@WebServlet("/candidates")
public class CandidateDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Employee> candidates = new ArrayList<>();

        String sql = "SELECT id, identity_no, firstname, lastname, "
                + "designation, email, employment "
                + "FROM employees "
                + "WHERE status = 'Confirmed' "
                + "ORDER BY id DESC";

        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Employee e = new Employee();

                e.id = rs.getInt("id");
                e.identity = rs.getString("identity_no");
                e.firstname = rs.getString("firstname");
                e.lastname = rs.getString("lastname");
                e.designation = rs.getString("designation");
                e.email = rs.getString("email");
                e.employment = rs.getString("employment");

                candidates.add(e);
            }

            request.setAttribute("candidates", candidates);

            RequestDispatcher rd =
                request.getRequestDispatcher("/candidateDetails.jsp");

            rd.forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load candidate details.", e);
        }
    }
}