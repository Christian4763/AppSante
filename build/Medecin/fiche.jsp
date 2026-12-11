<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="modele.Medecin" %>
<%@ page import="modele.Specialite" %>
<%
Medecin medecin = (Medecin) request.getAttribute("medecin");
if (medecin == null) {
    response.sendRedirect(request.getContextPath() + "/Medecin/medecin?action=L");
    return;
}
List<Specialite> specs = medecin.getSpecialites();
pageContext.setAttribute("titrePage", "Fiche médecin");
pageContext.setAttribute("navActif", "medecin");
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

        <div class="panneau">
            <div class="panneau-corps">
                <div class="fiche-entete">
                    <span class="avatar av-<%= medecin.getId() % 4 %>"><%= initiales(medecin.getNom(), medecin.getPrenom()) %></span>
                    <div>
                        <h2><%= esc(medecin.getNom()) %> <%= esc(medecin.getPrenom()) %></h2>
                        <span class="badge g-<%= medecin.getGenre() %>"><%= genreLibelle(medecin.getGenre()) %></span>
                    </div>
                </div>

                <div class="patient-info">
                    <div class="info-item">
                        <span class="info-label">Date de naissance</span>
                        <span class="info-value"><%= medecin.getDateNaissance().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Lieu de naissance</span>
                        <span class="info-value"><%= esc(medecin.getLieuNaissance()) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Téléphone</span>
                        <span class="info-value"><%= telephone(medecin.getNumTel()) %></span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">CIN</span>
                        <span class="info-value"><%= medecin.getCIN() %></span>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">Adresse</span>
                        <span class="info-value"><%= esc(medecin.getAdresse()) %></span>
                    </div>
                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">Spécialités</span>
                        <span class="info-value">
                            <% if (specs == null || specs.isEmpty()) { %>
                                <span class="discret">Aucune spécialité</span>
                            <% } else { for (Specialite s : specs) { %>
                                <span class="puce"><%= esc(s.getLibelle()) %></span>
                            <% } } %>
                        </span>
                    </div>
                </div>

                <div class="form-actions" style="margin-top: 22px;">
                    <a class="btn btn-secondaire" href="<%= request.getContextPath() %>/Medecin/medecin?action=L">Retour à la liste</a>
                    <button type="button" class="btn btn-danger" id="btn-supprimer" data-id="<%= medecin.getId() %>">Supprimer</button>
                </div>
            </div>
        </div>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>

    <script>
    document.getElementById('btn-supprimer').addEventListener('click', function () {
        if (!confirm('Supprimer ce médecin ?')) return;

        fetch('<%= request.getContextPath() %>/Medecin/medecin', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'action=S&id=' + encodeURIComponent(this.dataset.id)
        })
        .then(function (response) {
            return response.json().then(function (data) {
                if (!response.ok || !data.success) {
                    throw new Error(data.message || 'Erreur serveur');
                }
            });
        })
        .then(function () {
            window.location.href = '<%= request.getContextPath() %>/Medecin/medecin?action=L';
        })
        .catch(function (err) {
            alert('Suppression impossible : ' + err.message);
        });
    });
    </script>
</body>
</html>
