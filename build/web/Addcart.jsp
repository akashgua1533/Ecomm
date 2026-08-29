<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
    String productId = request.getParameter("id");

    String name = "";
    String image = "";
    int price = 0;

    if (productId != null && !productId.isEmpty()) {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/product",
                "root",
                "mysql@123"
            );

            String sql = "SELECT name, price, image FROM product1 WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, Integer.parseInt(productId));

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                name = rs.getString("name");
                price = rs.getInt("price");
                image = rs.getString("image");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            out.println("<p style='color:red;'>Database Error: "
                    + e.getMessage() + "</p>");
        }
    }

    int quantity = 1;
    int total = price * quantity;
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Cart</title>

    <script src="https://cdn.tailwindcss.com"></script>

</head>

<body class="min-h-screen bg-gray-100">

<!-- NAVBAR -->

<nav class="bg-white shadow-sm">

    <div class="mx-auto flex max-w-7xl items-center justify-between px-5 py-5">

        <h1 class="text-2xl font-bold text-indigo-600">
            MyShop
        </h1>

        <a href="product"
           class="text-sm font-medium text-gray-700 hover:text-indigo-600">

            Continue Shopping

        </a>

    </div>

</nav>


<!-- MAIN -->

<div class="mx-auto max-w-7xl px-5 py-10">

    <div class="mb-8">

        <h1 class="text-3xl font-bold text-gray-900">
            My Shopping Cart
        </h1>

        <p class="mt-2 text-gray-500">
            Review your product before checkout.
        </p>

    </div>


    <div class="grid gap-8 lg:grid-cols-3">


        <!-- CART PRODUCT -->

        <div class="lg:col-span-2">

            <div class="overflow-hidden rounded-2xl bg-white shadow-sm">

                <div class="border-b px-6 py-5">

                    <h2 class="text-lg font-semibold">
                        Cart Item
                    </h2>

                </div>


                <div class="flex flex-col gap-5 border-b px-6 py-6 sm:flex-row sm:items-center">


                    <!-- IMAGE -->

                    <img src="<%=image%>"
                         alt="<%=name%>"
                         class="h-24 w-24 rounded-xl object-cover bg-gray-100">


                    <!-- DETAILS -->

                    <div class="flex-1">

                        <h3 class="text-lg font-semibold text-gray-900">
                            <%=name%>
                        </h3>

                        <p class="mt-1 text-sm text-gray-500">
                            Product
                        </p>

                        <p class="mt-2 font-semibold text-indigo-600">
                            ₹<%=price%>
                        </p>

                    </div>


                    <!-- QUANTITY -->

                    <div class="flex items-center rounded-lg border">

                        <button
                            type="button"
                            onclick="decreaseQuantity()"
                            class="px-3 py-2 text-lg hover:bg-gray-100">

                            −

                        </button>


                        <span id="quantity"
                              class="px-4">

                            1

                        </span>


                        <button
                            type="button"
                            onclick="increaseQuantity()"
                            class="px-3 py-2 text-lg hover:bg-gray-100">

                            +

                        </button>

                    </div>


                    <!-- TOTAL -->

                    <div class="text-right">

                        <p class="font-bold">

                            ₹<span id="total"><%=total%></span>

                        </p>


                        <button
                            type="button"
                            onclick="removeItem()"
                            class="mt-2 text-sm text-red-500 hover:text-red-700">

                            Remove

                        </button>

                    </div>

                </div>

            </div>

        </div>


        <!-- ORDER SUMMARY -->

        <div class="h-fit rounded-2xl bg-white p-6 shadow-sm">

            <h2 class="text-xl font-bold">
                Order Summary
            </h2>


            <div class="mt-6 space-y-4">


                <!-- SUBTOTAL -->

                <div class="flex justify-between text-gray-600">

                    <span>
                        Subtotal
                    </span>

                    <span>
                        ₹<span id="subtotal"><%=total%></span>
                    </span>

                </div>


                <!-- DELIVERY -->

                <div class="flex justify-between text-gray-600">

                    <span>
                        Delivery
                    </span>

                    <span class="font-medium text-green-600">
                        FREE
                    </span>

                </div>


                <!-- TOTAL -->

                <div class="border-t pt-5">

                    <div class="flex justify-between">

                        <span class="text-lg font-bold">
                            Total
                        </span>

                        <span class="text-xl font-bold text-indigo-600">

                            ₹<span id="grandTotal"><%=total%></span>

                        </span>

                    </div>

                </div>

            </div>
            <button
                onclick="purchaseProduct()"
                class="mt-7 w-full rounded-xl bg-indigo-600 px-5 py-4 font-semibold text-white transition hover:bg-indigo-700 active:scale-95">

                Proceed to Checkout →

            </button>


            <!-- CONTINUE SHOPPING -->

            <a href="product"
               class="mt-5 block text-center text-sm font-medium text-indigo-600 hover:underline">

                ← Continue Shopping

            </a>

        </div>

    </div>

</div>


<script>

    let quantity = 1;

    const price = <%=price%>;


    function increaseQuantity() {

        quantity++;

        updateTotal();

    }


    function decreaseQuantity() {

        if (quantity > 1) {

            quantity--;

            updateTotal();

        }

    }


    function updateTotal() {

        let total = price * quantity;

        document.getElementById("quantity").innerText = quantity;

        document.getElementById("total").innerText = total;

        document.getElementById("subtotal").innerText = total;

        document.getElementById("grandTotal").innerText = total;

    }


    function removeItem() {

        window.location.href = "product";

    }


    function purchaseProduct() {

        window.location.href =
            "checkout.jsp?id=<%=productId%>&quantity=" + quantity;

    }
 

</script>


</body>

</html>