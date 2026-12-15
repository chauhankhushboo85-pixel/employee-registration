package employee;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Date;
import java.util.List;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addEmployee")
public class AddEmployeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // Get JSON sent from JSP
            String json = request.getParameter("employees");

            // Convert JSON into Employee objects
            Gson gson = new Gson();

            List<Employee> employees = gson.fromJson(
                    json,
                    new TypeToken<List<Employee>>() {}.getType()
            );

            // Connect to MySQL
            Connection con = DBconnection.getConnection();

            String sql = "INSERT INTO employees "
                    + "(identity_no, firstname, middlename, lastname, designation, "
                    + "gender, dob, mobile, email, directorate, region, "
                    + "employment, validity) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            // Insert every employee
            for (Employee e : employees) {

                ps.setString(1, e.identity);
                ps.setString(2, e.firstname);
                ps.setString(3, e.middlename);
                ps.setString(4, e.lastname);
                ps.setString(5, e.designation);
                ps.setString(6, e.gender);

                System.out.println("DOB received: " + e.dob);
                System.out.println("Validity received: " + e.validity);


                if (e.dob != null && !e.dob.isEmpty()) {
                    ps.setDate(7, Date.valueOf(e.dob));
                } else {
                    ps.setNull(7, java.sql.Types.DATE);
                }

                ps.setString(8, e.mobile);
                ps.setString(9, e.email);
                ps.setString(10, e.directorate);
                ps.setString(11, e.region);
                ps.setString(12, e.employment);

                if (e.validity != null && !e.validity.isEmpty()) {
                    ps.setDate(13, Date.valueOf(e.validity));
                } else {
                    ps.setNull(13, java.sql.Types.DATE);
                }

                ps.addBatch();
            }

            ps.executeBatch();

            ps.close();
            con.close();

            response.setContentType("text/html");

            response.getWriter().println(
                    "<h2>Employees saved successfully in MySQL!</h2>"
            );

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Error saving employee data.");
            System.out.println("<br>Error: " + e);
        }
    }
}