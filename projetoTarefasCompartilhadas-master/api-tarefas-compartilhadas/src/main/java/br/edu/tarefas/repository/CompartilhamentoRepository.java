package br.edu.tarefas.repository;

import br.edu.tarefas.model.Compartilhamento;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CompartilhamentoRepository extends JpaRepository<Compartilhamento, Long> {
}