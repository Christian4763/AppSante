package Servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.Vector;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import modele.*;


public class ConsultationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {
        
        try {
            // Création d'une consultation (formulaire)
            Medecin medecin = Medecin.findById(Integer.parseInt(req.getParameter("medecin")));
            Patient patient = Patient.findById(Integer.parseInt(req.getParameter("patient")));
            Etablissement etablissement = Etablissement.findById(Integer.parseInt(req.getParameter("etablissement")));
            LocalDate dateConsult = LocalDate.parse(req.getParameter("dateConsultation"));
            Float poids = Float.parseFloat(req.getParameter("poids"));
            Float temperature = Float.parseFloat(req.getParameter("temperature"));
            int BPM = Integer.parseInt(req.getParameter("BPM"));
            int tensionSystolique = Integer.parseInt(req.getParameter("tensionSystolique"));
            int tenstionDiastolique = Integer.parseInt(req.getParameter("tensionDiastolique"));
            String symptome = req.getParameter("symptome");
            String diagnostic = req.getParameter("diagnostic");
            // Logique pour créer une consultation avec les informations fournies
            // Par exemple, vous pouvez créer un objet Consultation et l'enregistrer dans la base de données
            Consultation consultation = new Consultation(medecin, patient, etablissement, dateConsult, poids, temperature, BPM, tensionSystolique, tenstionDiastolique, symptome, diagnostic);
            consultation.save();
        } catch (Exception e) {
            throw new ServletException("Erreur lors de l'enregistrement de la consultation", e);
        }
        res.sendRedirect(req.getContextPath() + "/Consultation/consultation?action=S");
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException{
        String action = req.getParameter("action");
        if ("S".equals(action)) {
            try{
                req.setAttribute("medecins", Medecin.findAll());
                req.setAttribute("patients", Patient.findAll());
                req.setAttribute("etablissements", Etablissement.findAll());
                req.getRequestDispatcher("form.jsp").forward(req, res);

            } catch (Exception e) {
                throw new ServletException("Erreur lors du traitement de la requête", e);
            }
        }
        else if ("L".equals(action)) {
            try{
                req.setAttribute("consultations", Consultation.findAll());
                req.setAttribute("medecins", Medecin.findAll());
                req.setAttribute("patients", Patient.findAll());
                req.setAttribute("etablissements", Etablissement.findAll());
                req.getRequestDispatcher("liste.jsp").forward(req, res);

            } catch (Exception e) {
                throw new ServletException("Erreur lors du traitement de la requête", e);
            }
        }
        else if ("F".equals(action)) {
            try{
                int idMedecin = Integer.parseInt(req.getParameter("medecin"));
                int idPatient = Integer.parseInt(req.getParameter("patient"));
                int idEtablissement = Integer.parseInt(req.getParameter("etablissement"));
                FiltreConsultation filtre = new FiltreConsultation(idMedecin, idPatient, idEtablissement);
                req.setAttribute("consultations", Consultation.findByFilters(filtre));
                req.setAttribute("medecins", Medecin.findAll());
                req.setAttribute("patients", Patient.findAll());
                req.setAttribute("etablissements", Etablissement.findAll());
                req.getRequestDispatcher("liste.jsp").forward(req, res);

            } catch (Exception e) {
                throw new ServletException("Erreur lors du traitement de la requête", e);
            }
        }
        else if("D".equals(action)){
            try{
                int idConsultation = Integer.parseInt(req.getParameter("id"));
                Consultation consultation = Consultation.findById(idConsultation);
                req.setAttribute("consultation", consultation);
                req.getRequestDispatcher("fiche.jsp").forward(req, res);
            } catch (Exception e) {
                throw new ServletException("Erreur lors du traitement de la requête", e);
            }
        }
    }

}
