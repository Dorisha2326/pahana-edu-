/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package EditProductServlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/editProduct")
public class EditProductServlet extends HttpServlet {
  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {
    // Simulated existing product data
    Product product = new Product("Clean Code","Robert C. Martin","Pearson","25th","9780061122415","Fiction","English");

    req.setAttribute("product", product);
    req.getRequestDispatcher("/editProduct.jsp").forward(req, resp);
  }
}
