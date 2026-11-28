package tn.iset.backendlog.controller;

import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import tn.iset.backendlog.entities.Annonce;
import tn.iset.backendlog.repositories.AnnonceRepository;

@RestController
@RequestMapping("/api/annonces")
@CrossOrigin(origins = "*")
public class AnnonceController {

    private final AnnonceRepository repository;

    public AnnonceController(AnnonceRepository repository) {
        this.repository = repository;
    }

    @GetMapping
    public List<Annonce> getAll() {
        return repository.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Annonce> getById(@PathVariable Long id) {
        return repository.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Annonce> create(@Valid @RequestBody Annonce annonce) {
        annonce.setId(null);
        Annonce saved = repository.save(annonce);
        return ResponseEntity.status(HttpStatus.CREATED).body(saved);
    }
    @PutMapping("/{id}")
    public ResponseEntity<Annonce> update(@PathVariable Long id, @Valid @RequestBody Annonce annonce) {
        return repository.findById(id)
                .map(existing -> {
                    existing.setTitre(annonce.getTitre());
                    existing.setPrix(annonce.getPrix());
                    existing.setType(annonce.getType());
                    existing.setQuartier(annonce.getQuartier());
                    existing.setDateDisponibilite(annonce.getDateDisponibilite());
                    existing.setContact(annonce.getContact());
                    existing.setMeuble(annonce.isMeuble());
                    return repository.save(existing);
                })
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        return repository.findById(id)
                .map(existing -> {
                    repository.delete(existing);
                    return ResponseEntity.ok().<Void>build();
                })
                .orElse(ResponseEntity.notFound().build());
    }
}