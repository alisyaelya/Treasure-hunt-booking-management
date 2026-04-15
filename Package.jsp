<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Package Cart</title>
   <link rel="stylesheet" href="styleP.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css">
</head>

<body>
	 <div class="wrapper">
    <div class="container">
        <div class="menu">
            <div class="logo">
                Thrill<span>Hunter</span>
            </div>
            <ul>
                <li class="active"><i class="fa-solid fa-house-user"></i> Home</li>
                <li><a href="#contactUs" data-after="Contact"></a><i class="fa-regular fa-user"></i> User</li>
            </ul>
             <ul>
                
            </ul>
        </div>
        <div class="center">
            <div class="search">
                <div class="form">
                    
                </div>
            </div>

<section id="hero">

            <h2>PACKAGE GAME</h2>
            <section id="home">
            <div class="list">
                <div class="item" data-key="1">
                    <div class="img">
                      
                        <img src="DigitalTreasureHunt.jpg" alt="">
                    </div>
                    <div class="content">
                        <div class="title">Package A: Duo Adventure Quest </div>
                        <div class="des">
                            <h3>Urban Explorer Duo</h3>
                            <p> Number of participants : 2 participants per game</p> 
                            <ul>
 								 <li>Game 1: Cityscape Challenge</li>
 								 <li>Game 2: Street Sleuths Adventure</li>
 								 <li>Game 3: Hidden Gem Hunt</li>
							</ul>  

                        </div>
                        <div class="price">RM45</div>
                        <input type="number" class="count" min="1" value="1">
                        <button class="add">Book Now</button>
                        <button class="remove" onclick="Remove(1)"><i class="fa-solid fa-trash-can"></i></button>
                    </div>
                </div>

                <div class="item" data-key="2">
                    <div class="img">
                       <img src="Treasure.jpg" alt="">
                    </div>
                    <div class="content">
                        <div class="title">Package B: Family Fun Expedition </div>
                        <div class="des">
                             <h3>Jungle Safari Adventure</h3>
                             <p> Number of participants : 3-5 participants per game</p> 
                            <ul>
 								 <li>Game 1: Wild Wilderness Expedition</li>
 								 <li>Game 2: Safari Scramble Safari</li>
 								 <li>Game 3: Jungle Jamboree Journey</li>
							</ul>  

                        </div>
                        <div class="price">RM65</div>
                        <input type="number" class="count" min="1" value="1">
                        <button class="add">Book Now</button>
                        <button class="remove" onclick="Remove(2)"><i class="fa-solid fa-trash-can"></i></button>
                    </div>
                </div>

                <div class="item" data-key="3">
                    <div class="img">
                       <img src="escape.jpg" alt="">
                    </div>
                    <div class="content">
                        <div class="title">Package C: Group Expedition </div>
                        <div class="des">
                            <h3>Mystery Mansion Escape</h3>
                            <p> Number of participants : 6-10 participants per game</p> 
                            <ul>
 								 <li>Game 1: Haunted House Heist</li>
 								 <li>Game 2: Mansion Mystery Mission</li>
 								 <li>Game 3: Secret Society Sleuths</li>
							</ul>  

                        </div>
                        <div class="price">RM85</div>
                        <input type="number" class="count" min="1" value="1">
                        <button class="add">Book Now</button>
                        <button class="remove" onclick="Remove(3)"><i class="fa-solid fa-trash-can"></i></button>
                    </div>
                </div>
                
                <div class="item" data-key="4">
                    <div class="img">
                       <img src="Pirates.jpg" alt="">
                    </div>
                    <div class="content">
                        <div class="title">Package D: Corporate Bonding Retreat </div>
                        <div class="des">
                              <h3>Team Building Treasure Hunt</h3>
                              <p> Number of participants : 16-20 participants per game</p> 
                            <ul>
 								 <li>Game 1: Corporate Challenge Quest</li>
 								 <li>Game 2: Office Olympics</li>
 								 <li>Game 3: Business Bonding Bonanza</li>
							</ul>  

                        </div>
                        <div class="price">RM100</div>
                        <input type="number" class="count" min="1" value="1">
                        <button class="add">Book Now</button>
                        <button class="remove" onclick="Remove(4)"><i class="fa-solid fa-trash-can"></i></button>
                    </div>
                </div>


            </div>


        <div class="cart">
            <div class="name">BOOKING CART</div>
            <div class="listCart"></div>
            
        </div>
        
               <!-- Booking Details Section -->
                        <div id="booking-section">
                            <h2>Booking Details</h2>
                            <table id="booking-table">
                                <thead>
                                    <tr>
                                        <th>Package Name</th>
                                        <th>Quantity</th>
                                        <th>Price</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <!-- Booking items will be dynamically added here -->
                                </tbody>
                                <tfoot>
                                    <tr>
                                        <td colspan="2"><b>Total:</b></td>
                                        <td id="total-price">RM0.00</td>
                                        <td><button onclick="submitBooking()">Confirm Booking</button></td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                    </section>
                </section>
            </div>

            <div class="cart">
                <div class="name">BOOKING CART</div>
                <div class="listCart"></div>
            </div>
        </div>
    </div>

    <script src="Package.js"></script>
</body>
</html>