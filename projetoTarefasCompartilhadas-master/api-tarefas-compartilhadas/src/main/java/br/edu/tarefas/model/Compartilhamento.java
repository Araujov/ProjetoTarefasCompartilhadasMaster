package br.edu.tarefas.model;

import jakarta.persistence.*;

@Entity
public class Compartilhamento {

 @Id
 @GeneratedValue(strategy = GenerationType.IDENTITY)
 private Long id;

 @ManyToOne
 private Usuario usuario;

 @ManyToOne
 private Tarefa tarefa;

 public Long getId() {
  return id;
 }

 public void setId(Long id) {
  this.id = id;
 }

 public Usuario getUsuario() {
  return usuario;
 }

 public void setUsuario(Usuario usuario) {
  this.usuario = usuario;
 }

 public Tarefa getTarefa() {
  return tarefa;
 }

 public void setTarefa(Tarefa tarefa) {
  this.tarefa = tarefa;
 }
}