package employee;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/verification")
public class VerificationServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Connection con = DBconnection.getConnection();

            String sql = "SELECT * FROM employees WHERE status = 'Pending'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            List<Employee> employees = new ArrayList<>();

            while (rs.next()) {

                Employee e = new Employee();

                e.identity = rs.getString("identity_no");
                e.firstname = rs.getString("firstname");
                e.middlename = rs.getString("middlename");
                e.lastname = rs.getString("lastname");
                e.designation = rs.getString("designation");
                e.gender = rs.getString("gender");

                if (rs.getDate("dob") != null) {
                    e.dob = rs.getDate("dob").toString();
                }

                e.mobile = rs.getString("mobile");
                e.email = rs.getString("email");
                e.directorate = rs.getString("directorate");
                e.region = rs.getString("region");
                e.employment = rs.getString("employment");

                if (rs.getDate("validity") != null) {
                    e.validity = rs.getDate("validity").toString();
                }

                employees.add(e);
            }

            request.setAttribute("employees", employees);

            rs.close();
            ps.close();
            con.close();

            RequestDispatcher rd =
                    request.getRequestDispatcher("verification.jsp");

            rd.forward(request, response);

         } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println("<h2>Error loading employee data</h2>");
            response.getWriter().println("<p>" + e.getMessage() + "</p>");
        }
    }
}