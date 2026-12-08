package com.tka.dsa.config;

import java.math.BigDecimal;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import com.tka.dsa.model.LoanLead;
import com.tka.dsa.repository.LoanLeadRepository;

/** Loads sample leads on startup (H2 is in-memory) so the dashboard is not empty. */
@Component
public class DemoDataLoader implements CommandLineRunner {

    private final LoanLeadRepository repository;

    public DemoDataLoader(LoanLeadRepository repository) {
        this.repository = repository;
    }

    @Override
    public void run(String... args) {
        if (repository.count() > 0) return;
        add("Aarav Sharma", "aarav.sharma@example.com", "9876543210", "Home Loan", "4500000", "Pune", "Salaried", "IN_PROGRESS");
        add("Sneha Patil", "sneha.patil@example.com", "9876543211", "Personal Loan", "350000", "Mumbai", "Salaried", "CONTACTED");
        add("Rohan Deshmukh", "rohan.deshmukh@example.com", "9876543212", "Business Loan", "1200000", "Nashik", "Business Owner", "DOCUMENTS_PENDING");
        add("Priya Kulkarni", "priya.kulkarni@example.com", "9876543213", "Education Loan", "850000", "Pune", "Salaried", "NEW");
        add("Vikram Joshi", "vikram.joshi@example.com", "9876543214", "Car Loan", "700000", "Nagpur", "Self Employed", "APPROVED");
        add("Anjali Mehta", "anjali.mehta@example.com", "9876543215", "Personal Loan", "250000", "Thane", "Salaried", "REJECTED");
    }

    private void add(String name, String email, String mobile, String type, String amount,
                     String city, String employment, String status) {
        LoanLead l = new LoanLead();
        l.setApplicantName(name);
        l.setEmail(email);
        l.setMobile(mobile);
        l.setLoanType(type);
        l.setRequestedAmount(new BigDecimal(amount));
        l.setCity(city);
        l.setEmploymentType(employment);
        l.setDsaName("DSA Desk");
        l.setStatus(status);
        repository.save(l);
    }
}
