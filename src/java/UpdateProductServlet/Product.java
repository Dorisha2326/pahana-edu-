/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package UpdateProductServlet;

/**
 *
 * @author HP
 */
public class Product {

    public Product() {
        this(req.getParameter("title"), req.getParameter("author"), req.getParameter("publisher"), req.getParameter("edition"), req.getParameter("isbn"), req.getParameter("category"), req.getParameter("language"));
    }

    public Product(String parameter, String parameter1, String parameter2, String parameter3, String parameter4, String parameter5, String parameter6) {
    }
    
}
