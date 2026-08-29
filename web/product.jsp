<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="been.product"%>


<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Products</title>

    <script src="https://cdn.tailwindcss.com"></script>

</head>


<body class="bg-gray-100">


<!-- NAVBAR -->

<nav class="w-full bg-white shadow-md">

    <div class="max-w-7xl mx-auto px-5 py-5 flex flex-col md:flex-row justify-between items-center gap-4">


        <div>

            <h2 class="text-2xl md:text-3xl font-bold text-gray-800">
                Gautam Process
            </h2>

        </div>


        <div>

            <ul class="flex flex-wrap justify-center gap-5 md:gap-8 text-lg">


                <li>

                    <a href="home.jsp"
                       class="text-gray-700 hover:text-blue-500 transition">

                        Home

                    </a>

                </li>


                <li>

                    <a href="product"
                       class="text-blue-500 font-semibold">

                        Product

                    </a>

                </li>

            </ul>

        </div>


    </div>

</nav>



<!-- PRODUCTS -->

<section class="max-w-7xl mx-auto px-5 py-12">


    <h1 class="text-3xl md:text-4xl font-bold text-gray-800 text-center mb-10">

        Our Products

    </h1>



    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">


        <%

            List<product> products =
                    (List<product>) request.getAttribute("products");


            if (products != null && !products.isEmpty()) {


                for (product p : products) {

        %>


        <!-- PRODUCT CARD -->

        <div class="bg-white rounded-xl overflow-hidden shadow-md hover:shadow-xl hover:-translate-y-1 transition duration-300">


            <!-- IMAGE -->

            <div class="w-full h-64 bg-gray-100 overflow-hidden">

                <img src="<%=p.getImage()%>"
                     alt="<%=p.getName()%>"
                     class="w-full h-full object-cover hover:scale-105 transition duration-300">

            </div>



            <!-- DETAILS -->

            <div class="p-5">


                <h2 class="text-lg font-semibold text-gray-800 mb-2">

                    <%=p.getName()%>

                </h2>



                <p class="text-xl font-bold text-blue-600 mb-4">

                    ₹<%=p.getPrice()%>

                </p>

    <a href="Addcart.jsp?id=<%= p.getId() %>"
   class="block w-full bg-blue-500 hover:bg-blue-600 text-white text-center py-2 rounded-lg">
    Add to Cart
</a>
            </div>

        </div>


        <%

                }

            } else {

        %>


        <!-- NO PRODUCT -->

        <div class="col-span-full text-center py-20">


            <p class="text-gray-500 mt-2">

                Please add products to the database.

            </p>


        </div>


        <%

            }

        %>


    </div>

</section>


</body>

</html>