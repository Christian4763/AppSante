package Servlet;

import modele.Consultation;
import modele.Patient;
import java.time.LocalDate;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonPrimitive;
import com.google.gson.JsonSerializer;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class PatientServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {
        String action = req.getParameter("action");

        // Suppression (appelée en AJAX, méthode POST)
        if ("S".equals(action)) {
            res.setContentType("application/json;charset=UTF-8");
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Patient.delete(id);
                res.getWriter().write("{\"success\":true}");
            } catch (Exception e) {
                res.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                res.getWriter().write("{\"success\":false,\"message\":\"Impossible de supprimer ce patient.\"}");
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

        try {
            Patient patient = new Patient(nom, prenom, sexe, dateNaissance, lieuNaissance, numeroTel, CIN, adresse);
            patient.save();
        } catch (Exception e) {
            throw new ServletException("Erreur lors de l'enregistrement du patient", e);
        }
        res.sendRedirect("patient?action=L");
    }
    
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {
        String action = req.getParameter("action");
        
        if ("F".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                Patient p = Patient.findById(id);
                if (p == null) {
                    res.sendError(HttpServletResponse.SC_NOT_FOUND, "Patient introuvable");
                    return;
                }
                req.setAttribute("patient", p);
                req.getRequestDispatcher("fiche.jsp").forward(req, res);
            } catch (Exception e) {
                throw new ServletException("Erreur lors de la récupération du patient", e);
            }
        } else if("L".equals(action)) {
            try {
                req.setAttribute("patients", Patient.findAll());
                req.getRequestDispatcher("liste.jsp").forward(req, res);
            } catch (Exception e) {
                throw new ServletException("Erreur lors de la récupération des patients", e);
            }
        }
        else if ("C".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                List<Consultation> consultations = Consultation.findByIdPatient(id);

                res.setContentType("application/json");
                res.setCharacterEncoding("UTF-8");

                if (consultations == null) {
                    res.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    res.getWriter().write("{\"erreur\":\"Aucune consultation\"}");
                    return;
                }

                Gson g = new GsonBuilder()
                    .registerTypeAdapter(LocalDate.class,
                        (JsonSerializer<LocalDate>) (d, t, c) -> new JsonPrimitive(d.toString()))
                    .create();
                res.getWriter().write(g.toJson(consultations));
            } catch (NumberFormatException e) {
                res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                res.getWriter().write("{\"erreur\":\"id invalide\"}");
            } catch (Exception e) {
                throw new ServletException("Erreur lors de la récupération des consultations", e);
            }
        }
        else if (action == null) {
            try {
                res.setHeader("Access-Control-Allow-Origin", "*");
                int id = Integer.parseInt(req.getParameter("id"));
                Patient p = Patient.findById(id);
                
                res.setContentType("application/json");
                res.setCharacterEncoding("UTF-8");
                
                if (p == null) {
                    res.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    res.getWriter().write("{\"erreur\":\"Patient introuvable\"}");
                    return;
                }

                Gson g = new GsonBuilder()
                    .registerTypeAdapter(LocalDate.class,
                        (JsonSerializer<LocalDate>) (d, t, c) -> new JsonPrimitive(d.toString()))
                    .create();
                res.getWriter().write(g.toJson(p));
            } catch (NumberFormatException e) {
                res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                res.getWriter().write("{\"erreur\":\"id invalide\"}");
            } catch (Exception e) {
                throw new ServletException("Erreur lors de la récupération du patient", e);
            }
        }
    }
}