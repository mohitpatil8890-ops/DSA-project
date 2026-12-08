package com.tka.dsa.service;

import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.tka.dsa.model.LoanLead;
import com.tka.dsa.repository.LoanLeadRepository;

@Service
@Transactional
public class LoanLeadService {

    private final LoanLeadRepository repository;

    public LoanLeadService(LoanLeadRepository repository) {
        this.repository = repository;
    }

    @Transactional(readOnly = true)
    public List<LoanLead> getAll() {
        return repository.findAll();
    }

    @Transactional(readOnly = true)
    public LoanLead getById(Long id) {
        return repository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Loan lead not found: " + id));
    }

    public LoanLead save(LoanLead lead) {
        return repository.save(lead);
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }

    @Transactional(readOnly = true)
    public List<LoanLead> search(String query) {
        if (query == null || query.isBlank()) return repository.findAll();
        return repository.findByApplicantNameContainingIgnoreCaseOrMobileContaining(query.trim(), query.trim());
    }

    public long count() {
        return repository.count();
    }

    @Transactional(readOnly = true)
    public long countByStatus(String status) {
        return repository.countByStatus(status);
    }

    @Transactional(readOnly = true)
    public List<LoanLead> getRecent() {
        return repository.findTop5ByOrderByIdDesc();
    }

    @Transactional(readOnly = true)
    public List<LoanLead> search(String query, String loanType) {
        String q = (query == null || query.isBlank()) ? null : query.trim();
        String type = (loanType == null || loanType.isBlank()) ? null : loanType;
        return repository.searchLeads(q, type);
    }
}
