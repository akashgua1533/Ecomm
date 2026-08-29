import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;


@WebServlet(urlPatterns = {"/register"})
public class register extends HttpServlet {
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
            
            String name = request.getParameter("name");
            String email= request.getParameter("email");
            String mobile = request.getParameter("mobile");
            String password = request.getParameter("password");
                     
        try  {
          Class.forName("com.mysql.cj.jdbc.Driver");
          
          Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/register","root","mysql@123");
          
          String sql = "Insert into registertb (name,email,mobile,password)Values (?,?,?,?)";
          
          PreparedStatement ps = con.prepareStatement(sql);
          
          ps.setString(1,name);
          ps.setString(2,email);
          ps.setString(3,mobile);
          ps.setString(4,password);
          
          int i = ps.executeUpdate();
          
          if(i > 0){
          response.sendRedirect("login.jsp");
return;
          }else{
             System.out.println("Register failed");
          }
      
          ps.close();
          con.close();
        }catch(Exception e){
    e.printStackTrace();
    response.getWriter().println(e.getMessage());
}
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
