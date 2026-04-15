<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" type="text/css" href="Style.css">
  <title>Treasure Hunt</title>
</head>
<body>
  <!-- Header -->
  <section id="header">
    <div class="header container">
      <div class="nav-bar">
        <div class="brand">
          <a href="#hero">
            <h1><span>T</span>HRILL <span>H</span>UNTER</h1>
          </a>
        </div>
        <div class="nav-list">
          <div class="hamburger">
            <div class="bar"></div>
          </div>
          <ul>
            <li><a href="#hero" data-after="Home">Home</a></li>
            <li><a href="#package" data-after="Packages">Packages</a></li>
            <li><a href="#about" data-after="about">About Us</a></li>
            <li><a href="#contactUs" data-after="Contact">Contact Us</a></li>
 
          </ul>
        </div>
      </div>
    </div>
  </section>
  <!-- End Header -->

  <!-- Hero Section  -->
  <section id="hero">
    <div class="hero container">
      <div>
        <h1>BEGIN<span></span></h1>
        <h1>YOUR QUEST<span></span></h1>
        <p class="par" style="color: white;"><b>Embark on a Thrilling Quest for Hidden Treasures and Glory!</b></p>
        <a href="login.jsp" type="button" class="cta">JOIN US</a>
        <a href="Dashboard.jsp" type ="button" class="cta">DASHBOARD</a>
      </div>
    </div>

  </section>
  <!-- End Hero Section  -->

  <!-- Packages Section -->
  <section id="package">
    <div class="container">
      <div class="card">
        <img src="DigitalTreasureHunt.jpg" alt="Digital Treasure Hunt">
        <div class="info">
          <h2>Package A: Duo Adventure Quest</h2>
          <p>Urban Explorer Duo</p>
          <a href="Package.jsp" class="btn">Read More</a>
        </div>
      </div>
      <div class="card">
        <img src="Treasure.jpg" alt="Treasure">
        <div class="info">
          <h2>Package B: Family Fun Expedition</h2>
          <p>Jungle Safari Adventure</p>
          <a href="Package.jsp" class="btn">Read More</a>
        </div>
      </div>
      <div class="card">
        <img src="escape.jpg" alt="Escape">
        <div class="info">
          <h2>Package C: Group Expedition</h2>
          <p>Mystery Mansion Escape</p>
          <a href="Package.jsp" class="btn">Read More</a>
        </div>
      </div>
      <div class="card">
        <img src="Pirates.jpg" alt="Pirates">
        <div class="info">
          <h2>Package D: Corporate Bonding Retreat</h2>
          <p>Team Building Treasure Hunt</p>
          <a href="Package.jsp" class="btn">Read More</a>
        </div>
      </div>
    </div>
  </section>
  <!-- End Packages Section -->
  
  
  <!-- About Section -->
  <section id="about">
    <div class="wrapper">
      <div class="row">
        <div class="image-section">
          <img src="AboutUs.png" alt="About Us Image">
        </div>
        <div class="content">
          <h1 class="about-heading">About Us</h1>
          <h2>Thriller Hunt</h2>
          <p>
            Welcome to Thriller Hunt, your go-to destination for unforgettable treasure hunt adventures! At Thriller Hunt, we specialize in crafting exhilarating experiences that bring together fun, teamwork, and excitement. Whether you're organizing a corporate team-building event, celebrating a special occasion like a birthday, or simply gathering friends for a day of adventure, we're here to make it extraordinary.
          </p>
          <p>
            Join us on a journey where excitement meets strategy, and let Thriller Hunt turn your next event into an unforgettable treasure trove of fun and excitement. Whether you're a seasoned treasure hunter or new to the game, our commitment to delivering exceptional experiences ensures that every adventure with us is filled with laughter, camaraderie, and the joy of discovery.
          </p>
        </div>
      </div>
    </div>
  </section>
  <!-- End About Section -->
  

  <!-- Contact Us Section -->
  <section id="contactUs">
    <div class="container">
      <div class="content">
        <div class="left-side">
          <div class="address details">
            <i class="fas fa-map-marker-alt"></i>
            <div class="topic">Address</div>
            <div class="text-one">32, 34, Jalan Munshi Abdullah</div>
            <div class="text-two">75100, Melaka</div>
          </div>
          <div class="phone details">
            <i class="fas fa-phone-alt"></i>
            <div class="topic">Phone</div>
            <div class="text-one">06-282 0840</div>
            <div class="text-two">09-343 5678</div>
          </div>
          <div class="email details">
            <i class="fas fa-envelope"></i>
            <div class="topic">Email</div>
            <div class="text-one">TreasureHunt@email.com</div>
            <div class="text-two">AdventureStarts@gmail.com</div>
          </div>
        </div>
        <div class="right-side">
          <div class="topic-text">Send us a message</div>
          <p>If you have any questions or need help, you can send us a message from here. 
          	It's our pleasure to help you.</p>
          <form id="contactForm">
            <div class="input-box">
              <input type="text" placeholder="Enter your name" required />
            </div>
            <div class="input-box">
              <input type="text" placeholder="Enter your email" required />
            </div>
            <div class="input-box message-box">
              <textarea placeholder="Enter your message" required></textarea>
            </div>
            <div class="button">
              <input type="submit" value="Send Now" />
            </div>
          </form>
        </div>
      </div>
    </div>

    <script>
      document.getElementById('contactForm').addEventListener('submit', function(event) {
        event.preventDefault();
        alert('Thank you, we will contact you!');
      });
    </script>
  </section>
  <!-- End Contact Us Section -->

  <!-- Footer -->
  <section id="footer">
    <!-- Footer content can go here -->
  </section>
  <!-- End Footer -->

  <script src="./app.js"></script>
</body>
</html>
