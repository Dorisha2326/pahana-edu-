<%-- 
    Document   : addproduct.jsp
    Created on : Aug 18, 2025, 12:19:52 PM
    Author     : HP
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>Add Product</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
  <div class="container py-5 mt-5">
    <div class="col-md-6 mx-auto shadow p-4 bg-white rounded">
      <h1 class="text-center mb-4">Product Information</h1>
      <form method="post" action="addProduct">
        <div class="mb-3"><label for="title">Title</label><input type="text" name="title" id="title" class="form-control" required></div>
        <div class="mb-3"><label for="author">Author</label><input name="author" id="author" class="form-control" required></div>
        <div class="mb-3"><label for="publisher">Publisher</label><input name="publisher" id="publisher" class="form-control" required></div>
        <div class="mb-3"><label for="edition">Edition</label><input name="edition" id="edition" class="form-control" required></div>
        <div class="mb-3"><label for="isbn">ISBN</label><input name="isbn" id="isbn" class="form-control" required></div>
        <div class="mb-3"><label for="category">Category</label><input name="category" id="category" class="form-control" required></div>
        <div class="mb-3"><label for="language">Language</label><input name="language" id="language" class="form-control" required></div>
        <button type="submit" class="btn btn-primary w-100">Save Product</button>
      </form>
    </div>
  </div>
</body>
</html>
