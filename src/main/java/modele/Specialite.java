package modele;


import util.Utildb;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.List;
import java.util.Vector;

public class Specialite {
    private int id;
    private String libelle;

    public int getId(){return id;}
    public void setId(int id){this.id = id;}

    public String getLibelle(){return libelle;}
    public void setLibelle(String libelle){this.libelle = libelle;}

    public Specialite(int id, String libelle) {
        this.id = id;
        this.libelle = libelle;
    }
    public Specialite(int id) {
        this.id = id;
    }

    public void afficher(){ 
        System.out.println("____________________________________");
        System.out.println("|Id      | " + this.getId()    );
        System.out.println("|Nom     | " + this.getLibelle()   );
        System.out.println("____________________________________");
    }

    public void save() throws Exception{
        Connection connexion = null;
        String sql = "insert into t_specialite (id, libelle) "
                + "values (?, ?)";
      
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement pMax = connexion.prepareStatement("select coalesce(max(id), 0) + 1 from t_specialite");
            ResultSet rsMax = pMax.executeQuery();
            rsMax.next();
            int nouvelId = rsMax.getInt(1);
            PreparedStatement p = connexion.prepareStatement(sql);
            p.setInt(1, nouvelId);
            p.setString(2, this.getLibelle());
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

    public static Vector<Specialite> findAll() throws Exception{
        Connection connexion = null;
        String sql = "select * from t_specialite";
        Vector<Specialite> liste = new Vector<Specialite>();
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            ResultSet rs = p.executeQuery();
            while(rs.next()){
                Specialite cl = new Specialite(
                    rs.getInt("id"),
                    rs.getString("libelle")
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

    public static Vector<Specialite> viewDispo() throws Exception{
        Connection connexion = null;
        String sql = "select * from t_spe_dispo";
        Vector<Specialite> liste = new Vector<Specialite>();
        try {
            connexion = util.Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            ResultSet rs = p.executeQuery();
            while(rs.next()){
                Specialite cl = new Specialite(
                    rs.getInt("id"),
                    rs.getString("libelle")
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
