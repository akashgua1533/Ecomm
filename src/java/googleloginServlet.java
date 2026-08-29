import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(urlPatterns = {"/googleloginServlet"})
public class googleloginServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request,
                                  HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String code = request.getParameter("code");
        String error = request.getParameter("error");

        if (error != null) {
            response.getWriter().println(
                "<h3>Google Login Failed</h3><p>Error: "
                + error + "</p>"
            );
            return;
        }

        if (code == null || code.isEmpty()) {
            response.getWriter().println(
                "<h3>Google Login Failed</h3>" +
                "<p>Authorization code nahi mila.</p>"
            );
            return;
        }

        response.getWriter().println(
            "<h3>Google Login Callback Successfully Received</h3>"
        );

        // Yahan next step mein:
        // Google authorization code ko access token mein convert karenge.
    }

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Google OAuth Login Servlet";
    }
}