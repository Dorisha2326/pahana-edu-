/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package addcustomer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/AddCustomerServlet")
public class AddCustomerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        // Read form parameters
        String name    = request.getParameter("name");
        String gender  = request.getParameter("gender");
        String email   = request.getParameter("email");
        String mobile  = request.getParameter("mobile");
        String address = request.getParameter("address");

        // Log or process the data
        // Here you could insert customer details into database using JDBC or service layer

        // For demonstration, forward to a JSP with success message
        request.setAttribute("message", "Customer added successfully!");
        request.getRequestDispatcher("customerConfirmation.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        response.sendRedirect("addCustomer.jsp");
    }
}
