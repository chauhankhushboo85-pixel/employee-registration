
package employee;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter(urlPatterns = {
    "*.jsp",
    "/verification",
    "/candidates",
    "/addEmployee",
    "/confirmEmployee",
    "/saveCandidatePassword"
})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
                         throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String path = req.getServletPath();

        // Allow the login page
        if ("/login.jsp".equals(path)) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);

        // Check whether user is logged in
        if (session == null || session.getAttribute("role") == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");

        boolean allowed = false;

        // ADMIN access
        if ("ADMIN".equals(role) &&
            ("/form.jsp".equals(path) ||
             "/addEmployee".equals(path))) {

            allowed = true;
        }

        // OFFICER access
        if ("OFFICER".equals(role) &&
            ("/verification.jsp".equals(path) ||
             "/verification".equals(path) ||
             "/confirmEmployee".equals(path))) {

            allowed = true;
        }

        // OPERATOR access
        if ("OPERATOR".equals(role) &&
            ("/candidateDetails.jsp".equals(path) ||
             "/candidates".equals(path) ||
             "/saveCandidatePassword".equals(path))) {

            allowed = true;
        }

        if (allowed) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect(
                req.getContextPath() + "/login.jsp?denied=1"
            );
        }
    }
}

