package es.andalucia.aves.repositorio;

import es.andalucia.aves.modelo.Ave;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface AveRepository extends JpaRepository<Ave,Long> {
 @Query("select a from Ave a where lower(coalesce(a.nombre,'')) like lower(concat('%',:q,'%'))"
 		+ " or lower(coalesce(a.cientifico,'')) like lower(concat('%',:q,'%')) "
 		+ "or lower(coalesce(a.habitat,'')) like lower(concat('%',:q,'%'))"
 		+ " or lower(coalesce(a.alimentacion,'')) like lower(concat('%',:q,'%'))"
 		+ " or lower(coalesce(a.tipo,'')) like lower(concat('%',:q,'%'))"
 		+ " or lower(coalesce(a.caracteristicas,'')) like lower(concat('%',:q,'%'))"
 		+ " or lower(coalesce(a.descripcion,'')) like lower(concat('%',:q,'%'))")
 
 List<Ave> buscar(@Param("q") String q);
 
}
