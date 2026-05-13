package br.edu.tarefas.service;

import br.edu.tarefas.model.Tarefa;
import br.edu.tarefas.repository.TarefaRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TarefaService {

    @Autowired
    private TarefaRepository repository;

    public Tarefa salvar(Tarefa tarefa) {
        return repository.save(tarefa);
    }

    public List<Tarefa> listar() {
        return repository.findAll();
    }

    public Tarefa atualizarStatus(Long id, String status) {
        Tarefa tarefa = repository.findById(id).orElseThrow();
        tarefa.setStatus(status);
        return repository.save(tarefa);
    }

    public Tarefa responder(Long id, String resposta, String status) {

        Tarefa tarefa = repository.findById(id).orElseThrow();

        tarefa.setResposta(resposta);
        tarefa.setStatus(status);

        return repository.save(tarefa);
    }
}