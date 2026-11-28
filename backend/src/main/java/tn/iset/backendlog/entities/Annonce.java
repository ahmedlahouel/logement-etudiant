package tn.iset.backendlog.entities;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;
import java.time.LocalDate;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
@Entity
public class Annonce {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Le titre est obligatoire")
    @Size(min = 3, max = 150, message = "Le titre doit avoir entre 3 et 150 caractères")
    private String titre;

    @Positive(message = "Le prix doit être supérieur à 0")
    private int prix;

    @Pattern(regexp = "chambre|studio|colocation",
            message = "Le type doit être chambre, studio ou colocation")
    private String type;

    @NotBlank(message = "Le quartier est obligatoire")
    private String quartier;

    @NotNull(message = "La date de disponibilité est obligatoire")
    private LocalDate dateDisponibilite;

    @Pattern(regexp = "\\d{8}", message = "Le contact doit avoir 8 chiffres")
    private String contact;

    private boolean meuble;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User proprietaire;

    public Annonce() {
    }

    public Annonce(String titre, int prix, String type, String quartier,
                   LocalDate dateDisponibilite, String contact, boolean meuble) {
        this.titre = titre;
        this.prix = prix;
        this.type = type;
        this.quartier = quartier;
        this.dateDisponibilite = dateDisponibilite;
        this.contact = contact;
        this.meuble = meuble;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getTitre() { return titre; }
    public void setTitre(String titre) { this.titre = titre; }

    public int getPrix() { return prix; }
    public void setPrix(int prix) { this.prix = prix; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getQuartier() { return quartier; }
    public void setQuartier(String quartier) { this.quartier = quartier; }

    public LocalDate getDateDisponibilite() { return dateDisponibilite; }
    public void setDateDisponibilite(LocalDate d) { this.dateDisponibilite = d; }

    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }

    public boolean isMeuble() { return meuble; }
    public void setMeuble(boolean meuble) { this.meuble = meuble; }

    public User getProprietaire() { return proprietaire; }
    public void setProprietaire(User proprietaire) { this.proprietaire = proprietaire; }
}