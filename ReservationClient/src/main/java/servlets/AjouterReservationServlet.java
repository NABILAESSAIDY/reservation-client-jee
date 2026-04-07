package servlets;

import model.Reservation;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ajouterReservation")   // ← correspond à action="ajouterReservation" dans le formulaire
public class AjouterReservationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Récupérer TOUS les champs
        String nom       = request.getParameter("nom");
        String prenom    = request.getParameter("prenom");
        String telephone = request.getParameter("telephone");
        String email     = request.getParameter("email");
        String type      = request.getParameter("type");
        String prixStr   = request.getParameter("prix");
        String vue       = request.getParameter("vue");

        // Vérification : si au moins un champ est vide → erreur
        if (nom.isEmpty() || prenom.isEmpty() || telephone.isEmpty() ||
            email.isEmpty() || prixStr.isEmpty() || vue.isEmpty()) {

            request.setAttribute("error", "true");  // JSP lit ça et affiche le message
            RequestDispatcher rd = request.getRequestDispatcher("formulaireReservation.jsp");
            rd.forward(request, response);
            return;  // ← STOP, ne pas continuer
        }

        // Tous les champs OK → créer l'objet
        Reservation r = new Reservation();
        r.setNom(nom);
        r.setPrenom(prenom);
        r.setTelephone(telephone);
        r.setEmail(email);
        r.setType(type);
        r.setPrix(Double.parseDouble(prixStr));
        r.setVue(vue);

        request.setAttribute("success", "true");
        request.setAttribute("reservation", r);
        RequestDispatcher rd = request.getRequestDispatcher("afficherReservation.jsp");
        rd.forward(request, response);
    }
}