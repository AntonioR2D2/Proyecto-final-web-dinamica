package es.andalucia.aves.controlador;

import es.andalucia.aves.repositorio.AveRepository;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller public class AveController {
	
 private final AveRepository repositorio;
 
 public AveController(AveRepository repositorio)
 	{this.repositorio=repositorio;}
 
 @GetMapping("/")
 public String inicio() {
	return "index"; // Busca la vista index.html en la carpeta templates
}
 
 @GetMapping({"/buscador"}) 
 public String buscar(@RequestParam(defaultValue="") String q,@RequestParam(required=false) Long id,Model model)
 {
  String termino=q.trim();
  var aves=termino.isEmpty()?repositorio.findAll():repositorio.buscar(termino);
  model.addAttribute("aves",aves); 
  model.addAttribute("q",termino);
  model.addAttribute("seleccionada",id==null?null:aves.stream().filter(a->a.getId().equals(id)).findFirst().orElse(null));
  	return "buscador";
 }

 @GetMapping("/especies")
 public String especies1() {
	return "especies"; 
 }

 @GetMapping("/conservacion")
 public String conservacion1() {
	return "conservacion"; 
}

}

