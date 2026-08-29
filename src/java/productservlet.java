import been.product;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = {"/product"})
public class productservlet extends HttpServlet {

protected void processRequest(
        HttpServletRequest request,
        HttpServletResponse response)
        throws ServletException, IOException {

    List<product> productList = new ArrayList<>();

    String sql = "SELECT id, name, price, image FROM product1";

    try {

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/product","root","mysql@123");
        
        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            product p = new product();
            
            p.setId(rs.getInt("id"));
            p.setName(rs.getString("name"));
            p.setPrice(rs.getString("price"));
            p.setImage(rs.getString("image"));

            productList.add(p);
        }
        
        rs.close();
        ps.close();
        con.close();

        request.setAttribute("products", productList);
        
        request.getRequestDispatcher("product.jsp").forward(request, response);

    } catch (Exception e) {
          e.printStackTrace();
        
          response.getWriter().println("<h2>Database Error: "+ e.getMessage()+ "</h2>");
    }
}

@Override
protected void doGet(
        HttpServletRequest request,
        HttpServletResponse response)
        throws ServletException, IOException {

    processRequest(request, response);
}

@Override
protected void doPost(
        HttpServletRequest request,
        HttpServletResponse response)
        throws ServletException, IOException {

    processRequest(request, response);
}

@Override
public String getServletInfo() {
    return "Product Servlet";
}


}