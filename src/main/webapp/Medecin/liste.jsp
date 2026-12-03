<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="java.util.List" %>
<%@ page import="modele.*" %>
<%
if(request.getAttribute("medecins") == null) {
    response.sendRedirect("medecin?action=L");
    return;
}
Vector<Medecin> medecins = (Vector<Medecin>) request.getAttribute("medecins");
pageContext.setAttribute("titrePage", "Médecins");
pageContext.setAttribute("navActif", "medecin");
pageContext.setAttribute("compte", String.valueOf(medecins.size()));
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

        <% if (medecins.isEmpty()) { %>
            <div class="panneau">
                <div class="vide">
                    <strong>Aucun médecin pour le moment</strong>
                    Ajoutez votre premier médecin pour commencer.
                    <p><a class="btn" href="<%= ctx %>/Medecin/medecin?action=S">Nouveau médecin</a></p>
                </div>
            </div>
        <% } else { %>
            <div class="outils">
                <div class="recherche-champ">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
                    <input type="text" id="filtre" placeholder="Rechercher un médecin ou une spécialité" aria-label="Rechercher un médecin ou une spécialité">
                </div>
                <a class="btn" href="<%= ctx %>/Medecin/medecin?action=S">Nouveau médecin</a>
            </div>

            <div class="panneau">
                <div class="tableau-wrap">
                    <table class="tableau tableau-medecins">
                        <colgroup>
                            <col style="width: 28%">
                            <col style="width: 12%">
                            <col style="width: 40%">
                            <col style="width: 20%">
                        </colgroup>
                        <thead>
                            <tr><th>Nom</th><th>Genre</th><th>Spécialités</th><th>Téléphone</th></tr>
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
                                        <strong><%= esc(medecin.getNom()) %> <%= esc(medecin.getPrenom()) %></strong>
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
