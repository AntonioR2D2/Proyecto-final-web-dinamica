package es.andalucia.aves.modelo;

import jakarta.persistence.*;

@Entity @Table(name="aves")
public class Ave {
 @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id;
 private String nombre;
 private String cientifico;
 private String habitat;
 private String alimentacion;
 private String tipo;
 @Column(columnDefinition="TEXT") private String descripcion;
 @Column(columnDefinition="TEXT") private String caracteristicas;
 
 public Long getId(){return id;} public void setId(Long v){id=v;}
 
 public String getNombre(){return nombre;} 
 public void setNombre(String v){nombre=v;}
 
 public String getCientifico(){return cientifico;} 
 public void setCientifico(String v){cientifico=v;}
 
 public String getHabitat(){return habitat;} 
 public void setHabitat(String v){habitat=v;}
 
 public String getAlimentacion(){return alimentacion;} 
 public void setAlimentacion(String v){alimentacion=v;}
 
 public String getTipo(){return tipo;} 
 public void setTipo(String v){tipo=v;}
 
 public String getDescripcion(){return descripcion;} 
 public void setDescripcion(String v){descripcion=v;}
 
 public String getCaracteristicas(){return caracteristicas;} 
 public void setCaracteristicas(String v){caracteristicas=v;}
}
