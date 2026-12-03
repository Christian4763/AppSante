<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modele.Patient" %>
<%
Patient patient = (Patient) request.getAttribute("patient");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails du patient</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container">
        <h1><%= patient.getNom() %> <%= patient.getPrenom() %></h1>

        <div class="patient-info">
            <div class="info-item">
                <span class="info-label">Genre</span>
                <span class="info-value"><%= patient.getGenre() %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Date de naissance</span>
                <span class="info-value">
                    <%= patient.getDateNaissance().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %>
                </span>
            </div>
            <div class="info-item">
                <span class="info-label">Lieu de naissance</span>
                <span class="info-value"><%= patient.getLieuNaissance() %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Téléphone</span>
                <span class="info-value">0<%= patient.getNumTel() %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Adresse</span>
                <span class="info-value"><%= patient.getAdresse() %></span>
            </div>
            <div class="info-item">
                <span class="info-label">CIN</span>
                <span class="info-value"><%= patient.getCIN() %></span>
            </div>
        </div>

        <div class="link">
            <a href="patient?action=L">Retour à la liste</a>
        </div>
    </div>
</body>
</html>