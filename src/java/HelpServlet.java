
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

@WebServlet("/help")
public class HelpServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<!DOCTYPE html>");
        out.println("<html lang=\"en\">");
        out.println("<head>");
        out.println("<meta charset=\"UTF-8\" />");
        out.println("<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />");
        out.println("<title>Help</title>");
        out.println("<link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css\" rel=\"stylesheet\" />");
        out.println("<link href=\"https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css\" rel=\"stylesheet\" />");
        out.println("<link rel=\"stylesheet\" href=\"/css/style.css\" />");
        out.println("</head>");
        out.println("<body>");
        out.println("<nav class=\"navbar fixed-top navbar-expand-lg bg-dark shadow-sm\" data-bs-theme=\"dark\">");
        out.println("<div class=\"container\">");
        out.println("<a class=\"navbar-brand fw-bold\" href=\"/index.html\">Pahana Edu</a>");
        out.println("<button class=\"navbar-toggler\" type=\"button\" data-bs-toggle=\"collapse\" data-bs-target=\"#navbarSupportedContent\">");
        out.println("<span class=\"navbar-toggler-icon\"></span>");
        out.println("</button>");
        out.println("<div class=\"collapse navbar-collapse\" id=\"navbarSupportedContent\">");
        out.println("<ul class=\"navbar-nav me-auto mb-2 mb-lg-0\">");
        out.println("<li class=\"nav-item dropdown\">");
        out.println("<a class=\"nav-link dropdown-toggle active\" href=\"#\" role=\"button\" data-bs-toggle=\"dropdown\" aria-expanded=\"false\">");
        out.println("Customer");
        out.println("</a>");
        out.println("<ul class=\"dropdown-menu\">");
        out.println("<li><a class=\"dropdown-item\" href=\"/customers/add-customer.html\">Add</a></li>");
        out.println("<li><a class=\"dropdown-item\" href=\"/customers/customer-list.html\">Customer List</a></li>");
        out.println("</ul>");
        out.println("</li>");
        out.println("<li class=\"nav-item dropdown\">");
        out.println("<a class=\"nav-link dropdown-toggle active\" href=\"#\" role=\"button\" data-bs-toggle=\"dropdown\" aria-expanded=\"false\">");
        out.println("Product");
        out.println("</a>");
        out.println("<ul class=\"dropdown-menu\">");
        out.println("<li><a class=\"dropdown-item\" href=\"/products/add-product.html\">Add</a></li>");
        out.println("<li><a class=\"dropdown-item\" href=\"/products/product-list.html\">Product List</a></li>");
        out.println("</ul>");
        out.println("</li>");
        out.println("<li class=\"nav-item\"><a class=\"nav-link active\" aria-current=\"page\" href=\"/help.html\">Help</a></li>");
        out.println("</ul>");
        out.println("<form class=\"d-flex\" role=\"search\">");
        out.println("<div class=\"d-flex gap-2\">");
        out.println("<a href=\"/auth/logout.html\" class=\"btn btn-outline-danger\">Logout</a>");
        out.println("</div>");
        out.println("</form>");
        out.println("</div>");
        out.println("</div>");
        out.println("</nav>");
        out.println("<div class=\"container mt-5\">");
        out.println("<div class=\"row pt-5\">");
        out.println("<h1 class=\"text-center mb-4\">Need Help?</h1>");
        out.println("</div>");
        out.println("<div class=\"card\">");
        out.println("<div class=\"card-body\">");
        out.println("<div class=\"accordion\" id=\"helpAccordion\">");
        out.println("<div class=\"accordion-item\">");
        out.println("<h2 class=\"accordion-header\" id=\"headingOne\">");
        out.println("<button class=\"accordion-button collapsed\" type=\"button\" data-bs-toggle=\"collapse\" data-bs-target=\"#collapseOne\">");
        out.println("Question 1");
        out.println("</button>");
        out.println("</h2>");
        out.println("<div id=\"collapseOne\" class=\"accordion-collapse collapse\" data-bs-parent=\"#helpAccordion\">");
        out.println("<div class=\"accordion-body\">answer 1</div>");
        out.println("</div>");
        out.println("</div>");
        out.println("<div class=\"accordion-item\">");
        out.println("<h2 class=\"accordion-header\" id=\"headingTwo\">");
        out.println("<button class=\"accordion-button collapsed\" type=\"button\" data-bs-toggle=\"collapse\" data-bs-target=\"#collapseTwo\">");
        out.println("Question 2");
        out.println("</button>");
        out.println("</h2>");
        out.println("<div id=\"collapseTwo\" class=\"accordion-collapse collapse\" data-bs-parent=\"#helpAccordion\">");
        out.println("<div class=\"accordion-body\">answer 2</div>");
        out.println("</div>");
        out.println("</div>");
        out.println("</div>");
        out.println("</div>");
        out.println("</div>");
        out.println("</div>");
        out.println("<a href=\"/order/cart.html\" class=\"btn btn-primary cart-btn\">");
        out.println("<i class=\"bi bi-cart-fill\"></i>");
        out.println("</a>");
        out.println("<script src=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js\" integrity=\"sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q\" crossorigin=\"anonymous\"></script>");
        out.println("</body>");
        out.println("</html>");
    }
}
