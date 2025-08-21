/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package addProductServlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/addProduct")
public class AddProductServlet extends HttpServlet {
  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {
    req.setCharacterEncoding("UTF-8");

    String title     = req.getParameter("title");
    String author    = req.getParameter("author");
    String publisher = req.getParameter("publisher");
    String edition   = req.getParameter("edition");
    String isbn      = req.getParameter("isbn");
    String category  = req.getParameter("category");
    String language  = req.getParameter("language");

    // (Optional) Persist to database

    req.setAttribute("title", title);
    req.setAttribute("author", author);
    req.setAttribute("publisher", publisher);
    req.setAttribute("edition", edition);
    req.setAttribute("isbn", isbn);
    req.setAttribute("category", category);
    req.setAttribute("language", language);

    req.getRequestDispatcher("/productResult.jsp").forward(req, resp);
  }
}
