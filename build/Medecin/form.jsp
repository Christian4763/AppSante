<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="modele.Specialite" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulaire de médecin</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container">
        <h1>ETU004763</h1>
        <h1>Formulaire de médecin</h1>

        <form action="medecin" method="post" onsubmit="return verifier()">

            <div class="form-row">
                <div class="form-group">
                    <label for="nom">Nom</label>
                    <input type="text" id="nom" name="nom" required>
                </div>
                <div class="form-group">
                    <label for="prenom">Prénom</label>
                    <input type="text" id="prenom" name="prenom" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="dateNaissance">Date de naissance</label>
                    <input type="date" id="dateNaissance" name="dateNaissance" required>
                </div>
                <div class="form-group">
                    <label for="lieuNaissance">Lieu de naissance</label>
                    <input type="text" id="lieuNaissance" name="lieuNaissance" required>
                </div>
            </div>

            <div class="form-group">
                <label for="sexe">Sexe</label>
                <select id="sexe" name="sexe" required>
                    <option value="">Sélectionnez</option>
                    <option value="M">Homme</option>
                    <option value="F">Femme</option>
                    <option value="A">Autre</option>
                </select>
            </div>

            <div class="form-group">
                <label for="adresse">Adresse</label>
                <input type="text" id="adresse" name="adresse" required>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="telephone">Téléphone</label>
                    <input type="text" id="telephone" name="telephone">
                </div>
                <div class="form-group">
                    <label for="cin">CIN</label>
                    <input type="text" id="cin" name="cin">
                </div>
            </div>
            <div class="form-group">
                <label>Spécialités <span class="compteur" id="compteur">(0 sélectionnée)</span></label>
                <input type="text" id="recherche" class="recherche" placeholder="Rechercher une spécialité...">

                <div class="specialites-box" id="specialites-box">
                <%
                List<Specialite> specialites = (List<Specialite>) request.getAttribute("specialites");
                if (specialites != null) {
                    for (Specialite s : specialites) {
                %>
                    <label class="specialite-item">
                        <input type="checkbox" name="specialites" value="<%= s.getId() %>">
                        <span><%= s.getLibelle() %></span>
                    </label>
                <%
                    }
                }
                else{
                    response.sendRedirect("medecin?action=S");
                }
                %>
                </div>
            </div>
            <div class="form-actions">
                <input type="submit" value="Soumettre">
            </div>
            <div class="link">
                <a href="medecin?action=L">La liste des médecins</a>
            </div>
        </form>
    </div>
</body>
<script>
const recherche = document.getElementById('recherche');
const box = document.getElementById('specialites-box');
const compteur = document.getElementById('compteur');
const items = document.querySelectorAll('.specialite-item');

// Filtrer la liste pendant la saisie
recherche.addEventListener('input', function () {
    const q = recherche.value.toLowerCase();
    items.forEach(function (item) {
        item.style.display = item.textContent.toLowerCase().includes(q) ? '' : 'none';
    });
});

// Entrée dans la recherche ne doit pas envoyer le formulaire
recherche.addEventListener('keydown', function (e) {
    if (e.key === 'Enter') e.preventDefault();
});

// Compteur de cases cochées
box.addEventListener('change', function () {
    const n = box.querySelectorAll('input:checked').length;
    compteur.textContent = '(' + n + ' sélectionnée' + (n > 1 ? 's' : '') + ')';
});

function verifier(){
    let tel = 0;
    let cin = 0;
    tel = document.getElementById("telephone").value;
    cin = document.getElementById("cin").value;
    if(tel.trim() === "" || isNaN(tel) || cin.trim() === "" || isNaN(cin)){
        alert("Saisissez un nombre valide");
        return false;
    }
    return true;
}
</script>
</html>