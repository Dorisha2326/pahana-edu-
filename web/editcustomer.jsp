<%-- 
    Document   : editcustomer
    Created on : Aug 14, 2025, 3:30:20 PM
    Author     : HP
--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>Edit Customer</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous"/>
</head>
<body style="
    background-image: url('img/bg3.jpg');
    background-size: cover;
    background-repeat: no-repeat;
    background-position: center center;">
  <!-- Navbar code omitted for brevity -->

  <div class="container py-5 mt-5">
    <div class="row pt-2">
      <div class="col-md-6 mx-auto">
        <div class="card p-4 rounded shadow">
          <h1 class="text-center mb-4">Edit Customer Information</h1>
          <form action="editCustomer" method="post">
            <input type="hidden" name="accountNumber" value="${customer.accountNumber}" />

            <div class="mb-3">
              <label for="name" class="form-label">Full Name</label>
              <input type="text" name="name" class="form-control" id="name"
                     value="${customer.fullName}" required />
            </div>

            <div class="mb-3">
              <label class="form-label">Gender</label><br/>
              <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" id="male" value="male"
                       ${customer.gender == 'male' ? 'checked' : ''} />
                <label class="form-label" for="male">Male</label>
              </div>
              <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" id="female" value="female"
                       ${customer.gender == 'female' ? 'checked' : ''} />
                <label class="form-label" for="female">Female</label>
              </div>
            </div>

            <div class="mb-3">
              <label for="email" class="form-label">Email</label>
              <input type="email" name="email" class="form-control" id="email"
                     value="${customer.email}" />
            </div>

            <div class="mb-3">
              <label for="mobile" class="form-label">Mobile Number</label>
              <input type="text" name="mobile" class="form-control" id="mobile"
                     value="${customer.mobile}" required />
            </div>

            <div class="mb-3">
              <label for="address" class="form-label">Address</label>
              <textarea name="address" class="form-control" id="address"
                        required>${customer.address}</textarea>
            </div>

            <button type="submit" class="btn btn-primary w-100">Update Customer</button>
          </form>
        </div>
      </div>
    </div>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
