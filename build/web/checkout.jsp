<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
    String productId = request.getParameter("id");
    String quantityParam = request.getParameter("quantity");

    int quantity = 1;

    if (quantityParam != null && !quantityParam.isEmpty()) {
        try {
            quantity = Integer.parseInt(quantityParam);
        } catch (Exception e) {
            quantity = 1;
        }
    }

    String productName = "";
    String image = "";
    int price = 0;
    int total = 0;

    if (productId != null && !productId.isEmpty()) {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/product",
                "root",
                "mysql@123"
            );

            String sql =
                "SELECT name, price, image FROM product1 WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, Integer.parseInt(productId));

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                productName = rs.getString("name");
                price = rs.getInt("price");
                image = rs.getString("image");

            }

            rs.close();
            ps.close();
            con.close();

            // TOTAL
            total = price * quantity;

        } catch (Exception e) {

            out.println(
                "<p style='color:red; padding:20px;'>"
                + "Database Error: "
                + e.getMessage()
                + "</p>"
            );
        }
    }
%>


<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Checkout - MyShop</title>

    <script src="https://cdn.tailwindcss.com"></script>

</head>


<body class="min-h-screen bg-gray-100">

<nav class="bg-white shadow-sm">

    <div class="max-w-7xl mx-auto px-5 py-5
                flex flex-col sm:flex-row
                justify-between items-center gap-4">

        <h1 class="text-2xl font-bold text-indigo-600">
            MyShop
        </h1>

        <a href="product"
           class="text-sm font-medium text-gray-700
                  hover:text-indigo-600">

            Continue Shopping

        </a>

    </div>

</nav>

<div class="max-w-7xl mx-auto px-5 py-10">

    <div class="mb-8">

        <h1 class="text-3xl md:text-4xl font-bold text-gray-900">

            Checkout

        </h1>

        <p class="mt-2 text-gray-500">

            Complete your order details.

        </p>

    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">

        <div class="lg:col-span-2">

            <div class="bg-white rounded-2xl shadow-sm p-6 md:p-8">

                <h2 class="text-xl font-bold text-gray-900 mb-6">

                    Delivery Information

                </h2>


                <form action="checkoutServlet" method="post">
<input type="hidden"
       name="productId"
       value="<%=productId%>">

<input type="hidden"
       name="productName"
       value="<%=productName%>">

<input type="hidden"
       name="productImage"
       value="<%=image%>">

<input type="hidden"
       name="price"
       value="<%=price%>">

<input type="hidden"
       name="quantity"
       value="<%=quantity%>">

<input type="hidden"
       name="totalAmount"
       value="<%=total%>">

<div class="mb-5">

    <label class="block text-sm font-medium text-gray-700 mb-2">
        Full Name
    </label>

    <input type="text"
           name="full_name"
           required
           placeholder="Enter your full name"
           class="w-full rounded-lg border
                  border-gray-300 px-4 py-3
                  outline-none
                  focus:ring-2
                  focus:ring-indigo-500">

</div>

<div class="mb-5">

    <label class="block text-sm font-medium text-gray-700 mb-2">
        Mobile Number
    </label>

    <input type="text"
           name="mobile"
           required
           placeholder="Enter mobile number"
           class="w-full rounded-lg border
                  border-gray-300 px-4 py-3
                  out   line-none
                  focus:ring-2
                  focus:ring-indigo-500">

</div>


<!-- EMAIL -->

<div class="mb-5">

    <label class="block text-sm font-medium text-gray-700 mb-2">
        Email Address
    </label>

    <input type="text"
           name="email"
           required
           placeholder="Enter email address"
           class="w-full rounded-lg border
                  border-gray-300 px-4 py-3
                  outline-none
                  focus:ring-2
                  focus:ring-indigo-500">

</div>


<!-- ADDRESS -->

<div class="mb-5">

    <label class="block text-sm font-medium text-gray-700 mb-2">
        Address
    </label>

    <input type="text"
           name="address"
           required
           placeholder="Enter complete address"
           class="w-full rounded-lg border
                  border-gray-300 px-4 py-3
                  outline-none
                  focus:ring-2
                  focus:ring-indigo-500">

</div>


<!-- CITY + PINCODE -->

