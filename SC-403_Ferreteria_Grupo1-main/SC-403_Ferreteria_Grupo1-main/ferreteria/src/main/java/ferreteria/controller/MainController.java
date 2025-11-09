/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

package ferreteria.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class MainController {

    // Simulación de login con botón "Cliente" o "Admin"
    @PostMapping("/login/entrar")
    public String loginEntrar(@RequestParam("rol") String rol) {
        if ("admin".equalsIgnoreCase(rol)) {
            return "redirect:/general/fragmentosAdmin";
        }
        return "redirect:/general/fragmentos";
    }

    // Vistas destino (GET)
    @GetMapping("/general/fragmentos")
    public String vistaCliente() {
        return "inicio/inicio";
    }

    @GetMapping("/general/fragmentosAdmin")
    public String vistaAdmin() {
        return "general/fragmentosAdmin";
    }
}
