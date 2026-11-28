package tn.iset.backendlog.config;

import java.time.LocalDate;
import java.util.List;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import tn.iset.backendlog.entities.Annonce;
import tn.iset.backendlog.repositories.AnnonceRepository;

@Component
public class DataSeeder implements CommandLineRunner {

    private final AnnonceRepository repository;

    public DataSeeder(AnnonceRepository repository) {
        this.repository = repository;
    }

    @Override
    public void run(String... args) {
        if (repository.count() > 0) {
            return;
        }
        repository.saveAll(List.of(
                new Annonce("Chambre meublée à 5 min de l'ISET", 180, "chambre", "Zarzouna",
                        LocalDate.of(2026, 12, 1), "22123456", true),
                new Annonce("Studio calme avec cuisine équipée", 450, "studio", "Bizerte Centre",
                        LocalDate.of(2026, 12, 15), "55234567", true),
                new Annonce("Colocation 3 étudiants, grand salon", 160, "colocation", "Corniche",
                        LocalDate.of(2027, 1, 1), "98345678", true),
                new Annonce("Chambre simple proche station de louage", 140, "chambre", "Remel",
                        LocalDate.of(2026, 12, 10), "21456789", false),
                new Annonce("Studio neuf vue sur la corniche, climatisé, internet inclus, idéal pour étudiant sérieux", 520, "studio", "Corniche",
                        LocalDate.of(2027, 1, 15), "52567890", true),
                new Annonce("Colocation filles, 2 chambres libres", 150, "colocation", "Zarzouna",
                        LocalDate.of(2026, 12, 5), "29678901", true),
                new Annonce("Chambre indépendante avec salle de bain", 220, "chambre", "Menzel Abderrahmen",
                        LocalDate.of(2027, 1, 1), "23789012", false),
                new Annonce("Studio non meublé, rez-de-chaussée", 300, "studio", "Hammam Jebli",
                        LocalDate.of(2026, 12, 20), "50890123", false),
                new Annonce("Colocation garçons près du campus", 170, "colocation", "Bizerte Centre",
                        LocalDate.of(2026, 12, 12), "97901234", true),
                new Annonce("Chambre lumineuse, chauffe-eau solaire", 190, "chambre", "Corniche",
                        LocalDate.of(2027, 2, 1), "24012345", true),
                new Annonce("Studio étudiant proche de l'arrêt de bus", 380, "studio", "Remel",
                        LocalDate.of(2027, 1, 10), "55123098", true),
                new Annonce("Chambre dans une villa, propriétaire discret", 200, "chambre", "Zarzouna",
                        LocalDate.of(2026, 12, 1), "22098765", true),
                new Annonce("Colocation 4 personnes avec jardin", 130, "colocation", "Menzel Abderrahmen",
                        LocalDate.of(2027, 2, 15), "98876543", false),
                new Annonce("Studio meublé avec balcon", 480, "studio", "Bizerte Centre",
                        LocalDate.of(2026, 12, 30), "51765432", true),
                new Annonce("Chambre économique, charges comprises", 120, "chambre", "Hammam Jebli",
                        LocalDate.of(2026, 12, 8), "26654321", false)
        ));
    }
}