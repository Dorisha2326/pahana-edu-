/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package CustomerListServlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/customerList")
public class CustomerListServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        // Example data; replace with database retrieval logic as needed
        List<Customer> customers = new ArrayList<>();
        customers.add(new Customer("75235678", "Buyravy Phakeerathan", "female", "buy31@gmail.com", "0770564422", "Nelliady"));
        customers.add(new Customer("75674378", "Athithiya Manoharan", "female", "arthi27@gmail.com", "0765467843", "Kaddaively Karaveddy"));
        // Add other customers...

        // Make the list available to the JSP
        request.setAttribute("customers", customers);

        // Forward to JSP for presentation
        request.getRequestDispatcher("/customerList.jsp").forward(request, response);
    }
}
