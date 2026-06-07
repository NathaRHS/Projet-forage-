    package com.example.app.controller;

import com.example.app.entity.Client;
import com.example.app.service.ClientService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Controller
public class ClientController {

    private final ClientService clientService;

    public ClientController(ClientService clientService) {
        this.clientService = clientService;
    }

    @GetMapping("/clients")
    public String clientsPage(@RequestParam(value = "editId", required = false) Long editId, Model model) {
        Client current = editId == null ? null : clientService.findById(editId);
        model.addAttribute("clients", clientService.findAll());
        model.addAttribute("client", current == null ? new Client() : current);
        model.addAttribute("isEdit", current != null);
        return "crud-clients";
    }

    @PostMapping("/clients/save")
    public String saveClient(@ModelAttribute("client") Client form) {
        Client client = form.getId() == null ? new Client() : clientService.findById(form.getId());
        if (client == null) {
            client = new Client();
        }
        client.setNom(form.getNom());
        client.setTelephone(form.getTelephone());
        client.setEmail(form.getEmail());
        if (form.getId() == null) {
            clientService.save(client);
        } else {
            client.setId(form.getId());
            clientService.update(client);
        }
        return "redirect:/clients";
    }

    @PostMapping("/clients/{id}/delete")
    public String deleteClient(@PathVariable Long id) {
        clientService.delete(id);
        return "redirect:/clients";
    }



    

    @GetMapping("/clients/search")
    @ResponseBody
    public List<Map<String, Object>> searchClients(@RequestParam("term") String term) {
        return clientService.searchByNom(term).stream().map(client -> {
            Map<String, Object> row = new LinkedHashMap<>();
            row.put("id", client.getId());
            row.put("nom", client.getNom());
            row.put("telephone", client.getTelephone());
            row.put("email", client.getEmail());
            return row;
        }).toList();
    }
}
