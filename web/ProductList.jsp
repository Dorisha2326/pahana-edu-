<%-- 
    Document   : ProductList
    Created on : Aug 18, 2025, 1:45:57 PM
    Author     : HP
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Product List</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body style="background-image: url('/img/bg4.jpg'); background-size: cover; background-repeat: no-repeat; background-position: center center; height: 120vh;">
  <!-- Navbar omitted for brevity -->
  <div class="container py-5 mt-5">
    <div class="card p-4">
      <div class="row pt-2">
        <div class="col-12 text-center"><h1>Product Table</h1></div>
      </div>
      <table class="table table-bordered align-middle text-center">
        <thead class="table-dark">
          <tr>
            <th>Book Id</th><th>Title</th><th>Author</th><th>Edition</th>
            <th>ISBN Number</th><th>Category</th><th>Language</th><th>Action</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach items="${productList}" var="product">
            <tr>
              <td>${product.id}</td>
              <td>${product.title}</td>
              <td>${product.author}</td>
              <td>${product.edition}</td>
              <td>${product.isbn}</td>
              <td>${product.category}</td>
              <td>${product.language}</td>
              <td>
                <a href="productDetails?id=${product.id}" class="btn btn-outline-success">View</a>
                <a href="editProduct?id=${product.id}" class="btn btn-outline-primary">Edit</a>
                <form action="deleteProduct" method="post" style="display:inline;">
                  <input type="hidden" name="id" value="${product.id}" />
                  <button type="submit" class="btn btn-outline-danger">Delete</button>
                </form>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</body>
</html>
