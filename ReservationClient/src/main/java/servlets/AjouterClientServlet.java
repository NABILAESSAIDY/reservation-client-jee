package servlets;

import model.Client;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ajouterClient")
public class AjouterClientServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nom       = request.getParameter("nom");
        String prenom    = request.getParameter("prenom");
        String telephone = request.getParameter("telephone");
        String email     = request.getParameter("email");

        if (nom.isEmpty() || prenom.isEmpty() || telephone.isEmpty() || email.isEmpty()) {

            request.setAttribute("error", "true");
            request.getRequestDispatcher("formulaireClient.jsp")
                   .forward(request, response);
            return;
        }

        Client client = new Client();
        client.setNom(nom);
        client.setPrenom(prenom);
        client.setTelephone(telephone);
        client.setEmail(email);
        
        request.setAttribute("success", "true");
        request.setAttribute("client", client);
        request.getRequestDispatcher("afficherClient.jsp")
               .forward(request, response);
    }
}