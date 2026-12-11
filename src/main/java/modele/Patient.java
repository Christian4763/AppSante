package modele;

import util.Utildb;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.Vector;

public class Patient {
    private int id;
    private String nom;
    private String prenom;
    private char genre;
    private LocalDate dateNaissance;
    private String lieuNaissance;
    private int numTel;
    private long CIN;
    private String adresse;

    public int getId(){return id;}
    public void setId(int id){this.id = id;}

    public String getNom(){return nom;}
    public void setNom(String nom){this.nom = nom;}

    public String getPrenom(){return prenom;}
    public void setPrenom(String prenom){this.prenom = prenom;}

    public char getGenre(){return genre;}
    public void setGenre(char genre){this.genre = genre;}

    public LocalDate getDateNaissance(){return dateNaissance;}
    public void setDateNaissance(LocalDate dateNaissance){this.dateNaissance = dateNaissance;}

    public String getLieuNaissance(){return lieuNaissance;}
    public void setLieuNaissance(String lieuNaissance){this.lieuNaissance = lieuNaissance;}

    public int getNumTel(){return numTel;}
    public void setNumTel(int numTel){this.numTel = numTel;}

    public long getCIN(){return CIN;}
    public void setCIN(long CIN){this.CIN = CIN;}

    public String getAdresse(){return adresse;}
    public void setAdresse(String adresse){this.adresse = adresse;}

    public Patient(){}

    // Constructeur avec validation : utilisé pour la création depuis le formulaire
    public Patient(String nom, String prenom, char genre, LocalDate dateNaissance, String lieuNaissance, int numTel, long CIN, String adresse) {
        if(nom == null || nom.trim().isEmpty()){
            throw new IllegalArgumentException("Le nom du patient est obligatoire.");
        }
        if(prenom == null || prenom.trim().isEmpty()){
            throw new IllegalArgumentException("Le prénom du patient est obligatoire.");
        }
        if(genre != 'M' && genre != 'F' && genre != 'A'){
            throw new IllegalArgumentException("Le genre du patient est obligatoire.");
        }
        if(dateNaissance == null){
            throw new IllegalArgumentException("La date de naissance du patient est obligatoire.");
        }
        if(lieuNaissance == null || lieuNaissance.trim().isEmpty()){
            throw new IllegalArgumentException("Le lieu de naissance du patient est obligatoire.");
        }
        if(adresse == null || adresse.trim().isEmpty()){
            throw new IllegalArgumentException("L'adresse du patient est obligatoire.");
        }
        this.nom = nom;
        this.prenom = prenom;
        this.genre = genre;
        if(dateNaissance.isAfter(LocalDate.now())){
            throw new IllegalArgumentException("La date de naissance ne peut pas être dans le futur.");
        }
        else if(dateNaissance.isBefore(LocalDate.now().minusYears(120))){
            throw new IllegalArgumentException("La date de naissance ne peut pas être dans le passé.");
        }
        this.dateNaissance = dateNaissance;
        this.lieuNaissance = lieuNaissance;
        this.numTel = numTel;
        if(LocalDate.now().getYear() - dateNaissance.getYear() < 18){
            this.CIN = 0;
        }
        else{
            this.CIN = CIN;
        }
        this.adresse = adresse;
    }

    // Constructeur avec id : utilisé par findAll() et findById() (données déjà validées en base)
    public Patient(int id, String nom, String prenom, char genre, LocalDate dateNaissance, String lieuNaissance, int numTel, long CIN, String adresse) {
        this.id = id;
        this.nom = nom;
        this.prenom = prenom;
        this.genre = genre;
        this.dateNaissance = dateNaissance;
        this.lieuNaissance = lieuNaissance;
        this.numTel = numTel;
        this.CIN = CIN;
        this.adresse = adresse;
    }

    public void afficher(){ 
        System.out.println("____________________________________");
        System.out.println("|Id      | " + this.getId()    );
        System.out.println("|Nom     | " + this.getNom()   );
        System.out.println("|Prenom  | " + this.getPrenom());
        System.out.println("|Genre   | " + this.getGenre()  );
        System.out.println("|Date de naissance | " + this.getDateNaissance());
        System.out.println("|Lieu de naissance | " + this.getLieuNaissance());
        System.out.println("|Numéro de téléphone | " + this.getNumTel());
        System.out.println("|CIN     | " + this.getCIN()   );
        System.out.println("|Adresse | " + this.getAdresse());
        System.out.println("____________________________________");
    }

