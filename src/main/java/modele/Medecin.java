package modele;

import util.Utildb;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.List;
import java.util.Vector;

public class Medecin {
    private int id;
    private String nom;
    private String prenom;
    private char genre;
    private LocalDate dateNaissance;
    private String lieuNaissance;
    private int numTel;
    private long CIN;
    private String adresse;
    private List<Specialite> specialites;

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

    public List<Specialite> getSpecialites(){return specialites;}
    public void setSpecialites(List<Specialite> specialites){this.specialites = specialites;}

    public Medecin(){}

    // Constructeur avec validation : utilisé pour la création depuis le formulaire
    public Medecin(String nom, String prenom, char genre, LocalDate dateNaissance, String lieuNaissance, int numTel, long CIN, String adresse, List<Specialite> specialites) {
        if(nom == null || nom.trim().isEmpty()){
            throw new IllegalArgumentException("Le nom du Medecin est obligatoire.");
        }
        if(prenom == null || prenom.trim().isEmpty()){
            throw new IllegalArgumentException("Le prénom du Medecin est obligatoire.");
        }
        if(genre != 'M' && genre != 'F' && genre != 'A'){
            throw new IllegalArgumentException("Le genre du Medecin est obligatoire.");
        }
        if(dateNaissance == null){
            throw new IllegalArgumentException("La date de naissance du Medecin est obligatoire.");
        }
        if(lieuNaissance == null || lieuNaissance.trim().isEmpty()){
            throw new IllegalArgumentException("Le lieu de naissance du Medecin est obligatoire.");
        }
        if(adresse == null || adresse.trim().isEmpty()){
            throw new IllegalArgumentException("L'adresse du Medecin est obligatoire.");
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
        this.specialites = specialites;
    }

    // Constructeur avec id : utilisé par findAll() et findById() (données déjà validées en base)
    public Medecin(int id, String nom, String prenom, char genre, LocalDate dateNaissance, String lieuNaissance, int numTel, long CIN, String adresse, List<Specialite> specialites) {
        this.id = id;
        this.nom = nom;
        this.prenom = prenom;
        this.genre = genre;
        this.dateNaissance = dateNaissance;
        this.lieuNaissance = lieuNaissance;
        this.numTel = numTel;
        this.CIN = CIN;
        this.adresse = adresse;
        this.specialites = specialites;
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
        System.out.println("|Specialites | " + this.specialites.get(0).getLibelle());
        for(int i = 1; i < specialites.size(); i++){
            System.out.println("|            | " + this.specialites.get(i).getLibelle());
        }
        System.out.println("____________________________________");
    }

    public void save() throws Exception{
        Connection connexion = null;
        String sql = "insert into t_medecin (id, nom, prenom, genre, date_naissance, lieu_naissance, num_tel, CIN, adresse) "
                + "values (?, ?, ?, ?, ?, ?, ?, ?, ?)";
      
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement pMax = connexion.prepareStatement("select coalesce(max(id), 0) + 1 from t_medecin");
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
            if(!this.getSpecialites().isEmpty() || this.getSpecialites().size() > 0){
                int lastInsertedId = nouvelId;
                for (Specialite specialite : specialites) {
                    String sqll = "insert into t_medecin_spe (id_medecin, id_specialite) "
                + "values (?, ?)";
                    PreparedStatement p1 = connexion.prepareStatement(sqll);
                    p1.setInt(1, (lastInsertedId));
                    p1.setInt(2, specialite.getId());
                    p1.executeUpdate();
                }
            connexion.commit();
            }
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
        String sqlSpe = "delete from t_medecin_spe where id_medecin = ?";
        String sql = "delete from t_medecin where id = ?";
        String sqll = "update t_medecin set id = id-1 where id > ?";
        String sqlSpeMaj = "update t_medecin_spe set id_medecin = id_medecin-1 where id_medecin > ?";

        try {
            connexion = util.Utildb.connexion();
            // La renumérotation modifie des clés référencées par t_medecin_spe : contrôle suspendu le temps de la transaction
            connexion.createStatement().execute("SET FOREIGN_KEY_CHECKS=0");
            PreparedStatement ps = connexion.prepareStatement(sqlSpe);
            ps.setInt(1, id);
            ps.executeUpdate();
            PreparedStatement p = connexion.prepareStatement(sql);
            p.setInt(1, id);
            p.executeUpdate();
            PreparedStatement p1 = connexion.prepareStatement(sqll);
            p1.setInt(1, id);
            p1.executeUpdate();
            PreparedStatement ps1 = connexion.prepareStatement(sqlSpeMaj);
            ps1.setInt(1, id);
            ps1.executeUpdate();
            connexion.commit();
        } catch (Exception e) {
            if(connexion != null){
                connexion.rollback();
            }
            throw e;
        }finally{
            if(connexion != null){
                try {
                    connexion.createStatement().execute("SET FOREIGN_KEY_CHECKS=1");
                } catch (Exception ignore) {
                    // la connexion est fermée juste après : la valeur ne persiste pas
                }
                connexion.close();
            }
        }
    }

    public static Medecin findById(int id) throws Exception {
        Medecin resultat = null;
        Connection connexion = null;

        String sql = "SELECT * from t_medecin where id = ?";
        String sqll = "SELECT s.id, s.libelle FROM t_specialite s "
                + "JOIN t_medecin_spe ms ON s.id = ms.id_specialite "
                + "WHERE ms.id_medecin = ?";
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement ps1 = connexion.prepareStatement(sqll);
            ps1.setInt(1, id);
            ResultSet rs1 = ps1.executeQuery();
            List<Specialite> specialites = new Vector<Specialite>();
            while (rs1.next()) {
                Specialite specialite = new Specialite(
                    rs1.getInt("id"),
                    rs1.getString("libelle")
                );
                specialites.add(specialite);
            }
            PreparedStatement ps = connexion.prepareStatement(sql);
            ps.setInt(1, id);
            try(ResultSet rs = ps.executeQuery()){
                if (rs.next()) {
                    resultat = new Medecin(
                        rs.getInt("id"),
                        rs.getString("nom"),
                        rs.getString("prenom"),
                        rs.getString("genre").charAt(0),
                        rs.getObject("date_naissance", LocalDate.class),
                        rs.getString("lieu_naissance"),
                        rs.getInt("num_tel"),
                        rs.getLong("CIN"),
                        rs.getString("adresse"),
                        specialites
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

    public static Vector<Medecin> findAll() throws Exception{
        Connection connexion = null;
        String sql = "select * from t_medecin order by id";
        String sqll = "SELECT s.id, s.libelle FROM t_specialite s "
                + "JOIN t_medecin_spe ms ON s.id = ms.id_specialite "
                + "WHERE ms.id_medecin = ?";
        Vector<Medecin> liste = new Vector<Medecin>();
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            ResultSet rs = p.executeQuery();
            while(rs.next()){
                PreparedStatement ps1 = connexion.prepareStatement(sqll);
                ps1.setInt(1, rs.getInt("id"));
                ResultSet rs1 = ps1.executeQuery();
                List<Specialite> specialites = new Vector<>();
                while (rs1.next()) {
                    Specialite specialite = new Specialite(
                        rs1.getInt("id"),
                        rs1.getString("libelle")
                    );
                    specialites.add(specialite);
                }
                Medecin cl = new Medecin(
                    rs.getInt("id"),
                    rs.getString("nom"),
                    rs.getString("prenom"),
                    rs.getString("genre").charAt(0),
                    rs.getObject("date_naissance", LocalDate.class),
                    rs.getString("lieu_naissance"),
                    rs.getInt("num_tel"),
                    rs.getLong("CIN"),
                    rs.getString("adresse"),
                    specialites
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

    public static Vector<Medecin> findByFilter(FiltreMedecin filtre) throws Exception {
        Connection connexion = null;
        boolean avecNom = filtre.getNom() != null && !filtre.getNom().trim().isEmpty();
        boolean avecSpecialites = filtre.getSpecialites() != null && !filtre.getSpecialites().isEmpty();
        String sql = "SELECT m.* FROM t_medecin m "
                + "LEFT JOIN t_medecin_spe ms ON m.id = ms.id_medecin "
                + "LEFT JOIN t_specialite s ON ms.id_specialite = s.id "
                + "WHERE 1 = 1 ";
        if(avecNom) {
            sql += " AND m.nom LIKE ?";
        }
        if (avecSpecialites) {
            sql += " AND s.id IN (";
            for (int i = 0; i < filtre.getSpecialites().size(); i++) {
                sql += "?";
                if (i < filtre.getSpecialites().size() - 1) {
                    sql += ",";
                }
            }
            sql += ")";
        }
        sql += " GROUP BY m.id ORDER BY m.id";
        Vector<Medecin> liste = new Vector<Medecin>();
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            int index = 1;
            if (avecNom) {
                p.setString(index++, "%" + filtre.getNom().trim() + "%");
            }
            if (avecSpecialites) {
                for (int i = 0; i < filtre.getSpecialites().size(); i++) {
                    p.setInt(index++, filtre.getSpecialites().get(i).getId());
                }
            }
            ResultSet rs = p.executeQuery();
            while(rs.next()){
                Medecin cl = findById(rs.getInt("id"));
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
