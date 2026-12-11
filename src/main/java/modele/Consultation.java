package modele;

import util.Utildb;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Date;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.Vector;

public class Consultation {
    private int id;
    private Medecin medecin;
    private Patient patient;
    private Etablissement etablissement;
    private LocalDate date;
    private float poids;
    private float temperature;
    private int BPM;
    private int tensionSystolique;
    private int tensionDiastolique;
    private String symptomes;
    private String diagnostic;

    //setters and getters

    public int getId() {return id;}
    public void setId(int id) {this.id = id;}
    
    public Patient getPatient() {return patient;}
    public void setPatient(Patient patient) {this.patient = patient;}

    public Medecin getMedecin() {return medecin;}
    public void setMedecin(Medecin medecin) {this.medecin = medecin;}

    public Etablissement getEtablissement() {return etablissement;}
    public void setEtablissement(Etablissement etablissement) {this.etablissement = etablissement;}

    public LocalDate getDate() {return date;}
    public void setDate(LocalDate date) {this.date = date;}

    public float getPoids() {return poids;}
    public void setPoids(float poids) {this.poids = poids;}

    public float getTemperature() {return temperature;}
    public void setTemperature(float temperature) {this.temperature = temperature;}

    public int getBPM() {return BPM;}
    public void setBPM(int BPM) {this.BPM = BPM;}

    public int getTensionSystolique() {return tensionSystolique;}
    public void setTensionSystolique(int tensionSystolique) {this.tensionSystolique = tensionSystolique;}

    public int getTensionDiastolique() {return tensionDiastolique;}
    public void setTensionDiastolique(int tensionDiastolique) {this.tensionDiastolique = tensionDiastolique;}

    public String getSymptomes() {return symptomes;}
    public void setSymptomes(String symptomes) {this.symptomes = symptomes;}

    public String getDiagnostic() {return diagnostic;}
    public void setDiagnostic(String diagnostic) {this.diagnostic = diagnostic;}

    // Constructeur avec validation : utilisé pour la création depuis le formulaire
    public Consultation(Medecin medecin, Patient patient, Etablissement etablissement, LocalDate date, float poids, float temperature, int BPM, int tensionSystolique, int tensionDiastolique, String symptomes, String diagnostic) {
        if(patient == null){
            throw new IllegalArgumentException("Le patient est obligatoire.");
        }
        if(medecin == null){
            throw new IllegalArgumentException("Le medecin est obligatoire.");
        }
        if(etablissement == null){
            throw new IllegalArgumentException("L'etablissement est obligatoire.");
        }
        if(date == null){
            throw new IllegalArgumentException("La date est obligatoire.");
        }
        this.medecin = medecin;
        this.patient = patient;
        this.etablissement = etablissement;
        this.date = date;
        if(poids < 0){
            throw new IllegalArgumentException("Le poids ne peut pas être négatif.");
        }
        if(temperature < 0){
            throw new IllegalArgumentException("La température ne peut pas être négative.");
        }
        if(BPM < 0){
            throw new IllegalArgumentException("Le BPM ne peut pas être négatif.");
        }
        if(tensionSystolique < 0){
            throw new IllegalArgumentException("La tension systolique ne peut pas être négative.");
        }
        if(tensionDiastolique < 0){
            throw new IllegalArgumentException("La tension diastolique ne peut pas être négative.");
        }
        this.poids = poids;
        this.temperature = temperature;
        this.BPM = BPM;
        this.tensionSystolique = tensionSystolique;
        this.tensionDiastolique = tensionDiastolique;
        this.symptomes = symptomes;
        this.diagnostic = diagnostic;
    }

    // Constructeur avec id : utilisé par findAll() et findById() (données déjà validées en base)
    public Consultation(int id, Medecin medecin, Patient patient, Etablissement etablissement, LocalDate date, float poids, float temperature, int BPM, int tensionSystolique, int tensionDiastolique, String symptomes, String diagnostic) {
        this.id = id;
        this.medecin = medecin;
        this.patient = patient;
        this.etablissement = etablissement;
        this.date = date;
        this.poids = poids;
        this.temperature = temperature;
        this.BPM = BPM;
        this.tensionSystolique = tensionSystolique;
        this.tensionDiastolique = tensionDiastolique;
        this.symptomes = symptomes;
        this.diagnostic = diagnostic;
    }

