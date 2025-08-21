/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package UpdateProductServlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/updateProduct")
public class UpdateProductServlet extends HttpServlet {
  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {
    req.setCharacterEncoding("UTF-8");

    Product updated = new Product(
      req.getParameter("title"),
      req.getParameter("author"),
      req.getParameter("publisher"),
      req.getParameter("edition"),
      req.getParameter("isbn"),
      req.getParameter("category"),
      req.getParameter("language")
    );

    // Here you would update the database or business layer...

    req.setAttribute("product", updated);
    req.getRequestDispatcher("/editResult.jsp").forward(req, resp);
  }
}
