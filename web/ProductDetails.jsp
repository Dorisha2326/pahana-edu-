<%-- 
    Document   : ProductDetails
    Created on : Aug 18, 2025, 12:57:15 PM
    Author     : HP
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Product Details</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body style="background-image: url('/img/bg4.jpg'); background-size: cover; background-repeat: no-repeat; background-position: center center; height:120vh;">
  <nav class="navbar fixed-top navbar-expand-lg bg-dark shadow-sm" data-bs-theme="dark">
    <!-- Navbar content omitted for brevity -->
  </nav>

  <div class="container py-5 mt-5">
    <div class="row pt-2">
      <div class="col-md-6 mx-auto">
        <div class="card p-4 rounded shadow">
          <h2 class="card-title text-center mb-4">Product Details</h2>
          <div class="mb-3"><strong>Book Id:</strong> ${product.id}</div>
          <div class="mb-3"><strong>Title:</strong> ${product.title}</div>
          <div class="mb-3"><strong>Author:</strong> ${product.author}</div>
          <div class="mb-3"><strong>Publisher:</strong> ${product.publisher}</div>
          <div class="mb-3"><strong>Edition:</strong> ${product.edition}</div>
          <div class="mb-3"><strong>ISBN Number:</strong> ${product.isbn}</div>
          <div class="mb-3"><strong>Category:</strong> ${product.category}</div>
          <div class="mb-3"><strong>Language:</strong> ${product.language}</div>
          <div class="text-center mt-4">
            <a href="editProduct?id=${product.id}" class="btn btn-primary">Edit</a>
            <form method="post" action="deleteProduct" style="display:inline;">
              <input type="hidden" name="id" value="${product.id}" />
              <button type="submit" class="btn btn-danger ms-2">Delete</button>
            </form>
          </div>
        </div>
      </div>
    </div>
  </div>
</body>
</html>
