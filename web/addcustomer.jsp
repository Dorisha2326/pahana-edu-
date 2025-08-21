<%-- 
    Document   : addcustomer.jsp
    Created on : Aug 14, 2025, 2:55:49 PM
    Author     : HP
--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Add Customer</title>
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
">
  <nav class="navbar fixed-top navbar-expand-lg bg-dark shadow-sm" data-bs-theme="dark">
    <div class="container">
      <a class="navbar-brand fw-bold" href="index.html">Pahana Edu</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarSupportedContent">
        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
          <!-- navigation items omitted for brevity -->
        </ul>
        <div class="d-flex gap-2">
          <a href="logout" class="btn btn-outline-danger">Logout</a>
        </div>
      </div>
    </div>
  </nav>

  <div class="container py-5 mt-5">
    <div class="row pt-2">
      <div class="col-md-6 mx-auto">
        <div class="card p-4 rounded shadow">
          <h1 class="text-center mb-4">Customer Information</h1>
          <form action="AddCustomerServlet" method="POST">
            <div class="mb-3">
              <label for="name" class="form-label">Full Name</label>
              <input type="text" name="name" class="form-control" id="name" required/>
            </div>

            <div class="mb-3">
              <label class="form-label">Gender</label><br/>
              <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" id="male" value="male" checked/>
                <label class="form-label" for="male">Male</label>
              </div>
              <div class="form-check form-check-inline">
                <input class="form-check-input" type="radio" name="gender" id="female" value="female"/>
                <label class="form-label" for="female">Female</label>
              </div>
            </div>

            <div class="mb-3">
              <label for="email" class="form-label">Email</label>
              <input type="email" name="email" class="form-control" id="email"/>
            </div>

            <div class="mb-3">
              <label for="mobile" class="form-label">Mobile Number</label>
              <input type="text" name="mobile" class="form-control" id="mobile" required/>
            </div>

            <div class="mb-3">
              <label for="address" class="form-label">Address</label>
              <textarea name="address" class="form-control" id="address" required></textarea>
            </div>

            <button type="submit" class="btn btn-primary w-100">Save Customer</button>
          </form>
        </div>
      </div>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
