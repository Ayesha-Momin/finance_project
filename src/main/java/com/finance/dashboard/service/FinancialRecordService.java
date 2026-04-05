package com.finance.dashboard.service;

import com.finance.dashboard.model.FinancialRecord;
import com.finance.dashboard.model.User;
import com.finance.dashboard.repository.FinancialRecordRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class FinancialRecordService {

    private final FinancialRecordRepository recordRepository;

    public FinancialRecordService(FinancialRecordRepository recordRepository) {
        this.recordRepository = recordRepository;
    }

    public List<FinancialRecord> findAll() {
        return recordRepository.findAllByOrderByRecordDateDesc();
    }

    public Optional<FinancialRecord> findById(Long id) {
        return recordRepository.findById(id);
    }

    public List<FinancialRecord> findByType(String type) {
        return recordRepository.findByType(type);
    }

    public List<FinancialRecord> findByCategory(String category) {
        return recordRepository.findByCategory(category);
    }

    public FinancialRecord create(FinancialRecord record, User createdBy) {
        record.setCreatedBy(createdBy);
        return recordRepository.save(record);
    }

    public FinancialRecord update(Long id, FinancialRecord updatedRecord) {
        FinancialRecord existing = recordRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Record not found: " + id));

        existing.setTitle(updatedRecord.getTitle());
        existing.setDescription(updatedRecord.getDescription());
        existing.setAmount(updatedRecord.getAmount());
        existing.setType(updatedRecord.getType());
        existing.setCategory(updatedRecord.getCategory());
        existing.setRecordDate(updatedRecord.getRecordDate());

        return recordRepository.save(existing);
    }

    public void delete(Long id) {
        if (!recordRepository.existsById(id)) {
            throw new IllegalArgumentException("Record not found: " + id);
        }
        recordRepository.deleteById(id);
    }

    public List<String> findAllCategories() {
        return recordRepository.findDistinctCategories();
    }
}
