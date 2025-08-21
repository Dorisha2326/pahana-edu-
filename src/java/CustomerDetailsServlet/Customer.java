/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package CustomerDetailsServlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
/**
 *
 * @author HP
 */
class Customer {

    Customer() {
        this("75235678", "Buyravy Phakeerathan", "Female", "buy31@gmail.com", "0770564422", "Nelliady");
    }

    Customer(String string, String buyravy_Phakeerathan, String female, String buy31gmailcom, String string1, String nelliady) {
    }
    

@WebServlet("/customerDetails")
public class CustomerDetailsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        // Simulated retrieval of customer data (replace with real data access)
        Customer customer = new Customer("75235678", "Buyravy Phakeerathan", "Female",
                                         "buy31@gmail.com", "0770564422", "Nelliady");

        // Make customer object available to the JSP
        request.setAttribute("customer", customer);

        // Forward request to JSP for rendering
        request.getRequestDispatcher("/customerDetails.jsp").forward(request, response);
    }
}

}