    public void save() throws Exception{
        Connection connexion = null;
        String sql = "insert into t_patient (id, nom, prenom, genre, date_naissance, lieu_naissance, num_tel, CIN, adresse) "
                + "values (?, ?, ?, ?, ?, ?, ?, ?, ?)";
      
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement pMax = connexion.prepareStatement("select coalesce(max(id), 0) + 1 from t_patient");
            ResultSet rsMax = pMax.executeQuery();
            rsMax.next();
            int nouvelId = rsMax.getInt(1);
            PreparedStatement p = connexion.prepareStatement(sql);
            p.setInt(1, nouvelId);
            p.setString(2, this.getNom());
            p.setString(3, this.getPrenom());
            p.setString(4, String.valueOf(this.getGenre()));
            p.setDate(5, java.sql.Date.valueOf(this.getDateNaissance()));
            p.setString(6, this.getLieuNaissance());
            p.setInt(7, this.getNumTel());
            p.setLong(8, this.getCIN());
            p.setString(9, this.getAdresse());
            p.executeUpdate();
            connexion.commit();
        } catch (Exception e) {
            if(connexion != null){
                connexion.rollback();
            }
            throw e;
        }finally{
            if(connexion != null){
                connexion.close();
            }
        }
    }

    public static void update(String colonne, Object change, int id) throws Exception{
        Connection connexion = null;
        String sql = "update t_patient set "+colonne+" = ? where id = ?";
      
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            p.setObject(1, change);
            p.setInt(2, id);
            p.executeUpdate();
            connexion.commit();
        } catch (Exception e) {
            if(connexion != null){
                connexion.rollback();
            }
            throw e;
        }finally{
            if(connexion != null){
                connexion.close();
            }
        }
    }

        public static void delete(int id) throws Exception{
        Connection connexion = null;
        // Archivage : la ligne reste en base (les consultations gardent leur lien)
        String sql = "update t_patient set is_archived = true where id = ?";

        try {
            connexion = Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            p.setInt(1, id);
            p.executeUpdate();
            connexion.commit();
        } catch (Exception e) {
            if(connexion != null){
                connexion.rollback();
            }
            throw e;
        }finally{
            if(connexion != null){
                connexion.close();
            }
        }
    }

    public static Patient findById(int id) throws Exception {
        Patient resultat = null;
        Connection connexion = null;

        String sql = "SELECT * from t_patient where id = ? and is_archived = false";
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement ps = connexion.prepareStatement(sql);
            ps.setInt(1, id);
            try(ResultSet rs = ps.executeQuery()){
                if (rs.next()) {
                    resultat = new Patient(
                        rs.getInt("id"),
                        rs.getString("nom"),
                        rs.getString("prenom"),
                        rs.getString("genre").charAt(0),
                        rs.getObject("date_naissance", LocalDate.class),
                        rs.getString("lieu_naissance"),
                        rs.getInt("num_tel"),
                        rs.getLong("CIN"),
                        rs.getString("adresse")
                    );
                }
            }
        }catch(Exception e){
            throw e;
        }finally{
            if(connexion != null){
                connexion.close();
            }
        }
        return resultat;
    }

    public static Vector<Patient> findAll() throws Exception{
        Connection connexion = null;
        String sql = "select * from t_patient where is_archived = false order by id";
        Vector<Patient> liste = new Vector<Patient>();
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            ResultSet rs = p.executeQuery();
            while(rs.next()){
                Patient cl = new Patient(
                    rs.getInt("id"),
                    rs.getString("nom"),
                    rs.getString("prenom"),
                    rs.getString("genre").charAt(0),
                    rs.getObject("date_naissance", LocalDate.class),
                    rs.getString("lieu_naissance"),
                    rs.getInt("num_tel"),
                    rs.getLong("CIN"),
                    rs.getString("adresse")
                );
                liste.add(cl);
            }
            return liste;
        } catch (Exception e) {
            throw e;
        }finally{
            if(connexion != null){
                connexion.close();
            }
        }
    }   
}