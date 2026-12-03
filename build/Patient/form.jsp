<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulaire de patient</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container">
        <h1>ETU004763</h1>
        <h1>Formulaire de patient</h1>

        <form action="patient" method="post" onsubmit="return verifier()">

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
            <div class="form-actions">
                <input type="submit" value="Soumettre">
            </div>
            <div class="link">
                <a href="patient?action=L">La liste des patients</a>
            </div>
        </form>
    </div>
    <script>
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
</body>
</html>