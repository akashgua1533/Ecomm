
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
        *{
    margin: 0;
    padding: 0;
}

.scrolled{
    width: 100%;
    height:50px;
    /* border: 1px solid black; */
    overflow: hidden;
    background-color: black;
}

.scrolling{
    width:calc(200px * 12);
    display: flex;
    animation: scroll 9s linear infinite;
    animation-direction: reverse;
    background-color: black;
}

.scroll{
    width: 350px;
    height: 50px;
    border: 1px solid black;
    display: flex;
    justify-content: center;
    align-items: center;
    flex-shrink:0;
    color: yellow;
    font-size:20px;
}

.scrolling:hover{
    animation-play-state: paused;
    cursor: pointer;
}

@keyframes scroll {
        0%{
            transform: translate(0);
        }

        100%{
            transform: translate(calc(-200px * 12));
        }
}

.nav{
    width: 100%;
    height: 80px;
    /* border: 1px solid black; */
    display: flex;
    justify-content: space-between;
}

.nav1{
    width: 25%;
    height: 80px;
    /* border: 1px solid black; */
    display: flex;
    justify-content: center;
    align-items: center;
}

.nav2{
    width: 30%;
    height: 80px;
    /* border: 1px solid black; */
    display: flex;
    justify-content: center;
    align-items: center;
}

.nav2  ul{
    display: flex;
    gap: 20px;
    font-size: 20px;
}

.nav2 a{
    text-decoration: none;
    color: black;
}

