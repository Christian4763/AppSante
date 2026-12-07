package modele;

import java.util.List;

public class FiltreMedecin {
    private String nom;
    private List<Specialite> specialites;

    // getters et setters
    public String getNom() {return nom;}
    public void setNom(String nom) {this.nom = nom;}

    public List<Specialite> getSpecialites() {return specialites;}
    public void setSpecialites(List<Specialite> specialites) {this.specialites = specialites;}

    public FiltreMedecin(String nom, List<Specialite> specialites) {
        this.nom = nom;
        this.specialites = specialites;
    }
}
