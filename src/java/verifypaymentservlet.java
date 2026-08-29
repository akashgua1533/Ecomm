import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet(urlPatterns = {"/verifyPaymentServlet"})
public class verifypaymentservlet extends HttpServlet {

    private static final String KEY_SECRET =
            "YOUR_RAZORPAY_TEST_KEY_SECRET";

    private static final String DB_URL =
            "jdbc:mysql://localhost:3306/product";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "mysql@123";

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain;charset=UTF-8");

        String paymentId =
                request.getParameter("razorpay_payment_id");

        String callbackOrderId =
                request.getParameter("razorpay_order_id");

        String signature =
                request.getParameter("razorpay_signature");

        if (paymentId == null
                || callbackOrderId == null
                || signature == null) {

            response.setStatus(400);
            response.getWriter().print(
                    "Payment verification data missing."
            );
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String orderIdFromDb = null;

            String selectSql =
                    "SELECT razorpay_order_id "
                    + "FROM orders "
                    + "WHERE razorpay_order_id=?";

            try (Connection con = DriverManager.getConnection(
                    DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement ps =
                         con.prepareStatement(selectSql)) {

                ps.setString(1, callbackOrderId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        orderIdFromDb =
                                rs.getString("razorpay_order_id");
                    }
                }
            }

            if (orderIdFromDb == null) {

                response.setStatus(400);
                response.getWriter().print(
                        "Order not found."
                );
                return;
            }

            String payload =
                    orderIdFromDb + "|" + paymentId;

            String generatedSignature =
                    hmacSha256(payload, KEY_SECRET);

            if (!constantTimeEquals(
                    generatedSignature,
                    signature)) {

                response.setStatus(400);
                response.getWriter().print(
                        "Payment verification failed."
                );
                return;
            }

            // Signature verified
            String updateSql =
                    "UPDATE orders "
                    + "SET payment_status='SUCCESS', "
                    + "razorpay_payment_id=?, "
                    + "razorpay_signature=? "
                    + "WHERE razorpay_order_id=? "
                    + "AND payment_status='PENDING'";

            try (Connection con = DriverManager.getConnection(
                    DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement ps =
                         con.prepareStatement(updateSql)) {

                ps.setString(1, paymentId);
                ps.setString(2, signature);
                ps.setString(3, orderIdFromDb);

                int updated = ps.executeUpdate();

                if (updated > 0) {

                    response.getWriter().print(
                            request.getContextPath()
                            + "/order.jsp"
                    );

                } else {

                    response.getStatus();
                    response.getWriter().print(
                            "Order already processed or not pending."
                    );
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.setStatus(500);
            response.getWriter().print(
                    "Verification server error: "
                    + e.getMessage()
            );
        }
    }

    private static String hmacSha256(
            String data,
            String secret) throws Exception {

        Mac mac = Mac.getInstance("HmacSHA256");

        SecretKeySpec secretKey =
                new SecretKeySpec(
                        secret.getBytes(StandardCharsets.UTF_8),
                        "HmacSHA256"
                );

        mac.init(secretKey);

        byte[] hash = mac.doFinal(
                data.getBytes(StandardCharsets.UTF_8)
        );

        StringBuilder hex = new StringBuilder();

        for (byte b : hash) {
            hex.append(String.format("%02x", b));
        }

        return hex.toString();
    }

    private static boolean constantTimeEquals(
            String a,
            String b) {

        if (a == null || b == null) {
            return false;
        }

        if (a.length() != b.length()) {
            return false;
        }

        int result = 0;

        for (int i = 0; i < a.length(); i++) {
            result |= a.charAt(i) ^ b.charAt(i);
        }

        return result == 0;
    }
}