    public void afficher(){
        System.out.println("____________________________________");
        System.out.println("|Id                  | " + this.getId()    );
        System.out.println("|Patient             | " + this.getPatient().getNom() + " " + this.getPatient().getPrenom());
        System.out.println("|Médecin             | " + this.getMedecin().getNom() + " " + this.getMedecin().getPrenom());
        System.out.println("|Établissement       | " + this.getEtablissement().getLibelle());
        System.out.println("|Date                | " + this.getDate());
        System.out.println("|Poids               | " + this.getPoids());
        System.out.println("|Température         | " + this.getTemperature());
        System.out.println("|BPM                 | " + this.getBPM());
        System.out.println("|Tension systolique  | " + this.getTensionSystolique());
        System.out.println("|Tension diastolique | " + this.getTensionDiastolique());
        System.out.println("|Symptômes           | " + this.getSymptomes());
        System.out.println("|Diagnostic          | " + this.getDiagnostic());
        System.out.println("____________________________________");
    }

    public void save() throws Exception {
        Connection connexion = null;
        String sql = "INSERT INTO t_consultation (id_medecin, id_patient, id_etablissement, date_consultation, poids, temperature, BPM, tension_systolique, tension_diastolique, symptome, diagnostic) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try{
            connexion = Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            p.setInt(1, this.getMedecin().getId());
            p.setInt(2, this.getPatient().getId());
            p.setInt(3, this.getEtablissement().getId());
            p.setDate(4, Date.valueOf(this.getDate()));
            p.setFloat(5, this.getPoids());
            p.setFloat(6, this.getTemperature());
            p.setInt(7, this.getBPM());
            p.setInt(8, this.getTensionSystolique());
            p.setInt(9, this.getTensionDiastolique());
            p.setString(10, this.getSymptomes());
            p.setString(11, this.getDiagnostic());
            p.executeUpdate();
            connexion.commit();
        }catch(Exception e){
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

    public static Vector<Consultation> findAll() throws Exception {
        Vector<Consultation> liste = new Vector<Consultation>();
        Connection connexion = null;
        String sql = "SELECT * FROM t_consultation c "
                        + "JOIN t_medecin m ON c.id_medecin = m.id "
                        + "JOIN t_patient p ON c.id_patient = p.id "
                        + "JOIN t_etablissement e ON c.id_etablissement = e.id "
                        + "WHERE p.is_archived = false ORDER BY c.id";
        try{
            connexion = Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            ResultSet rs = p.executeQuery();
            while(rs.next()){
                Medecin medecin = Medecin.findByIdAvecArchives(rs.getInt("id_medecin"));
                Patient patient = Patient.findById(rs.getInt("id_patient"));
                Etablissement etablissement = Etablissement.findById(rs.getInt("id_etablissement"));
                LocalDate date = rs.getDate("date_consultation").toLocalDate();
                float poids = rs.getFloat("poids");
                float temperature = rs.getFloat("temperature");
                int BPM = rs.getInt("BPM");
                int tension_systolique = rs.getInt("tension_systolique");
                int tension_diastolique = rs.getInt("tension_diastolique");
                String symptomes = rs.getString("symptome");
                String diagnostic = rs.getString("diagnostic");
                Consultation consultation = new Consultation(rs.getInt("id"), medecin, patient, etablissement, date, poids, temperature, BPM, tension_systolique, tension_diastolique, symptomes, diagnostic);
                liste.add(consultation);
            }
        }catch(Exception e){
            throw e;
        }finally{
            if(connexion != null){
                connexion.close();
            }
        }
        return liste;
    }           

    public static Vector<Consultation> findByIdPatient(int idPatient) throws Exception{
        Vector<Consultation> consultations = new Vector<Consultation>();
        Connection connexion = null;
        String sql = "SELECT * FROM t_consultation c JOIN t_medecin m ON c.id_medecin = m.id JOIN t_patient p ON c.id_patient = p.id JOIN t_etablissement e ON c.id_etablissement = e.id WHERE c.id_patient = ? AND p.is_archived = false";
        try {
            connexion = Utildb.connexion();
            PreparedStatement ps = connexion.prepareStatement(sql);
            ps.setInt(1, idPatient);
            try(ResultSet rs = ps.executeQuery()){
                while (rs.next()) {
                    Medecin medecin = Medecin.findByIdAvecArchives(rs.getInt("id_medecin"));
                    Patient patient = Patient.findById(rs.getInt("id_patient"));
                    Etablissement etablissement = Etablissement.findById(rs.getInt("id_etablissement"));
                    LocalDate date = rs.getDate("date_consultation").toLocalDate();
                    float poids = rs.getFloat("poids");
                    float temperature = rs.getFloat("temperature");
                    int BPM = rs.getInt("BPM");
                    int tension_systolique = rs.getInt("tension_systolique");
                    int tension_diastolique = rs.getInt("tension_diastolique");
                    String symptomes = rs.getString("symptome");
                    String diagnostic = rs.getString("diagnostic");
                    Consultation consultation = new Consultation(rs.getInt("id"), medecin, patient, etablissement, date, poids, temperature, BPM, tension_systolique, tension_diastolique, symptomes, diagnostic);
                    consultations.add(consultation);
                }
            }
        }catch(Exception e){
            throw e;
        }finally{
            if(connexion != null){
                connexion.close();
            }
        }
        return consultations;
    }

    public static Vector<Consultation> findByFilters(FiltreConsultation filtre) throws Exception {
        Vector<Consultation> consultations = new Vector<Consultation>();
        Connection connexion = null;
        String sql = "SELECT * FROM t_consultation c "
                + "JOIN t_medecin m ON c.id_medecin = m.id "
                + "JOIN t_patient p ON c.id_patient = p.id "
                + "JOIN t_etablissement e ON c.id_etablissement = e.id "
                + "WHERE p.is_archived = false AND 1=1";
        if (filtre.getIdMedecin() > 0) {
            sql += " AND c.id_medecin = ?";
        }
        if (filtre.getIdPatient() > 0) {
            sql += " AND c.id_patient = ?";
        }
        if (filtre.getIdEtablissement() > 0) {
            sql += " AND c.id_etablissement = ?";
        }
        sql += " ORDER BY c.id";
        try {
            connexion = Utildb.connexion();
            PreparedStatement ps = connexion.prepareStatement(sql);
            int paramIndex = 1;
            if (filtre.getIdMedecin() > 0) {
                ps.setInt(paramIndex++, filtre.getIdMedecin());
            }
            if (filtre.getIdPatient() > 0) {
                ps.setInt(paramIndex++, filtre.getIdPatient());
            }
            if (filtre.getIdEtablissement() > 0) {
                ps.setInt(paramIndex++, filtre.getIdEtablissement());
            }
            try {
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    Medecin medecin = Medecin.findByIdAvecArchives(rs.getInt("id_medecin"));
                    Patient patient = Patient.findById(rs.getInt("id_patient"));
                    Etablissement etablissement = Etablissement.findById(rs.getInt("id_etablissement"));
                    LocalDate date = rs.getDate("date_consultation").toLocalDate();
                    float poids = rs.getFloat("poids");
                    float temperature = rs.getFloat("temperature");
                    int BPM = rs.getInt("BPM");
                    int tension_systolique = rs.getInt("tension_systolique");
                    int tension_diastolique = rs.getInt("tension_diastolique");
                    String symptomes = rs.getString("symptome");
                    String diagnostic = rs.getString("diagnostic");
                    Consultation consultation = new Consultation(rs.getInt("id"), medecin, patient, etablissement, date, poids, temperature, BPM, tension_systolique, tension_diastolique, symptomes, diagnostic);
                    consultations.add(consultation);
                }
            }catch(Exception e){
                throw e;
            }
        }catch(Exception e){
            throw e;
        }finally{
            if(connexion != null){
                connexion.close();
            }
        }
        return consultations;
    }

