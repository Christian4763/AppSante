<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="modele.*" %>
<%
if(request.getAttribute("patients") == null) {
    response.sendRedirect(request.getContextPath() + "/Patient/patient?action=L");
    return;
}
Vector<Patient> patients = (Vector<Patient>) request.getAttribute("patients");
pageContext.setAttribute("titrePage", "Patients");
pageContext.setAttribute("navActif", "patient");
pageContext.setAttribute("compte", String.valueOf(patients.size()));
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

        <% if (patients.isEmpty()) { %>
            <div class="panneau">
                <div class="vide">
                    <strong>Aucun patient pour le moment</strong>
                    Ajoutez votre premier patient pour commencer.
                    <p><a class="btn" href="<%= request.getContextPath() %>/Patient/form.jsp">Nouveau patient</a></p>
                </div>
            </div>
        <% } else { %>
            <div class="outils">
                <div class="recherche-champ">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
                    <input type="text" id="filtre" placeholder="Rechercher un patient" aria-label="Rechercher un patient">
                </div>
                <a class="btn" href="<%= request.getContextPath() %>/Patient/form.jsp">Nouveau patient</a>
            </div>

            <div class="panneau" id="panneau-liste">
                <div class="tableau-wrap">
                    <table class="tableau">
                        <thead>
                            <tr><th>Nom</th><th>Genre</th><th>Téléphone</th><th class="col-actions"></th></tr>
                        </thead>
                        <tbody>
                        <% for (Patient patient : patients) { %>
                            <tr class="ligne" id="patient-<%= patient.getId() %>" data-recherche="<%= esc((patient.getNom() + " " + patient.getPrenom() + " " + telephone(patient.getNumTel())).toLowerCase()) %>">
                                <td>
                                    <div class="identite">
                                        <span class="avatar av-<%= patient.getId() % 4 %>"><%= initiales(patient.getNom(), patient.getPrenom()) %></span>
                                        <a href="<%= request.getContextPath() %>/Patient/patient?action=F&id=<%= patient.getId() %>"><%= esc(patient.getNom()) %> <%= esc(patient.getPrenom()) %></a>
                                    </div>
                                </td>
                                <td><span class="badge g-<%= patient.getGenre() %>"><%= genreLibelle(patient.getGenre()) %></span></td>
                                <td class="discret"><%= telephone(patient.getNumTel()) %></td>
                                <td class="col-actions">
                                    <a class="btn-icone" href="<%= request.getContextPath() %>/Patient/patient?action=F&id=<%= patient.getId() %>" aria-label="Voir la fiche" title="Voir la fiche">
                                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12z"/><circle cx="12" cy="12" r="3"/></svg>
                                    </a>
                                    <button type="button" class="btn-icone supprimer btn-supprimer" data-id="<%= patient.getId() %>" aria-label="Supprimer" title="Supprimer">
                                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3"/></svg>
                                    </button>
                                </td>
                            </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
                <div class="vide" id="aucun-resultat" hidden>
                    <strong>Aucun résultat</strong>
                    Essayez un autre nom ou un autre numéro.
                </div>
            </div>
        <% } %>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>

    <script>
    var filtre = document.getElementById('filtre');
    if (filtre) {
        filtre.addEventListener('input', function () {
            var q = filtre.value.trim().toLowerCase();
            var visibles = 0;
            document.querySelectorAll('.ligne').forEach(function (ligne) {
                var ok = ligne.dataset.recherche.indexOf(q) !== -1;
                ligne.hidden = !ok;
                if (ok) visibles++;
            });
            document.getElementById('aucun-resultat').hidden = visibles !== 0;
        });
    }

    document.querySelectorAll('.btn-supprimer').forEach(function (btn) {
        btn.addEventListener('click', function () {
            if (!confirm('Supprimer ce patient ?')) return;

            const id = btn.dataset.id;
            fetch('<%= request.getContextPath() %>/Patient/patient', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'action=S&id=' + encodeURIComponent(id)
            })
            .then(function (response) {
                return response.json().then(function (data) {
                    if (!response.ok || !data.success) {
                        throw new Error(data.message || 'Erreur serveur');
                    }
                });
            })
            .then(function () {
                document.getElementById('patient-' + id).remove();

                const restants = document.querySelectorAll('.ligne').length;
                document.getElementById('compte').textContent = restants;

                if (restants === 0) {
                    document.getElementById('panneau-liste').innerHTML =
                        '<div class="vide"><strong>Aucun patient pour le moment</strong>Ajoutez votre premier patient pour commencer.</div>';
                }
            })
            .catch(function (err) {
                alert('Suppression impossible : ' + err.message);
            });
        });
    });
    </script>
</body>
</html>
