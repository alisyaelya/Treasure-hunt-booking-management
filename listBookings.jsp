<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Booking List</title>
<link href="css/bootstrap.min.css" rel="stylesheet">
<link href="list.css" rel="stylesheet">
</head>
<body>
<div class="container">
    <div class="nav">
        <a href="index.jsp">Home</a>
        <a href="ListBookingController">Booking List</a>
        <a href="UserList">User List</a>
    </div>
    <h1>Booking List</h1>
    <table>
        <tr>
            <th>Id</th>
            <th>Name</th>
            <th>Email</th>
            <th>Package</th>
            <th colspan="3">Action</th>
        </tr>
        <c:forEach items="${bookings}" var="booking" varStatus="bookings">
        <tr>
            <td><c:out value="${booking.id}"/></td>
            <td><c:out value="${booking.name}"/></td>
            <td><c:out value="${booking.email}"/></td>    
            <td><c:out value="${booking.packageName}"/></td>      
            <td><a class="btn btn-info" href="ViewBookingController?id=<c:out value="${booking.id}"/>">View</a></td>
            <td><a class="btn btn-primary" href="UpdateBookingController?id=<c:out value="${booking.id}"/>">Update</a></td>
            <td><button class="btn btn-danger" id="<c:out value="${booking.id}"/>" onclick="confirmation(this.id)">Delete</button></td>    
        </tr>
        </c:forEach>
    </table>
</div>
<script>
function confirmation(id){                      
      console.log(id);
      var r = confirm("Are you sure you want to delete?");
      if (r == true) {                  
          location.href = 'DeleteBookingController?id=' + id;
          alert("Booking successfully deleted");            
      } else {                  
          return false;    
      }
}
</script>
</body>
</html>