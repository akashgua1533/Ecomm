<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Successful - MyShop</title>

    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
        }

        .success-circle {
            animation: pop 0.6s ease-out;
        }

        .check-mark {
            animation: check 0.5s ease 0.4s both;
        }

        .success-card {
            animation: slideUp 0.7s ease-out;
        }

        @keyframes pop {
            0% {
                transform: scale(0);
                opacity: 0;
            }

            70% {
                transform: scale(1.08);
            }

            100% {
                transform: scale(1);
                opacity: 1;
            }
        }

        @keyframes check {
            0% {
                transform: scale(0);
                opacity: 0;
            }

            100% {
                transform: scale(1);
                opacity: 1;
            }
        }

        @keyframes slideUp {
            0% {
                transform: translateY(30px);
                opacity: 0;
            }

            100% {
                transform: translateY(0);
                opacity: 1;
            }
        }

        @media (max-width: 640px) {

            .success-card {
                margin: 15px;
            }

            .success-title {
                font-size: 26px;
            }
        }
    </style>
</head>

<body class="min-h-screen bg-gray-50">

    <!-- NAVBAR -->
    <nav class="bg-white shadow-sm">

        <div class="max-w-7xl mx-auto px-5 py-5
                    flex justify-between items-center">

            <!-- LOGO -->
            <a href="product"
               class="text-2xl font-bold text-indigo-600">
                MyShop
            </a>

            <!-- HOME -->
            <a href="product"
               class="text-sm font-medium text-gray-600
                      hover:text-indigo-600 transition">
                Continue Shopping
            </a>

        </div>

    </nav>


    <!-- MAIN -->
    <main class="min-h-[calc(100vh-80px)]
                 flex items-center justify-center
                 px-4 py-10">

        <div class="success-card
                    w-full max-w-2xl
                    bg-white
                    rounded-3xl
                    shadow-xl
                    p-6 sm:p-10
                    text-center">

            <!-- SUCCESS ICON -->
            <div class="flex justify-center mb-7">

                <div class="success-circle
                            w-24 h-24 sm:w-28 sm:h-28
                            rounded-full
                            bg-green-100
                            flex items-center justify-center">

                    <div class="w-16 h-16 sm:w-20 sm:h-20
                                rounded-full
                                bg-green-500
                                flex items-center justify-center
                                shadow-lg">

                        <svg class="check-mark
                                    w-9 h-9 sm:w-11 sm:h-11
                                    text-white"
                             fill="none"
                             stroke="currentColor"
                             viewBox="0 0 24 24">

                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="3"
                                  d="M5 13l4 4L19 7">
                            </path>

                        </svg>

                    </div>

                </div>

            </div>


            <!-- SUCCESS MESSAGE -->
            <h1 class="success-title
                       text-3xl sm:text-4xl
                       font-bold
                       text-gray-900">

                Order Placed Successfully!
            </h1>


            <p class="mt-4
                      text-gray-600
                      text-base sm:text-lg
                      leading-relaxed">

                Thank you for shopping with us.
                Your order has been successfully placed
                and is now being processed.
            </p>


            <!-- ORDER INFO -->
            <div class="mt-8
                        bg-gray-50
                        border border-gray-200
                        rounded-2xl
                        p-5">

                <div class="flex items-center justify-center gap-3">

                    <div class="w-10 h-10
                                rounded-full
                                bg-indigo-100
                                flex items-center justify-center">

                        <svg class="w-5 h-5 text-indigo-600"
                             fill="none"
                             stroke="currentColor"
                             viewBox="0 0 24 24">

                            <path stroke-linecap="round"
                                  stroke-linejoin="round"
                                  stroke-width="2"
                                  d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z">
                            </path>

                        </svg>

                    </div>

                    <div class="text-left">

                        <p class="text-xs
                                  uppercase
                                  tracking-wider
                                  text-gray-500">
                            Order Status
                        </p>

                        <p class="font-semibold text-green-600">
                            Confirmed
                        </p>

                    </div>

                </div>

            </div>


            <!-- DELIVERY MESSAGE -->
            <div class="mt-7 text-left
                        border-l-4
                        border-indigo-500
                        bg-indigo-50
                        rounded-r-xl
                        p-4">

                <div class="flex gap-3">

                    <svg class="w-6 h-6
                                text-indigo-600
                                flex-shrink-0"
                         fill="none"
                         stroke="currentColor"
                         viewBox="0 0 24 24">

                        <path stroke-linecap="round"
                              stroke-linejoin="round"
                              stroke-width="2"
                              d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z">
                        </path>

                    </svg>

                    <div>

                        <h3 class="font-semibold text-gray-900">
                            What happens next?
                        </h3>

                        <p class="text-sm
                                  text-gray-600
                                  mt-1
                                  leading-relaxed">

                            We will prepare your order and
                            notify you when it is shipped.
                            Please keep your phone available
                            for delivery updates.
                        </p>

                    </div>

                </div>

            </div>


            <!-- BUTTONS -->
            <div class="mt-9
                        flex flex-col sm:flex-row
                        gap-4
                        justify-center">

                <!-- CONTINUE SHOPPING -->
                <a href="product"
                   class="inline-flex
                          items-center
                          justify-center
                          gap-2
                          px-6 py-3.5
                          rounded-xl
                          bg-indigo-600
                          text-white
                          font-semibold
                          hover:bg-indigo-700
                          transition
                          shadow-md
                          hover:shadow-lg">

                    <svg class="w-5 h-5"
                         fill="none"
                         stroke="currentColor"
                         viewBox="0 0 24 24">

                        <path stroke-linecap="round"
                              stroke-linejoin="round"
                              stroke-width="2"
                              d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2 2h12m-10 0a1 1 0 100 2 1 1 0 000-2zm8 0a1 1 0 100 2 1 1 0 000-2z">
                        </path>

                    </svg>

                    Continue Shopping

                </a>

            </div>


            <!-- FOOTER MESSAGE -->
            <p class="mt-8
                      text-sm
                      text-gray-400">

                We appreciate your business ❤️

            </p>

        </div>

    </main>

</body>
</html>