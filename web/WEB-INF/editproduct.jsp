<%-- 
    Document   : editproduct
    Created on : Aug 18, 2025, 12:43:59 PM
    Author     : HP
--%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Edit Product</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background: url('/img/bg4.jpg') center/cover no-repeat;">
  <div class="container py-5 mt-5">
    <div class="col-md-6 mx-auto shadow p-4 bg-white rounded">
      <h1 class="text-center mb-4">Product Information</h1>
      <form action="updateProduct" method="post">
        <div class="mb-3"><label>Title</label>
          <input type="text" name="title" class="form-control" value="${product.title}" required>
        </div>
        <div class="mb-3"><label>Author</label>
          <input type="text" name="author" class="form-control" value="${product.author}" required>
        </div>
        <div class="mb-3"><label>Publisher</label>
          <input type="text" name="publisher" class="form-control" value="${product.publisher}" required>
        </div>
        <div class="mb-3"><label>Edition</label>
          <input type="text" name="edition" class="form-control" value="${product.edition}" required>
        </div>
        <div class="mb-3"><label>ISBN Number</label>
          <input type="text" name="isbn" class="form-control" value="${product.isbn}" required>
        </div>
        <div class="mb-3"><label>Category</label>
          <input type="text" name="category" class="form-control" value="${product.category}" required>
        </div>
        <div class="mb-3"><label>Language</label>
          <input type="text" name="language" class="form-control" value="${product.language}" required>
        </div>
        <button type="submit" class="btn btn-primary w-100">Update Product</button>
      </form>
    </div>
  </div>
</body>
</html>
