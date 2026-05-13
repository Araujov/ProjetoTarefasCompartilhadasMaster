package br.edu.tarefas.controller;

import br.edu.tarefas.model.Tarefa;
import br.edu.tarefas.service.TarefaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/tarefas")
public class TarefaController {

 @Autowired
 private TarefaService service;

 @PostMapping
 public Tarefa salvar(@RequestBody Tarefa tarefa) {
  return service.salvar(tarefa);
 }

 @GetMapping
 public List<Tarefa> listar() {
  return service.listar();
 }

 @PutMapping("/{id}/status")
 public Tarefa atualizarStatus(@PathVariable Long id,
                               @RequestParam String status) {

  return service.atualizarStatus(id, status);
 }

 @PutMapping("/{id}/responder")
 public Tarefa responder(@PathVariable Long id,
                         @RequestParam String resposta,
                         @RequestParam String status) {

  return service.responder(id, resposta, status);
 }
}