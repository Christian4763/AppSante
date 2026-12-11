<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modele.Patient" %>
<%
Patient patient = (Patient) request.getAttribute("patient");
pageContext.setAttribute("titrePage", "Fiche patient");
pageContext.setAttribute("navActif", "patient");
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

        <div class="panneau">
            <div class="panneau-corps">
                <div class="fiche-entete">
                    <span class="avatar av-<%= patient.getId() % 4 %>"><%= initiales(patient.getNom(), patient.getPrenom()) %></span>
                    <div>
                        <h2><%= esc(patient.getNom()) %> <%= esc(patient.getPrenom()) %></h2>
                        <span class="badge g-<%= patient.getGenre() %>"><%= genreLibelle(patient.getGenre()) %></span>
                    </div>
                </div>

                <div class="patient-info">
                    <div class="info-item">
                        <span class="info-label">Date de naissance</span>
                        <span class="info-value"><%= patient.getDateNaissance().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Lieu de naissance</span>
                        <span class="info-value"><%= esc(patient.getLieuNaissance()) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Téléphone</span>
                        <span class="info-value"><%= telephone(patient.getNumTel()) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">CIN</span>
                        <span class="info-value"><%= patient.getCIN() %></span>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">Adresse</span>
                        <span class="info-value"><%= esc(patient.getAdresse()) %></span>
                    </div>
                </div>

                <div class="form-actions" style="margin-top: 22px;">
                    <a class="btn btn-secondaire" href="<%= request.getContextPath() %>/Patient/patient?action=L">Retour à la liste</a>
                </div>
            </div>
        </div>
        <div class="panneau" style="margin-top: 20px;">
            <div class="panneau-corps">
                <h2>Consultations</h2>
                <div id="consultation" class="tableau-wrap" style="margin-top: 14px;"></div>
                <div class="form-actions" style="margin-top: 16px;">
                    <button type="button" class="btn btn-secondaire" id="btn-consultations">Voir les consultations</button>
                    <a class="btn" href="<%= request.getContextPath() %>/Consultation/consultation?action=S">Nouvelle consultation</a>
                </div>
            </div>
        </div>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>
<script>
document.getElementById('btn-consultations').addEventListener('click', async function () {
    const zone = document.getElementById('consultation');
    function message(texte) {
        zone.innerHTML = '';
        const div = document.createElement('div');
        div.className = 'vide';
        div.textContent = texte;
        zone.appendChild(div);
    }
    function cellule(ligne, texte, balise) {
        const c = document.createElement(balise || 'td');
        c.textContent = texte;
        ligne.appendChild(c);
    }
    try {
        const reponse = await fetch('<%= request.getContextPath() %>/Patient/patient?action=C&id=<%= patient.getId() %>');
        if (!reponse.ok) {
            const err = await reponse.json();
            throw new Error(err.erreur || ('Erreur ' + reponse.status));
        }
        const liste = await reponse.json();
        if (liste.length === 0) {
            message('Aucune consultation pour ce patient.');
            return;
        }
        const table = document.createElement('table');
        table.className = 'tableau';
        const entete = document.createElement('thead');
        const ligneEntete = document.createElement('tr');
        ['Date', 'Médecin', 'Établissement', 'Diagnostic'].forEach(function (t) { cellule(ligneEntete, t, 'th'); });
        entete.appendChild(ligneEntete);
        table.appendChild(entete);
        const corps = document.createElement('tbody');
        liste.forEach(function (c) {
            const ligne = document.createElement('tr');
            const d = (c.date || '').split('-');
            cellule(ligne, d.length === 3 ? d[2] + '-' + d[1] + '-' + d[0] : (c.date || ''));
            cellule(ligne, c.medecin.nom + ' ' + c.medecin.prenom);
            cellule(ligne, c.etablissement.libelle);
            cellule(ligne, c.diagnostic || '');
            corps.appendChild(ligne);
        });
        table.appendChild(corps);
        zone.innerHTML = '';
        zone.appendChild(table);
    } catch (e) {
        message(e.message);
    }
});
</script>
</body>
</html>
