import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.Base64;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@WebServlet(urlPatterns = {"/checkoutServlet"})
public class checkoutServlet extends HttpServlet {

    // ==============================
    // RAZORPAY TEST KEY
    // ==============================
    private static final String KEY_ID =
            "rzp_test_TVUFPftbXQElZV";

    // IMPORTANT:
    // Yahan apna actual Razorpay TEST KEY SECRET dalo.
    // Is value ko kisi ke saath share mat karna.
    private static final String KEY_SECRET =
            "YOUR_ACTUAL_TEST_KEY_SECRET";


    // ==============================
    // DATABASE
    // ==============================
    private static final String DB_URL =
            "jdbc:mysql://localhost:3306/product";

    private static final String DB_USER =
            "root";

    private static final String DB_PASSWORD =
            "mysql@123";


    // ==============================
    // POST
    // ==============================
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType(
                "text/plain;charset=UTF-8"
        );

        // ==============================
        // PAYMENT METHOD
        // ==============================
        String paymentMethod =
                request.getParameter("payment");


        // ==============================
        // FORM DATA
        // ==============================
        String productId =
                request.getParameter("productId");

        String productName =
                request.getParameter("productName");

        String productImage =
                request.getParameter("productImage");

        String fullName =
                request.getParameter("full_name");

        String mobile =
                request.getParameter("mobile");

        String email =
                request.getParameter("email");

        String address =
                request.getParameter("address");

        String city =
                request.getParameter("city");

        String pincode =
                request.getParameter("pincode");

        String priceParam =
                request.getParameter("price");

        String quantityParam =
                request.getParameter("quantity");

        String totalAmountParam =
                request.getParameter("totalAmount");


        // ==============================
        // CHECK NULL / EMPTY VALUES
        // ==============================
        if (productId == null || productId.trim().isEmpty()
                || priceParam == null || priceParam.trim().isEmpty()
                || quantityParam == null || quantityParam.trim().isEmpty()
                || totalAmountParam == null || totalAmountParam.trim().isEmpty()) {

            response.setStatus(
                    HttpServletResponse.SC_BAD_REQUEST
            );

            response.getWriter().print(
                    "Required checkout data missing.\n"
                    + "productId = " + productId + "\n"
                    + "price = " + priceParam + "\n"
                    + "quantity = " + quantityParam + "\n"
                    + "totalAmount = " + totalAmountParam
            );

            return;
        }


        // ==============================
        // CONVERT STRING TO INTEGER
        // ==============================
        int productIdInt;
        int price;
        int quantity;
        int totalAmount;

        try {

            productIdInt =
                    Integer.parseInt(productId);

            price =
                    Integer.parseInt(priceParam);

            quantity =
                    Integer.parseInt(quantityParam);

            totalAmount =
                    Integer.parseInt(totalAmountParam);

        } catch (NumberFormatException e) {

            response.setStatus(
                    HttpServletResponse.SC_BAD_REQUEST
            );

            response.getWriter().print(
                    "Invalid number format."
            );

            return;
        }


        // ==============================
        // CHECK VALID PAYMENT METHOD
        // ==============================
        if (paymentMethod == null
                || paymentMethod.trim().isEmpty()) {

            response.setStatus(
                    HttpServletResponse.SC_BAD_REQUEST
            );

            response.getWriter().print(
                    "Payment method missing."
            );

            return;
        }


