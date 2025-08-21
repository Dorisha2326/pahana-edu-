/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package CartSummaryServlet ;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet("/cartSummary")
public class CartSummaryServlet extends HttpServlet {
  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {

    HttpSession session = req.getSession();
    @SuppressWarnings("unchecked")
    List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cart");
    if (cartItems == null) {
      cartItems = new java.util.ArrayList<>();
    }

    double subtotal;
      subtotal = cartItems.stream()
              .mapToDouble(item -> item.getProduct().getPrice() * item.getQuantity())
              .sum();
    double shipping = (subtotal > 0) ? 5.0 : 0.0;
    double total = subtotal + shipping;

    req.setAttribute("cartItems", cartItems);
    req.setAttribute("subtotal", subtotal);
    req.setAttribute("shipping", shipping);
    req.setAttribute("total", total);

    req.getRequestDispatcher("/WEB-INF/views/cartSummary.jsp")
       .forward(req, resp);
  }
}
