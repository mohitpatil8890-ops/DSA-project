package com.tka.dsa.repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import com.tka.dsa.model.LoanLead;

public interface LoanLeadRepository extends JpaRepository<LoanLead, Long> {
    long countByStatus(String status);
    List<LoanLead> findTop5ByOrderByIdDesc();
    List<LoanLead> findByStatusOrderByCreatedAtDesc(String status);
    List<LoanLead> findByApplicantNameContainingIgnoreCaseOrMobileContaining(String name, String mobile);

    @Query("SELECT l FROM LoanLead l WHERE "
         + "(:q IS NULL OR LOWER(l.applicantName) LIKE LOWER(CONCAT('%', :q, '%')) OR l.mobile LIKE CONCAT('%', :q, '%')) "
         + "AND (:loanType IS NULL OR l.loanType = :loanType) ORDER BY l.id DESC")
    List<LoanLead> searchLeads(@Param("q") String q, @Param("loanType") String loanType);
}
