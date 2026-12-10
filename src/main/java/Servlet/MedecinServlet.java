package Servlet;


import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.Vector;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import modele.Specialite;
import modele.Medecin;
import modele.FiltreMedecin;

public class MedecinServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {

        // Suppression (appelée en AJAX, méthode POST)
        if ("S".equals(req.getParameter("action"))) {
            res.setContentType("application/json;charset=UTF-8");
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Medecin.delete(id);
                res.getWriter().write("{\"success\":true}");
            } catch (Exception e) {
                log("Suppression du medecin impossible", e);
                res.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                res.getWriter().write("{\"success\":false,\"message\":\"Impossible de supprimer ce m\u00e9decin.\"}");
            }
            return;
        }

        // Création d'un patient (formulaire)
        String nom = req.getParameter("nom");
        String prenom = req.getParameter("prenom");
        char sexe = req.getParameter("sexe").charAt(0);
        LocalDate dateNaissance = LocalDate.parse(req.getParameter("dateNaissance"));
        String lieuNaissance = req.getParameter("lieuNaissance");
        String numeroTelephone = req.getParameter("telephone");
        int numeroTel = 0;
        if (numeroTelephone != null && !numeroTelephone.trim().isEmpty()) {
            numeroTel = Integer.parseInt(numeroTelephone.trim());
        }
        String cin = req.getParameter("cin");
        long CIN = 0;
        if (cin != null && !cin.trim().isEmpty()) {
            CIN = Long.parseLong(cin.trim());
        }
        String adresse = req.getParameter("adresse");
        List<Specialite> specialites = new Vector<>();
        String[] spe = req.getParameterValues("specialites");
        for (String idSpe : spe) {
            Specialite s = new Specialite(Integer.parseInt(idSpe));
            specialites.add(s);
        }

        try {
            Medecin medecin = new Medecin(nom, prenom, sexe, dateNaissance, lieuNaissance, numeroTel, CIN, adresse, specialites);
            medecin.save();
        } catch (Exception e) {
            throw new ServletException("Erreur lors de l'enregistrement du medecin", e);
        }
        res.sendRedirect("medecin?action=L");
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException{
        String action = req.getParameter("action");
        if ("S".equals(action)) {
            try{
                req.setAttribute("specialites", Specialite.findAll());
                req.getRequestDispatcher("form.jsp").forward(req, res);
            } 
            catch(Exception e){
                throw new ServletException("Erreur lors de la recuperation des specialites", e); 
            }
        }
        else if ("L".equals(action)) {
            try{
                req.setAttribute("specialites_disponibles", Specialite.viewDispo());
                req.setAttribute("medecins", Medecin.findAll());
                req.getRequestDispatcher("liste.jsp").forward(req, res);
            } 
            catch(Exception e){
                throw new ServletException("Erreur lors de la recuperation des medecins", e); 
            }
        }
        else if ("D".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Medecin m = Medecin.findById(id);
                if (m == null) {
                    res.sendError(HttpServletResponse.SC_NOT_FOUND, "Medecin introuvable");
                    return;
                }
                req.setAttribute("medecin", m);
                req.getRequestDispatcher("fiche.jsp").forward(req, res);
            } catch (NumberFormatException e) {
                res.sendError(HttpServletResponse.SC_BAD_REQUEST, "id invalide");
            } catch (Exception e) {
                throw new ServletException("Erreur lors de la recuperation du medecin", e);
            }
        }
        else if ("F".equals(action)) {
            String nom = req.getParameter("nom");
            String[] spe = req.getParameterValues("specialites");
            List<Specialite> specialites = new Vector<>();
            if (spe != null) {
                for (String idSpe : spe) {
                    try {
                        Specialite s = new Specialite(Integer.parseInt(idSpe));
                        specialites.add(s);
                    } catch (NumberFormatException e) {
                        // identifiant invalide : ignoré
                    }
                }
            }
            FiltreMedecin filtre = new FiltreMedecin(nom, specialites);
            try{
                req.setAttribute("specialites_disponibles", Specialite.viewDispo());
                req.setAttribute("medecins", Medecin.findByFilter(filtre));
                req.getRequestDispatcher("liste.jsp").forward(req, res);
            } 
            catch(Exception e){
                throw new ServletException("Erreur lors de la recuperation des medecins filtrés", e); 
            }
        }
    }
}