        try {

            Class.forName(
                    "com.mysql.cj.jdbc.Driver"
            );


            // ==================================================
            // CASH ON DELIVERY
            // ==================================================
            if ("Cash on Delivery".equals(paymentMethod)) {

                String sql =
                        "INSERT INTO orders "
                        + "(product_id, product_name, product_image, "
                        + "product_price, quantity, total_amount, "
                        + "full_name, mobile, email, address, city, "
                        + "pincode, payment_method, payment_status) "
                        + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";


                try (
                        Connection con =
                                DriverManager.getConnection(
                                        DB_URL,
                                        DB_USER,
                                        DB_PASSWORD
                                );

                        PreparedStatement ps =
                                con.prepareStatement(sql)
                ) {

                    ps.setInt(1, productIdInt);

                    ps.setString(2, productName);

                    ps.setString(3, productImage);

                    ps.setInt(4, price);

                    ps.setInt(5, quantity);

                    ps.setInt(6, totalAmount);

                    ps.setString(7, fullName);

                    ps.setString(8, mobile);

                    ps.setString(9, email);

                    ps.setString(10, address);

                    ps.setString(11, city);

                    ps.setString(12, pincode);

                    ps.setString(
                            13,
                            paymentMethod
                    );

                    // COD directly successful
                    ps.setString(
                            14,
                            "SUCCESS"
                    );


                    int result =
                            ps.executeUpdate();


                    if (result > 0) {

                        response.sendRedirect(
                                "order.jsp"
                        );

                    } else {

                        response.setStatus(500);

                        response.getWriter().print(
                                "Order could not be placed."
                        );
                    }
                }

                return;
            }


            // ==================================================
            // GOOGLE PAY / PHONEPE
            // ==================================================
            if (!"Google Pay".equals(paymentMethod)
                    && !"PhonePe".equals(paymentMethod)) {

                response.setStatus(
                        HttpServletResponse.SC_BAD_REQUEST
                );

                response.getWriter().print(
                        "Invalid payment method."
                );

                return;
            }


            // ==================================================
            // RAZORPAY AMOUNT
            // Rupees -> Paise
            // ==================================================
            int amountInPaise =
                    totalAmount * 100;


            // ==================================================
            // RAZORPAY RECEIPT
            // ==================================================
            String receipt =
                    "rcpt_"
                    + UUID.randomUUID()
                    .toString()
                    .replace("-", "")
                    .substring(0, 20);


            // ==================================================
            // RAZORPAY ORDER JSON
            // ==================================================
            String jsonBody =
                    "{"
                    + "\"amount\":" + amountInPaise + ","
                    + "\"currency\":\"INR\","
                    + "\"receipt\":\"" + receipt + "\","
                    + "\"partial_payment\":false"
                    + "}";


            // ==================================================
            // BASIC AUTH
            // ==================================================
            String auth =
                    KEY_ID + ":" + KEY_SECRET;


            String basicAuth =
                    Base64.getEncoder()
                    .encodeToString(
                            auth.getBytes(
                                    StandardCharsets.UTF_8
                            )
                    );


            // ==================================================
            // CREATE RAZORPAY ORDER
            // ==================================================
            HttpClient client =
                    HttpClient.newHttpClient();


            HttpRequest httpRequest =
                    HttpRequest.newBuilder()
                    .uri(
                        URI.create(
                            "https://api.razorpay.com/v1/orders"
                        )
                    )
                    .header(
                        "Authorization",
                        "Basic " + basicAuth
                    )
                    .header(
                        "Content-Type",
                        "application/json"
                    )
                    .POST(
                        HttpRequest.BodyPublishers.ofString(
                            jsonBody
                        )
                    )
                    .build();


            HttpResponse<String> apiResponse =
                    client.send(
                            httpRequest,
                            HttpResponse.BodyHandlers.ofString()
                    );


            // ==================================================
            // CHECK RAZORPAY RESPONSE
            // ==================================================
            if (apiResponse.statusCode() < 200
                    || apiResponse.statusCode() >= 300) {

                response.setStatus(500);

                response.getWriter().print(
                        "Razorpay order creation failed:\n"
                        + apiResponse.body()
                );

                return;
            }


            // ==================================================
            // GET RAZORPAY ORDER ID
            // ==================================================
            String razorpayOrderId =
                    extractJsonString(
                            apiResponse.body(),
                            "id"
                    );


            if (razorpayOrderId == null
                    || razorpayOrderId.isEmpty()) {

                response.setStatus(500);

                response.getWriter().print(
                        "Razorpay Order ID not received."
                );

                return;
            }


            // ==================================================
            // SAVE PENDING ORDER
            // ==================================================
            String insertSql =
                    "INSERT INTO orders "
                    + "(product_id, product_name, product_image, "
                    + "product_price, quantity, total_amount, "
                    + "full_name, mobile, email, address, city, "
                    + "pincode, payment_method, payment_status, "
                    + "razorpay_order_id) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";


            try (
                    Connection con =
                            DriverManager.getConnection(
                                    DB_URL,
                                    DB_USER,
                                    DB_PASSWORD
                            );

                    PreparedStatement ps =
                            con.prepareStatement(insertSql)
            ) {

                ps.setInt(
                        1,
                        productIdInt
                );

                ps.setString(
                        2,
                        productName
                );

                ps.setString(
                        3,
                        productImage
                );

                ps.setInt(
                        4,
                        price
                );

                ps.setInt(
                        5,
                        quantity
                );

                ps.setInt(
                        6,
                        totalAmount
                );

                ps.setString(
                        7,
                        fullName
                );

                ps.setString(
                        8,
                        mobile
                );

                ps.setString(
                        9,
                        email
                );

                ps.setString(
                        10,
                        address
                );

                ps.setString(
                        11,
                        city
                );

                ps.setString(
                        12,
                        pincode
                );

                ps.setString(
                        13,
                        paymentMethod
                );

                // Online payment starts as PENDING
                ps.setString(
                        14,
                        "PENDING"
                );

                ps.setString(
                        15,
                        razorpayOrderId
                );


                ps.executeUpdate();
            }


            // ==================================================
            // SEND ORDER ID TO JAVASCRIPT
            // ==================================================
            response.getWriter().print(
                    razorpayOrderId
            );


        } catch (Exception e) {

            e.printStackTrace();

            response.setStatus(500);

            response.getWriter().print(
                    "Server Error: "
                    + e.getMessage()
            );
        }
    }


    // ==================================================
    // GET REQUEST
    // Direct browser access se POST call mat karo
    // ==================================================
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendError(
                HttpServletResponse.SC_METHOD_NOT_ALLOWED,
                "Please use the checkout form."
        );
    }


    // ==================================================
    // EXTRACT JSON VALUE
    // ==================================================
    private String extractJsonString(
            String json,
            String key) {

        Pattern pattern =
                Pattern.compile(
                        "\"" + Pattern.quote(key)
                        + "\"\\s*:\\s*\"([^\"]+)\""
                );


        Matcher matcher =
                pattern.matcher(json);


        if (matcher.find()) {

            return matcher.group(1);
        }


        return null;
    }


    @Override
    public String getServletInfo() {

        return "Razorpay Checkout Servlet";
    }
}