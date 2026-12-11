<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Set" %>
<%@ page import="java.util.HashSet" %>
<%@ page import="modele.*" %>
<%
if(request.getAttribute("medecins") == null) {
    response.sendRedirect(request.getContextPath() + "/Medecin/medecin?action=L");
    return;
}
Vector<Medecin> medecins = (Vector<Medecin>) request.getAttribute("medecins");
pageContext.setAttribute("titrePage", "Médecins");
pageContext.setAttribute("navActif", "medecin");
pageContext.setAttribute("compte", String.valueOf(medecins.size()));

// État du filtre (valeurs renvoyées par le formulaire, pour les réafficher)
String nomFiltre = request.getParameter("nom");
nomFiltre = (nomFiltre == null) ? "" : nomFiltre.trim();
String[] cochees = request.getParameterValues("specialites");
Set<String> idsCoches = new HashSet<String>();
if (cochees != null) {
    for (String c : cochees) { if (c != null && c.matches("\\d+")) { idsCoches.add(c); } }
}
int nbFiltres = (nomFiltre.isEmpty() ? 0 : 1) + idsCoches.size();
boolean filtreActif = nbFiltres > 0;
List<Specialite> dispo = (List<Specialite>) request.getAttribute("specialites_disponibles");
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

        <% if (medecins.isEmpty() && !filtreActif) { %>
            <div class="panneau">
                <div class="vide">
                    <strong>Aucun médecin pour le moment</strong>
                    Ajoutez votre premier médecin pour commencer.
                    <p><a class="btn" href="<%= request.getContextPath() %>/Medecin/medecin?action=S">Nouveau médecin</a></p>
                </div>
            </div>
        <% } else { %>
            <div class="outils">
                <div class="recherche-champ">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
                    <input type="text" id="filtre" placeholder="Rechercher un médecin ou une spécialité" aria-label="Rechercher un médecin ou une spécialité">
                </div>
                <button type="button" class="btn btn-secondaire btn-filtres" id="btn-filtres" aria-expanded="<%= filtreActif %>" aria-controls="panneau-filtres">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 5h18l-7 8v6l-4 2v-8z"/></svg>
                    Filtres<% if (filtreActif) { %> <span class="compteur"><%= nbFiltres %></span><% } %>
                </button>
                <a class="btn" href="<%= request.getContextPath() %>/Medecin/medecin?action=S">Nouveau médecin</a>
            </div>

            <form class="panneau panneau-filtres" id="panneau-filtres" action="<%= request.getContextPath() %>/Medecin/medecin" method="get" <%= filtreActif ? "" : "hidden" %>>
                <div class="panneau-corps">
                    <input type="hidden" name="action" value="F">
                    <div class="form-group">
                        <label for="filtre-nom">Nom du médecin</label>
                        <input type="text" id="filtre-nom" name="nom" value="<%= esc(nomFiltre) %>" placeholder="Ex. Rakoto">
                    </div>
                    <div class="form-group">
                        <label>Spécialités</label>
                        <div class="specialites-box">
                        <% if (dispo != null) { for (Specialite sp : dispo) { %>
                            <label class="specialite-item">
                                <input type="checkbox" name="specialites" value="<%= sp.getId() %>" <%= idsCoches.contains(String.valueOf(sp.getId())) ? "checked" : "" %>>
                                <span><%= esc(sp.getLibelle()) %></span>
                            </label>
                        <% } } %>
                        </div>
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="btn">Filtrer</button>
                        <a class="btn btn-secondaire" href="<%= request.getContextPath() %>/Medecin/medecin?action=L">Réinitialiser</a>
                    </div>
                </div>
            </form>

            <% if (medecins.isEmpty()) { %>
            <div class="panneau">
                <div class="vide">
                    <strong>Aucun médecin ne correspond à ces filtres</strong>
                    Modifiez vos critères ou réinitialisez les filtres.
                </div>
            </div>
            <% } else { %>
            <div class="panneau">
                <div class="tableau-wrap">
                    <table class="tableau tableau-medecins">
                        <colgroup>
                            <col style="width: 26%">
                            <col style="width: 10%">
                            <col style="width: 36%">
                            <col style="width: 18%">
                            <col style="width: 10%">
                        </colgroup>
                        <thead>
                            <tr><th>Nom</th><th>Genre</th><th>Spécialités</th><th>Téléphone</th><th class="col-actions"></th></tr>
                        </thead>
                        <tbody>
                        <%
                        for (Medecin medecin : medecins) {
                            List<Specialite> specs = medecin.getSpecialites();
                            StringBuilder recherche = new StringBuilder(medecin.getNom() + " " + medecin.getPrenom() + " " + telephone(medecin.getNumTel()));
                            if (specs != null) {
                                for (Specialite s : specs) { recherche.append(" ").append(s.getLibelle()); }
                            }
                        %>
                            <tr class="ligne" data-recherche="<%= esc(recherche.toString().toLowerCase()) %>">
                                <td>
                                    <div class="identite">
                                        <span class="avatar av-<%= medecin.getId() % 4 %>"><%= initiales(medecin.getNom(), medecin.getPrenom()) %></span>
                                        <a href="<%= request.getContextPath() %>/Medecin/medecin?action=D&id=<%= medecin.getId() %>"><%= esc(medecin.getNom()) %> <%= esc(medecin.getPrenom()) %></a>
                                    </div>
                                </td>
                                <td><span class="badge g-<%= medecin.getGenre() %>"><%= genreLibelle(medecin.getGenre()) %></span></td>
                                <td>
                                    <% if (specs == null || specs.isEmpty()) { %>
                                        <span class="discret">—</span>
                                    <% } else {
                                        int rang = 0;
                                        int visibles = 2;
                                    %>
                                        <div class="specs">
                                        <% for (Specialite s : specs) { %>
                                            <span class="puce<%= rang >= visibles ? " puce-cachee" : "" %>"><%= esc(s.getLibelle()) %></span>
                                        <% rang++; } %>
                                        <% if (specs.size() > visibles) { %>
                                            <button type="button" class="puce puce-bouton" aria-expanded="false" data-plus="+<%= specs.size() - visibles %>">+<%= specs.size() - visibles %></button>
                                        <% } %>
                                        </div>
                                    <% } %>
                                </td>
                                <td class="discret"><%= telephone(medecin.getNumTel()) %></td>
                                <td class="col-actions">
                                    <a class="btn-icone" href="<%= request.getContextPath() %>/Medecin/medecin?action=D&id=<%= medecin.getId() %>" aria-label="Voir la fiche" title="Voir la fiche">
                                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12z"/><circle cx="12" cy="12" r="3"/></svg>
                                    </a>
                                    <button type="button" class="btn-icone supprimer btn-supprimer" data-id="<%= medecin.getId() %>" aria-label="Supprimer" title="Supprimer">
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
                    Essayez un autre nom ou une autre spécialité.
                </div>
            </div>
            <% } %>
        <% } %>
<%@ include file="/WEB-INF/jspf/footer.jspf" %>

    <script>
    // Déplier / replier les spécialités d'un médecin
    document.addEventListener('click', function (e) {
        var bouton = e.target.closest('.puce-bouton');
        if (!bouton) return;
        var ouvert = bouton.closest('.specs').classList.toggle('ouvert');
        bouton.setAttribute('aria-expanded', ouvert);
        bouton.textContent = ouvert ? 'Réduire' : bouton.dataset.plus;
    });

    // Suppression d'un médecin (on recharge la liste)
    document.querySelectorAll('.btn-supprimer').forEach(function (btn) {
        btn.addEventListener('click', function () {
            if (!confirm('Supprimer ce médecin ?')) return;

            fetch('<%= request.getContextPath() %>/Medecin/medecin', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'action=S&id=' + encodeURIComponent(btn.dataset.id)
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
    });

    // Afficher / masquer le panneau de filtres
    var btnFiltres = document.getElementById('btn-filtres');
    if (btnFiltres) {
        btnFiltres.addEventListener('click', function () {
            var panneau = document.getElementById('panneau-filtres');
            panneau.hidden = !panneau.hidden;
            btnFiltres.setAttribute('aria-expanded', !panneau.hidden);
        });
    }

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
    </script>
</body>
</html>