<div class="grid grid-cols-1 md:grid-cols-2 gap-5 mb-6">

    <!-- CITY -->

    <div>

        <label class="block text-sm font-medium text-gray-700 mb-2">
            City
        </label>

        <input type="text"
               name="city"
               required
               placeholder="Enter city"
               class="w-full rounded-lg border
                      border-gray-300 px-4 py-3
                      outline-none
                      focus:ring-2
                      focus:ring-indigo-500">

    </div>


    <!-- PINCODE -->

    <div>

        <label class="block text-sm font-medium text-gray-700 mb-2">
            Pincode
        </label>

        <input type="text"
               name="pincode"
               required
               placeholder="Enter pincode"
               class="w-full rounded-lg border
                      border-gray-300 px-4 py-3
                      outline-none
                      focus:ring-2
                      focus:ring-indigo-500">

    </div>

</div>


<!-- PAYMENT -->
<!-- PAYMENT -->

<div class="mb-7">

    <label class="block text-sm font-medium text-gray-700 mb-3">
        Payment Method
    </label>

    <!-- CASH ON DELIVERY -->

    <div class="border rounded-lg p-4 mb-3">

        <label class="flex items-center gap-3 cursor-pointer">

            <input type="radio"
                   name="payment"
                   value="Cash on Delivery"
                   checked>

            <span class="font-medium">
                Cash on Delivery
            </span>

        </label>

    </div>


    <!-- GOOGLE PAY -->

    <div class="border rounded-lg p-4 mb-3">

        <label class="flex items-center gap-3 cursor-pointer">

            <input type="radio"
                   name="payment"
                   value="Google Pay">

            <span class="font-medium">
                Google Pay
            </span>

        </label>

    </div>


    <!-- PHONEPE -->

    <div class="border rounded-lg p-4">

        <label class="flex items-center gap-3 cursor-pointer">

            <input type="radio"
                   name="payment"
                   value="PhonePe">

            <span class="font-medium">
                PhonePe
            </span>

        </label>

    </div>

</div>

         <button type="button"
        onclick="handlePayment()"
        class="w-full rounded-xl
               bg-indigo-600
               px-5 py-4
               font-semibold text-white
               hover:bg-indigo-700
               transition">

    Place Order

</button>
                </form>

            </div>

        </div>

        <div class="h-fit bg-white rounded-2xl
                    shadow-sm p-6">

            <h2 class="text-xl font-bold text-gray-900">Order Summary</h2>

            <div class="flex gap-4 mt-6 border-b pb-5"><img src="<%=image%>"alt="<%=productName%>"class="w-20 h-20 rounded-xl object-cover bg-gray-100">

                <div class="flex-1">
                    <h3 class="font-semibold text-gray-900"><%=productName%></h3>
                    <p class="text-sm text-gray-500 mt-1">Quantity: <%=quantity%></p>
                    <p class="font-semibold text-indigo-600 mt-2">₹<%=total%></p>
                </div>

            </div>

            <div class="mt-6 space-y-4">

                <div class="flex justify-between text-gray-600"><span>Price</span> <span>₹<%=total%></span></div>

                    <div class="flex justify-between text-gray-600"><span>Quantity</span>

                         <span><%=quantity%></span>

                    </div>
    
                <div class="flex justify-between text-gray-600">

                    <span>

                        Delivery

                    </span>

                    <span class="text-green-600
                                 font-medium">

                        FREE

                    </span>

                </div>



                <!-- TOTAL -->

                <div class="border-t pt-5
                            flex justify-between">

                    <span class="text-lg font-bold">

                        total

                    </span>

                    <span class="text-xl font-bold
                                 text-indigo-600">

                        ₹<%=total%>

                    </span>

                </div>


            </div>

        </div>

    </div>

</div>

                        
                        <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

<script>

