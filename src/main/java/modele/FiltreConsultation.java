package modele;

public class FiltreConsultation {
    private int idMedecin;
    private int idPatient;
    private int idEtablissement;

    public FiltreConsultation(int idMedecin, int idPatient, int idEtablissement) {
        this.idMedecin = idMedecin;
        this.idPatient = idPatient;
        this.idEtablissement = idEtablissement;
    }

    public int getIdMedecin() {
        return idMedecin;
    }

    public int getIdPatient() {
        return idPatient;
    }

    public int getIdEtablissement() {
        return idEtablissement;
    }
}
