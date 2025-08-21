<%-- 
    Document   : CartCheckout
    Created on : Aug 18, 2025, 1:59:35 PM
    Author     : HP
--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Cart Summary</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
  <div class="container my-5">
    <h2 class="text-center mb-4">Cart Summary</h2>
    <div class="table-responsive">
      <table class="table table-bordered align-middle text-center">
        <thead class="table-dark">
          <tr>
            <th>Product</th>
            <th>Price</th>
            <th>Qty</th>
            <th>Total</th>
            <th>Action</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach items="${cartItems}" var="item">
            <tr>
              <td>${item.product.title}</td>
              <td>$${item.product.price}</td>
              <td>${item.quantity}</td>
              <td>$${item.product.price * item.quantity}</td>
              <td>
                <form action="removeFromCart" method="post">
                  <input type="hidden" name="productId" value="${item.product.id}" />
                  <button type="submit" class="btn btn-danger btn-sm">Remove</button>
                </form>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>

    <div class="row justify-content-end">
      <div class="col-md-4">
        <ul class="list-group mb-3">
          <li class="list-group-item d-flex justify-content-between">
            <strong>Subtotal</strong><span>$${subtotal}</span>
          </li>
          <li class="list-group-item d-flex justify-content-between">
            <strong>Shipping</strong><span>$${shipping}</span>
          </li>
          <li class="list-group-item d-flex justify-content-between">
            <strong>Total</strong><span>$${total}</span>
          </li>
        </ul>
      </div>
    </div>

    <div class="text-center">
      <button class="btn btn-success" onclick="window.print();">Print this Page</button>
      <a href="cart" class="btn btn-secondary">Cancel</a>
    </div>
  </div>
</body>
</html>
