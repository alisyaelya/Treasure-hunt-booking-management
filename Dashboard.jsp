<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" type="text/css" href="list.css">
<title>Dashboard</title>
</head>
<body>
    <div class="container">
        <nav class="nav">
            <a href="index.jsp">Home</a> |
            <a href="#booking-list" data-after="listBookingController">Booking List</a> |
            <a href="#user-list">User List</a>
        </nav>
        <section id="booking-list">
           <h1>Booking List</h1>
    <table>
        <thead>
            <tr>
                <th>Id</th>
                <th>Name</th>
                <th>Email</th>
                <th>Package</th>
                <th>Price</th>
            </tr>
        </thead>
        <tbody>
            <%-- Iterate over bookings and display each booking --%>
            <c:forEach var="booking" items="${bookings}">
                <tr>
                    <td>${booking.id}</td>
                    <td>${booking.name}</td>
                    <td>${booking.email}</td>
                    <td>${booking.packageName}</td>
                    <td>${booking.price}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
        </section>
        <section id="user-list">
          <h1>User List</h1>
    <table>
        <thead>
            <tr>
                <th>Id</th>
                <th>Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Password</th>
            </tr>
        </thead>
        <tbody>
            <%-- Iterate over users and display each user --%>
            <c:forEach var="user" items="${users}">
                <tr>
                    <td>${user.id}</td>
                    <td>${user.name}</td>
                    <td>${user.email}</td>
                    <td>${user.phone}</td>
                    <td>${user.password}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
        </section>
    </div>
</body>
</html>
