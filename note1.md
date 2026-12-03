# SUJET(SANTé)
## Formulaire(inserer)
    - Patient
## Affichage Patient rehetra

### Table
- t_patient
  - id (auto increment)
  - nom
  - prenom
  - genre
  - Date de naissance(type date)
  - lieu de naissance
  - tel(number)
  - CIN(number)
  - adresse
### Gardena Script Creation table 
- Creation patient.java(get & set)
 - save 
 - findAll(return list patient)
   - catch(throw daholo)  

## Contenu Web(web/patient/)
   - form.jsp
    - liste.jsp
  

## Servlet(associena am URL patient) anaty package servlet
- doGet(liste patient)
  - miantso findall class patient
  - dispatcher -> patient/list.jsp
  
- doPost(avy am le form)
  - Patient p = new Patient
  - getParameter all
  - p.save
  - d av eo redirection /patient
  - reponse.sendRedirect(/patient)