package modele;

import java.util.Vector;
import util.Utildb;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;

public class Etablissement {
    private int id;
    private String libelle;

    //setters and getters

    public int getId() {return id;}
    public void setId(int id) {this.id = id;}
    
    public String getLibelle() {return libelle;}
    public void setLibelle(String libelle) {this.libelle = libelle;}

    public Etablissement(int id) {
        this.id = id;
    }

    public Etablissement(int id, String libelle) {
        this.id = id;
        this.libelle = libelle;
    }

    public void afficher(){ 
        System.out.println("____________________________________");
        System.out.println("|Id      | " + this.getId()    );
        System.out.println("|Nom     | " + this.getLibelle()   );
        System.out.println("____________________________________");
    }

    public static Vector<Etablissement> findAll() throws Exception{
        Vector<Etablissement> liste = new Vector<Etablissement>();
        Connection connexion = null;
        String sql = "select * from t_etablissement";
        try {
            connexion = Utildb.connexion();
            PreparedStatement p = connexion.prepareStatement(sql);
            ResultSet rs = p.executeQuery();
            while(rs.next()){
                Etablissement etablissement = new Etablissement(rs.getInt("id"), rs.getString("libelle"));
                liste.add(etablissement);
            }
        } catch (Exception e) {
            throw e;
        }finally{
            if(connexion != null){
                connexion.close();
            }
        }
        return liste;
    }

    public static Etablissement findById(int id) throws Exception {
        Etablissement resultat = null;
        Connection connexion = null;

        String sql = "SELECT * from t_etablissement where id = ?";
        try {
            connexion = Utildb.connexion();
            PreparedStatement ps = connexion.prepareStatement(sql);
            ps.setInt(1, id);
            try(ResultSet rs = ps.executeQuery()){
                if (rs.next()) {
                    resultat = new Etablissement(
                        rs.getInt("id"),
                        rs.getString("libelle")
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

}
