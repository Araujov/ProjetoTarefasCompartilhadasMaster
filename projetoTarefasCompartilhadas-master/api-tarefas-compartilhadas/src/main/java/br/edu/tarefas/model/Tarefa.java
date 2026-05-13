package br.edu.tarefas.model;

import jakarta.persistence.*;

@Entity
public class Tarefa {

 @Id
 @GeneratedValue(strategy = GenerationType.IDENTITY)
 private Long id;

 private String titulo;

 private String descricao;

 private String resposta;

 private String status;

 @ManyToOne
 private Usuario criador;

 @ManyToOne
 private Usuario destinatario;

 public Long getId() {
  return id;
 }

 public void setId(Long id) {
  this.id = id;
 }

 public String getTitulo() {
  return titulo;
 }

 public void setTitulo(String titulo) {
  this.titulo = titulo;
 }

 public String getDescricao() {
  return descricao;
 }

 public void setDescricao(String descricao) {
  this.descricao = descricao;
 }

 public String getResposta() {
  return resposta;
 }

 public void setResposta(String resposta) {
  this.resposta = resposta;
 }

 public String getStatus() {
  return status;
 }

 public void setStatus(String status) {
  this.status = status;
 }

 public Usuario getCriador() {
  return criador;
 }

 public void setCriador(Usuario criador) {
  this.criador = criador;
 }

 public Usuario getDestinatario() {
  return destinatario;
 }

 public void setDestinatario(Usuario destinatario) {
  this.destinatario = destinatario;
 }
}