async function handlePayment() {

    const form = document.querySelector("form");

    const paymentElement =
        document.querySelector('input[name="payment"]:checked');

    if (!paymentElement) {
        alert("Please select a payment method.");
        return;
    }

    const payment = paymentElement.value;

    // ==========================================
    // CASH ON DELIVERY
    // ==========================================
    if (payment === "Cash on Delivery") {

        form.action = "checkoutServlet";
        form.method = "POST";
        form.submit();

        return;
    }


    // ==========================================
    // GOOGLE PAY / PHONEPE
    // ==========================================
    if (payment !== "Google Pay" && payment !== "PhonePe") {

        alert("Invalid payment method.");
        return;
    }


    // Get values DIRECTLY from form fields
    const productId =
        document.querySelector('[name="productId"]').value;

    const productName =
        document.querySelector('[name="productName"]').value;

    const productImage =
        document.querySelector('[name="productImage"]').value;

    const price =
        document.querySelector('[name="price"]').value;

    const quantity =
        document.querySelector('[name="quantity"]').value;

    const totalAmount =
        document.querySelector('[name="totalAmount"]').value;

    const fullName =
        document.querySelector('[name="full_name"]').value;

    const mobile =
        document.querySelector('[name="mobile"]').value;

    const email =
        document.querySelector('[name="email"]').value;

    const address =
        document.querySelector('[name="address"]').value;

    const city =
        document.querySelector('[name="city"]').value;

    const pincode =
        document.querySelector('[name="pincode"]').value;


    // Check values before sending
    console.log("productId =", productId);
    console.log("price =", price);
    console.log("quantity =", quantity);
    console.log("totalAmount =", totalAmount);


    // ==========================================
    // SEND DATA TO SERVLET
    // ==========================================
    const data = new URLSearchParams();

    data.append("productId", productId);
    data.append("productName", productName);
    data.append("productImage", productImage);
    data.append("price", price);
    data.append("quantity", quantity);
    data.append("totalAmount", totalAmount);

    data.append("full_name", fullName);
    data.append("mobile", mobile);
    data.append("email", email);
    data.append("address", address);
    data.append("city", city);
    data.append("pincode", pincode);

    data.append("payment", payment);


    try {

        const response = await fetch(
            "checkoutServlet",
            {
                method: "POST",

                headers: {
                    "Content-Type":
                        "application/x-www-form-urlencoded; charset=UTF-8"
                },

                body: data.toString()
            }
        );


        const result =
            (await response.text()).trim();


        console.log("Servlet Response =", result);


        if (!response.ok) {

            alert(result);
            return;
        }


        // ==========================================
        // RAZORPAY ORDER ID
        // ==========================================

        const razorpayOrderId = result;


        if (!razorpayOrderId) {

            alert(
                "Razorpay Order ID nahi mila."
            );

            return;
        }


        // ==========================================
        // RAZORPAY CHECKOUT
        // ==========================================

        const options = {

            key: "rzp_test_TVUFPftbXQElZV",

            amount:
                Number(totalAmount) * 100,

            currency: "INR",

            name: "Gautam Process",

            description:
                productName,

            order_id:
                razorpayOrderId,


            prefill: {

                name: fullName,

                email: email,

                contact: mobile
            },


            theme: {

                color: "#4f46e5"
            },


            handler:
                async function(paymentResponse) {

                    const verifyData =
                        new URLSearchParams();


                    verifyData.append(
                        "razorpay_payment_id",
                        paymentResponse.razorpay_payment_id
                    );


                    verifyData.append(
                        "razorpay_order_id",
                        paymentResponse.razorpay_order_id
                    );


                    verifyData.append(
                        "razorpay_signature",
                        paymentResponse.razorpay_signature
                    );


                    try {

                        const verifyResponse =
                            await fetch(
                                "verifyPaymentServlet",
                                {
                                    method: "POST",

                                    headers: {
                                        "Content-Type":
                                            "application/x-www-form-urlencoded; charset=UTF-8"
                                    },

                                    body:
                                        verifyData.toString()
                                }
                            );


                        const verifyResult =
                            (await verifyResponse.text()).trim();


                        if (verifyResponse.ok) {

                            window.location.href =
                                verifyResult;

                        } else {

                            alert(
                                "Payment verification failed:\n"
                                + verifyResult
                            );
                        }


                    } catch (error) {

                        console.error(error);

                        alert(
                            "Verification server error."
                        );
                    }
                },


            modal: {

                ondismiss:
                    function() {

                        console.log(
                            "Payment popup closed."
                        );
                    }
            }
        };


        const razorpay =
            new Razorpay(options);


        razorpay.open();


    } catch (error) {

        console.error(error);

        alert(
            "Payment start nahi ho saka."
        );
    }
}

</script>

</body>

</html>