    public static Consultation findById(int id) throws Exception {
        Consultation consultation = null;
        Connection connexion = null;
        String sql = "SELECT * FROM t_consultation c "
                + "JOIN t_medecin m ON c.id_medecin = m.id "
                + "JOIN t_patient p ON c.id_patient = p.id "
                + "JOIN t_etablissement e ON c.id_etablissement = e.id "
                + "WHERE c.id = ? AND p.is_archived = false";
        try {
            connexion = Utildb.connexion();
            PreparedStatement ps = connexion.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Medecin medecin = Medecin.findByIdAvecArchives(rs.getInt("id_medecin"));
                Patient patient = Patient.findById(rs.getInt("id_patient"));
                Etablissement etablissement = Etablissement.findById(rs.getInt("id_etablissement"));
                LocalDate date = rs.getDate("date_consultation").toLocalDate();
                float poids = rs.getFloat("poids");
                float temperature = rs.getFloat("temperature");
                int BPM = rs.getInt("BPM");
                int tension_systolique = rs.getInt("tension_systolique");
                int tension_diastolique = rs.getInt("tension_diastolique");
                String symptomes = rs.getString("symptome");
                String diagnostic = rs.getString("diagnostic");
                consultation = new Consultation(rs.getInt("id"), medecin, patient, etablissement, date, poids, temperature, BPM, tension_systolique, tension_diastolique, symptomes, diagnostic);
            }
        } catch (Exception e) {
            throw e;
        } finally {
            if (connexion != null) {
                connexion.close();
            }
        }
        return consultation;
    }
}
