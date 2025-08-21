<%-- 
    Document   : customerlist.jsp
    Created on : Aug 14, 2025, 3:19:58 PM
    Author     : HP
--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Customer List</title>
  <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
    rel="stylesheet"
    crossorigin="anonymous"/>
</head>
<body style="
    background-image: url('img/bg3.jpg');
    background-size: cover;
    background-repeat: no-repeat;
    background-position: center center;
    height: 100vh;">
  <!-- Navbar omitted for brevity -->

  <div class="container py-5 mt-5">
    <div class="card p-4">
      <div class="row py-2">
        <div class="col-12 text-center">
          <h1>All Customers</h1>
        </div>
      </div>
      <table class="table table-bordered align-middle text-center">
        <thead class="table-dark">
          <tr>
            <th>Account Number</th>
            <th>Full Name</th>
            <th>Gender</th>
            <th>Email</th>
            <th>Mobile Number</th>
            <th>Address</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach items="${customers}" var="cust">
            <tr>
              <th scope="row">${cust.accountNumber}</th>
              <td>${cust.fullName}</td>
              <td>${cust.gender}</td>
              <td>${cust.email}</td>
              <td>${cust.mobile}</td>
              <td>${cust.address}</td>
              <td>
                <a href="customerDetails?account=${cust.accountNumber}" class="btn btn-outline-success">View</a>
                <a href="editCustomer?account=${cust.accountNumber}" class="btn btn-outline-primary">Edit</a>
                <form action="deleteCustomer" method="post" style="display:inline;">
                  <input type="hidden" name="accountNumber" value="${cust.accountNumber}"/>
                  <button type="submit" class="btn btn-outline-danger">Delete</button>
                </form>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
