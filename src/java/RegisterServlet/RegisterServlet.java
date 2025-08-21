/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package RegisterServlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {

    String username = request.getParameter("username");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String confirmPassword = request.getParameter("confirm_password");

    if (!password.equals(confirmPassword)) {
      request.setAttribute("errorMessage", "Passwords do not match.");
      request.getRequestDispatcher("register.jsp").forward(request, response);
      return;
    }

    // TODO: Add database logic here (e.g., using DAO with JDBC) for real apps
    request.setAttribute("successMessage", "Registration successful! Please login.");
    request.getRequestDispatcher("login.jsp").forward(request, response);
  }
}