.main{
    width: 100%;
    height: 800px;
    /* border: 1px solid black; */
    background-image: url(https://static.wixstatic.com/media/c837a6_977fd116499b43ae8f309afaf18cbade~mv2.jpg/v1/fill/w_1901,h_1050,al_c,q_90,usm_0.66_1.00_0.01,enc_avif,quality_auto/c837a6_977fd116499b43ae8f309afaf18cbade~mv2.jpg);
    background-repeat:no-repeat;
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

#but{
    width:140px;
    height: 40px;
    background-color:brown;
    border: none;
    border-radius: 5px;
    margin-top: 15px;
    margin-left: 45px;
    cursor: pointer;
    color:yellow;
}

.best{
    width: 100%;
    height: 740px;
    /* border: 1px solid black; */
}

.sellered{
    width: 100%;
    height: 550px;
    /* border: 1px solid black; */
    margin-top: 10px;
    display: flex;
    justify-content: space-evenly;
    align-items: center;
}

.sellering{
    width: 23.5%;
    height: 500px;
    border: 1px solid black;
    border-radius:5px;
    display: flex;
    flex-wrap: wrap;
}

.seller{
    width:100%;
    height: 410px;
    /* border: 1px solid black; */
}

.seller img{
    width: 100%;
    height: 410px;
    /* border-radius: 10px; */
}

.sell{
    width:98%;
    height:40px;
    margin-left: 10px;
    font-size: 20px;
}

.style{
    width:100%;
    height: 800px;
    /* border: 1px solid black; */
    background-image: url(https://static.wixstatic.com/media/c837a6_85f98ee8e54f46219d6accebd1eac92a~mv2.jpg/v1/fill/w_1901,h_1026,al_t,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/c837a6_85f98ee8e54f46219d6accebd1eac92a~mv2.jpg);
    background-repeat: no-repeat;
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

#but1{
    width: 150px;
    height: 40px;
    border: none;
    border-radius: 5px;
    margin-left: 40px;
    margin-top: 10px;
    background-color: black;
    color: crimson;
}

.shopping{
    width: 99.7%;
    height: 800px;
    /* border: 1px solid black; */
}

.shopped{
    width: 100%;
    height:600px;
    /* border: 1px solid black; */
    display: flex;
    justify-content: space-evenly;
    align-items: center;
    margin-top: 30px;
}

.shop{
    width: 30%;
    height: 550px;
    /* border: 1px solid red; */

}

.shop img{
    width: 100%;
    height: 550px;
}

.committed{
    width:99.7%;
    height: 900px;
    border: 1px solid black;
    background-image: url(https://static.wixstatic.com/media/c837a6_6b04b65869124042a744e4d732b75473~mv2.jpg/v1/fill/w_1901,h_1100,al_b,q_90,usm_0.66_1.00_0.01,enc_avif,quality_auto/c837a6_6b04b65869124042a744e4d732b75473~mv2.jpg);
    background-position: center;
    background-repeat: no-repeat;
    background-size: cover;
    background-attachment: fixed;
}

.last{
    width: 99.7%;
    height: 60px;
    border: 1px solid black;
    background-color: black;
    color: white;
    font-family: 'Courier New', Courier, monospace;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* =========================
   TABLET RESPONSIVE
   ========================= */

@media (max-width: 900px){

    .nav{
        height: auto;
        flex-direction: column;
        align-items: center;
        padding: 15px 0;
    }

    .nav1,
    .nav2{
        width: 100%;
        height: auto;
    }

    .nav2 ul{
        gap: 15px;
        margin-top: 15px;
    }

    .main{
        height: 650px;
        background-attachment: scroll;
    }

    .main h1{
        font-size: 60px !important;
    }

    .sellered{
        height: auto;
        flex-wrap: wrap;
        gap: 20px;
        padding: 20px;
    }

    .sellering{
        width: 45%;
        height: 500px;
    }

    .style{
        height: 650px;
        background-attachment: scroll;
    }

    .style h1{
        font-size: 65px !important;
    }

    .shopped{
        height: auto;
        flex-wrap: wrap;
        gap: 20px;
    }

    .shop{
        width: 45%;
        height: 500px;
    }

    .shop img{
        height: 500px;
    }

    .committed{
        height: 650px;
        background-attachment: scroll;
    }

    .committed h1{
        font-size: 65px !important;
    }
}


/* =========================
   MOBILE RESPONSIVE
   ========================= */

@media (max-width: 600px){

    .scrolled{
        height: 45px;
    }

    .scroll{
        width: 280px;
        height: 45px;
        font-size: 15px;
    }

    .scrolling{
        width: max-content;
    }

    .nav{
        height: auto;
        padding: 15px 0;
    }

    .nav1 h2{
        font-size: 24px;
    }

    .nav2 ul{
        gap: 12px;
        font-size: 15px;
        padding: 0;
    }


    /* HERO */

    .main{
        height: 550px;
        background-attachment: scroll;
        background-position: center;
    }

    .main h1{
        font-size: 45px !important;
        margin-left: 20px !important;
        margin-top: 30px !important;
    }

    .main p{
        font-size: 20px !important;
        margin-left: 20px !important;
    }

    #but{
        margin-left: 20px;
        width: 130px;
    }


    /* BEST SELLERS */

    .best{
        height: auto;
        padding-bottom: 40px;
    }

    .best h2{
        margin-left: 20px !important;
    }

    .sellered{
        width: 100%;
        height: auto;
        flex-direction: column;
        gap: 20px;
        margin-top: 20px;
        padding: 0;
    }

    .sellering{
        width: 90%;
        height: 480px;
    }

    .seller{
        height: 380px;
    }

    .seller img{
        height: 380px;
        object-fit: cover;
    }

    .sell{
        width: 95%;
        height: auto;
        margin-left: 10px;
        font-size: 17px;
    }


    /* KIDS OFFER */

    .style{
        height: 600px;
        background-attachment: scroll;
        background-position: center;
    }

    .style h1{
        font-size: 50px !important;
        margin-left: 20px !important;
        margin-top: 30px !important;
    }

    .style p{
        font-size: 20px !important;
        margin-left: 20px !important;
    }

    #but1{
        margin-left: 20px;
        width: 130px;
    }


    /* SHOP BY COLLECTION */

    .shopping{
        width: 100%;
        height: auto;
        padding-bottom: 40px;
    }

    .shopping h1{
        margin-left: 20px !important;
        font-size: 30px;
    }

    .shopped{
        width: 100%;
        height: auto;
        flex-direction: column;
        gap: 20px;
        margin-top: 20px;
    }

    .shop{
        width: 90%;
        height: 450px;
    }

    .shop img{
        width: 100%;
        height: 450px;
        object-fit: cover;
    }


    /* SUSTAINABILITY */

    .committed{
        width: 100%;
        height: 550px;
        background-attachment: scroll;
        background-position: center;
    }

    .committed h1{
        font-size: 50px !important;
        margin-left: 20px !important;
        margin-top: 50px !important;
    }


    /* FOOTER */

    .last{
        width: 100%;
        height: 60px;
        text-align: center;
    }

    .last h4{
        font-size: 12px;
    }
}


/* =========================
   VERY SMALL MOBILE
   ========================= */

@media (max-width: 400px){

    .nav2 ul{
        gap: 8px;
        font-size: 13px;
    }

    .main{
        height: 500px;
    }

    .main h1{
        font-size: 38px !important;
    }

    .main p{
        font-size: 17px !important;
    }

    .style h1{
        font-size: 42px !important;
    }

    .committed h1{
        font-size: 42px !important;
    }

    .sellering{
        width: 92%;
    }

    .shop{
        width: 92%;
    }
}
    </style>
</head>
<body>
    <div class="scrolled">
        <div class="scrolling">
            <div class="scroll scroll1">Free shopping on all time with 20% off</div>
            <div class="scroll scroll2">Free shopping on all time with 20% off</div>
            <div class="scroll scroll3">Free shopping on all time with 20% off</div>
            <div class="scroll scroll4">Free shopping on all time with 20% off</div>
            <div class="scroll scroll5">Free shopping on all time with 20% off</div>
            <div class="scroll scroll6">Free shopping on all time with 20% off</div>
            <div class="scroll scroll7">Free shopping on all time with 20% off</div>

            <div class="scroll scroll1">Free shopping on all time with 20% off</div>
            <div class="scroll scroll2">Free shopping on all time with 20% off</div>
            <div class="scroll scroll3">Free shopping on all time with 20% off</div>
            <div class="scroll scroll4">Free shopping on all time with 20% off</div>
            <div class="scroll scroll5">Free shopping on all time with 20% off</div>
            <div class="scroll scroll6">Free shopping on all time with 20% off</div>
            <div class="scroll scroll7">Free shopping on all time with 20% off</div>
        </div>
    </div>

    <div class="nav">
        <div class="nav1">
            <h2>Gautam process</h2>
        </div>
        <div class="nav2">
            <ul type="none">
                <a href="home.jsp"><li>Home</li></a>
                <a href="product"><li>Product</li></a>
            </ul>
        </div>
    </div>
    <div class="main"><br>
        <h1 style="margin-left:40px; margin-top:40px; font-size: 85px;font-family: Arial, Helvetica, sans-serif;">Step-up Your Stride</h1><br><br>
        <p style="font-size: 25px;margin-left: 45px;">Premium Athletic Footwear</p>
        <a href="product"><button id="but">SHOP NOW</button></a>
    </div>
    <div class="best"><br><br><br><br><br>
        <h2 style="margin-left: 30px;">BEST SELLERS</h2>
        <div class="sellered">
            <div class="sellering sellering1">
                <div class="seller">
                    <img src="https://encrypted-tbn2.gstatic.com/shopping?q=tbn:ANd9GcQ6-wNsQOUBqz0YJFdqZfU75XyZSeDb_fa3DUH-JaVv-AaWgVnMMzOxfvWGYd-1XP1uK1SyRIVO0w9CD2id5V7ns1_C-xFT_Q">
                </div>
                 <div class="sell">
                    <p>ASIAN Men's Lace Up Running Shoes</p>
                    <samp>₹699</samp>
                 </div>
            </div>
            <div class="sellering sellering2">
                <div class="seller">
                    <img src="https://encrypted-tbn0.gstatic.com/shopping?q=tbn:ANd9GcRk1mPW9tgvFRaIm8ihnkqlk77dfUg0spoOjzuWDF0xgF-3koVqGpU5Nwb-Y6EA3y6z1RudKVewIJlWBj09g7lj9SdS_IucMeaqf9BidKa7">
                </div>
                 <div class="sell">
                    <p>Campus Men's North Plus Running Shoes</p>
                    <samp>₹1200</samp>
                 </div>
            </div>
            <div class="sellering sellering3">
                <div class="seller">
                    <img src="https://5.imimg.com/data5/SELLER/Default/2023/7/323356025/UR/EQ/WS/192140499/safeimagekit-resized-img-3--1000x1000.png">
                </div>
                 <div class="sell">
                    <p>lightweght Casual shoes</p>
                    <samp>₹599</samp>
                 </div>
            </div>
            <div class="sellering seller4">
                <div class="seller">
                    <img src="https://media.landmarkshops.in/cdn-cgi/image/h=831,w=615,q=85,fit=cover/max-new/1000015562453-Multi-MULTI-1000015562453_01-2100.jpg">
                </div>
                 <div class="sell">
                    <p>man's shoes</p>
                    <samp>₹1200</samp>
                 </div>
            </div>
        </div>
    </div>

    <div class="style"><br>
    <h1 style="margin-left: 30px; margin-top: 50px; font-size: 90px; font-family: Arial, Helvetica, sans-serif;">20% Off<br> Kids Styles</h1>
    <br><p style="font-size: 30px; margin-left: 40px;">Exclusive, one-time offer</p>
    <button id="but1">Shop now</button>
    </div>

    <div class="shopping"><br><br><br><br>
        <h1 style="margin-left: 40px;">Shop by collection</h1>
        <div class="shopped">
            <div class="shop shop1">
                <img src="https://static.wixstatic.com/media/c837a6_a5a5863d6d7341958148ce678ac1a49a~mv2.jpg/v1/fill/w_604,h_650,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/c837a6_a5a5863d6d7341958148ce678ac1a49a~mv2.jpg">
            </div>
            <div class="shop shop2">
                <img src="https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?q=80&w=764&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D">
            </div>
            <div class="shop shop3">
                <img src="https://images.unsplash.com/photo-1557461761-c7c2b7a5fa97?q=80&w=765&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D">
            </div>
        </div>
    </div>

    <div class="committed">
        <h1 style="font-size: 100px; margin-left: 40px; margin-top: 80px;">Committed<br>to Sustainability</h1>
    </div>

    <div class="last">
        <h4>© 2026 by Ryst. Powered and secured by me</h4>
    </div>
</body>
</html>