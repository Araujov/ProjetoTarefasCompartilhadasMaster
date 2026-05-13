package br.edu.tarefas.controller;

import br.edu.tarefas.model.Usuario;
import br.edu.tarefas.service.UsuarioService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/usuarios")
public class UsuarioController {

 @Autowired
 private UsuarioService service;

 @PostMapping
 public Usuario salvar(@RequestBody Usuario usuario) {
  return service.salvar(usuario);
 }

 @GetMapping
 public List<Usuario> listar() {
  return service.listar();
 }
}