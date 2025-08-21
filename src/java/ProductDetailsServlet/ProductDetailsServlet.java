/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package ProductDetailsServlet;

import UpdateProductServlet.Product;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/productDetails")
public class ProductDetailsServlet extends HttpServlet {
  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {
    String id = req.getParameter("id");
    // In real app: fetch from database. Here, mock:
    Product product = ProductDAO.getProductById(id);

    req.setAttribute("product", product);
    req.getRequestDispatcher("/WEB-INF/views/productDetails.jsp")
       .forward(req, resp);
  }
}
