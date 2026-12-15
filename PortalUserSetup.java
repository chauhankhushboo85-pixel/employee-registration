
package employee;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.Scanner;

public class PortalUserSetup {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        String[] roles = {"ADMIN", "OFFICER", "OPERATOR"};

        try (Connection con = DBconnection.getConnection()) {

            if (con == null) {
                System.out.println("Database connection failed!");
                return;
            }

            String sql = "INSERT INTO portal_users "
                       + "(name, email, password_hash, role) "
                       + "VALUES (?, ?, ?, ?)";

            for (String role : roles) {

                System.out.println("\nEnter details for " + role);

                System.out.print("Name: ");
                String name = sc.nextLine();

                System.out.print("Email: ");
                String email = sc.nextLine();

                System.out.print("Password: ");
                String password = sc.nextLine();

                String hashedPassword =
                    PasswordHash.hashPassword(password);

                try (PreparedStatement ps =
                        con.prepareStatement(sql)) {

                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, hashedPassword);
                    ps.setString(4, role);

                    ps.executeUpdate();

                    System.out.println(role + " added successfully!");
                }
            }

            System.out.println("\nAll users added successfully!");

        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}
