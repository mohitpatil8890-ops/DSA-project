package com.tka.dsa.controller;

import java.util.List;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import jakarta.validation.Valid;
import com.tka.dsa.model.LoanLead;
import com.tka.dsa.service.LoanLeadService;

@Controller
public class LoanLeadController {

    private final LoanLeadService service;

    public LoanLeadController(LoanLeadService service) {
        this.service = service;
    }

    @GetMapping("/")
    public String dashboard(Model model) {
        model.addAttribute("totalLeads", service.count());
        model.addAttribute("newLeads", service.countByStatus("NEW"));
        model.addAttribute("inProgressLeads", service.countByStatus("IN_PROGRESS"));
        model.addAttribute("approvedLeads", service.countByStatus("APPROVED"));
        model.addAttribute("recentLeads", service.getRecent());
        return "dashboard";
    }

    @GetMapping("/leads")
    public String leads(@RequestParam(required = false) String q,
                        @RequestParam(required = false) String loanType, Model model) {
        model.addAttribute("leads", service.search(q, loanType));
        model.addAttribute("q", q == null ? "" : q);
        model.addAttribute("loanType", loanType == null ? "" : loanType);
        return "leads";
    }

    @GetMapping("/leads/new")
    public String newLead(Model model) {
        model.addAttribute("lead", new LoanLead());
        return "lead-form";
    }

    @PostMapping("/leads")
    public String save(@Valid @ModelAttribute("lead") LoanLead lead, BindingResult result) {
        if (result.hasErrors()) return "lead-form";
        service.save(lead);
        return "redirect:/leads";
    }

    @GetMapping("/leads/view/{id}")
    public String view(@PathVariable Long id, Model model) {
        model.addAttribute("lead", service.getById(id));
        return "lead-view";
    }

    @PostMapping("/leads/status/{id}")
    public String updateStatus(@PathVariable Long id,
                               @RequestParam String status,
                               @RequestParam(required = false) String remarks) {
        LoanLead lead = service.getById(id);
        lead.setStatus(status);
        lead.setRemarks(remarks);
        service.save(lead);
        return "redirect:/leads/view/" + id;
    }

    @PostMapping("/leads/delete/{id}")
    public String delete(@PathVariable Long id) {
        service.delete(id);
        return "redirect:/leads";
    }
}
