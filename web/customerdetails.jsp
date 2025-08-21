<%-- 
    Document   : customerdetails.jsp
    Created on : Aug 14, 2025, 3:07:49 PM
    Author     : HP
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Customer Details</title>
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
    height: 120vh;">
  <!-- Navbar code omitted for brevity -->

  <div class="container py-5 mt-5">
    <div class="row pt-2">
      <div class="col-md-6 mx-auto">
        <div class="card p-4 rounded shadow">
          <h2 class="card-title text-center mb-4">Customer Account Details</h2>

          <div class="mb-3">
            <span class="info-label">Account Number:</span>
            <div class="info-value">${customer.accountNumber}</div>
          </div>
          <div class="mb-3">
            <span class="info-label">Full Name:</span>
            <div class="info-value">${customer.fullName}</div>
          </div>
          <div class="mb-3">
            <span class="info-label">Gender:</span>
            <div class="info-value">${customer.gender}</div>
          </div>
          <div class="mb-3">
            <span class="info-label">Email:</span>
            <div class="info-value">${customer.email}</div>
          </div>
          <div class="mb-3">
            <span class="info-label">Mobile Number:</span>
            <div class="info-value">${customer.mobile}</div>
          </div>
          <div class="mb-3">
            <span class="info-label">Address:</span>
            <div class="info-value">${customer.address}</div>
          </div>

          <div class="text-center mt-4">
            <a href="editCustomer?account=${customer.accountNumber}" class="btn btn-primary">Edit</a>
            <form action="deleteCustomer" method="post" style="display:inline;">
              <input type="hidden" name="accountNumber" value="${customer.accountNumber}" />
              <button type="submit" class="btn btn-danger ms-2">Delete</button>
            </form>
          </div>
        </div>
      </div>
    </div>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
