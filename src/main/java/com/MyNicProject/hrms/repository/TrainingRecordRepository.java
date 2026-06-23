package com.MyNicProject.hrms.repository;

import com.MyNicProject.hrms.entity.TrainingRecord;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface TrainingRecordRepository extends JpaRepository<TrainingRecord, Long> {

    // Find all records for a specific employee
    List<TrainingRecord> findByEmployee_EmployeeId(String employeeId);

    // Find all records by status (Completed / In Progress / Pending)
    List<TrainingRecord> findByStatus(String status);

    // Find all records by department name (for Reporting Officer)
    List<TrainingRecord> findByEmployee_Department_DepartmentName(String departmentName);
}
