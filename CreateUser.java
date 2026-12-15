
package employee;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.Scanner;

public class CreateUser {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        try {
            System.out.println("=== ADD NEW EMPLOYEE ===");

            System.out.print("Enter Name: ");
            String name = sc.nextLine();

            System.out.print("Enter Email: ");
            String email = sc.nextLine();

            System.out.print("Enter Password: ");
            String password = sc.nextLine();

            System.out.print("Enter Role (ADMIN/OFFICER/OPERATOR): ");
            String role = sc.nextLine().toUpperCase();

            if (!role.equals("ADMIN") &&
                !role.equals("OFFICER") &&
                !role.equals("OPERATOR")) {

                System.out.println("Invalid Role!");
                return;
            }

            String hashedPassword =
                    PasswordHash.hashPassword(password);

            String sql = "INSERT INTO portal_users "
                    + "(name, email, password_hash, role) "
                    + "VALUES (?, ?, ?, ?)";

            try (Connection con = DBconnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, hashedPassword);
                ps.setString(4, role);

                int result = ps.executeUpdate();

                if (result > 0) {
                    System.out.println("Employee Added Successfully!");
                }
            }

        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}
