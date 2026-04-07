package model;

public class Reservation {
    private String nom;
    private String prenom;
    private String telephone;
    private String email;
    private String type;
    private double prix;   // ← double, pas String
    private String vue;

    public Reservation() {}

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }

    public String getTelephone() { return telephone; }
    public void setTelephone(String telephone) { this.telephone = telephone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public double getPrix() { return prix; }
    public void setPrix(double prix) { this.prix = prix; }  // ← accepte double

    public String getVue() { return vue; }
    public void setVue(String vue) { this.vue = vue; }
}