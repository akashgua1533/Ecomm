import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.PreparedStatement;
import java.sql.DriverManager;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;


@WebServlet(urlPatterns = {"/login"})
public class login extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            
        try (PrintWriter out = response.getWriter()) {
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/register","root","mysql@123");
            
            String sql = "Select * from registertb where email=? and password=? ";
            
            PreparedStatement ps = con.prepareStatement(sql);
            
          ps.setString(1,email);
          ps.setString(2,password);
          
          ResultSet rs = ps.executeQuery();
          
          if(rs.next()){
              response.sendRedirect("home.jsp");
          }else{
              out.println("check your email and password");
          }
          
          rs.close();
          ps.close();
          con.close();
          
        }catch(Exception e){
            e.printStackTrace();
              
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}