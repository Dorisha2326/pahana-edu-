<%-- 
    Document   : Cart
    Created on : Aug 18, 2025, 1:51:54 PM
    Author     : HP
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Shopping Cart</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" />
  <style>
    .qty-btn { width: 32px; height: 32px; padding: 0; line-height: 1; }
    .qty-input { width: 50px; text-align: center; }
  </style>
</head>
<body style="background: url('/img/bg5.jpg') center/cover no-repeat; height:120vh;">
  <!-- Navbar omitted for brevity -->
  <div class="container py-3 mt-5">
    <h2 class="text-center mb-4">Your Cart</h2>
    <div class="table-responsive">
      <table class="table table-bordered align-middle text-center">
        <thead class="table-dark">
          <tr>
            <th>Product</th><th>Price</th><th>Qty</th><th>Total</th><th>Action</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach items="${cartItems}" var="item">
            <tr>
              <td>${item.product.title}</td>
              <td>$${item.product.price}</td>
              <td>
                <form action="updateCart" method="post" class="d-inline">
                  <input type="hidden" name="productId" value="${item.product.id}" />
                  <button name="op" value="minus" class="btn btn-outline-secondary qty-btn">−</button>
                  <input type="text" value="${item.quantity}" class="qty-input" readonly />
                  <button name="op" value="plus" class="btn btn-outline-secondary qty-btn">+</button>
                </form>
              </td>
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
        <a href="checkout" class="btn btn-success w-100">Proceed to Checkout</a>
      </div>
    </div>
  </div>
</body>
</html>
