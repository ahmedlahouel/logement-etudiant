package tn.iset.backendlog.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import tn.iset.backendlog.entities.Annonce;

public interface AnnonceRepository extends JpaRepository<Annonce, Long> {
}