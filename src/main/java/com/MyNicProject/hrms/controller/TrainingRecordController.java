package com.MyNicProject.hrms.controller;

import com.MyNicProject.hrms.entity.Employee;
import com.MyNicProject.hrms.entity.TrainingRecord;
import com.MyNicProject.hrms.repository.EmployeeRepository;
import com.MyNicProject.hrms.repository.TrainingRecordRepository;
import com.MyNicProject.hrms.service.TrainingRecordService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/certificates")
@CrossOrigin(origins = "*")
public class TrainingRecordController {

    @Autowired
    private TrainingRecordService trainingService;

    @Autowired
    private TrainingRecordRepository trainingRepo;

    @Autowired
    private EmployeeRepository employeeRepo;

    // ── EMPLOYEE: Submit training record ─────────────────────────
    // POST /api/certificates/save
    @PostMapping(value = "/save", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<String> saveTrainingRecord(
            @RequestParam("employeeName")  String employeeName,
            @RequestParam("employeeId")    String employeeId,
            @RequestParam("department")    String department,
            @RequestParam("trainingModule")String trainingModule,
            @RequestParam("trainingType")  String trainingType,
            @RequestParam("instructor")    String instructor,
            @RequestParam("status")        String status,
            @RequestParam(value = "issueDate",         required = false) String issueDate,
            @RequestParam(value = "certificateNumber", required = false) String certificateNumber,
            @RequestParam(value = "remarks",           required = false) String remarks,
            @RequestParam(value = "certificateFile",   required = false) MultipartFile file) {

        try {
            LocalDate parsedDate = (issueDate != null && !issueDate.isEmpty())
                    ? LocalDate.parse(issueDate) : null;

            trainingService.saveRecord(
                    employeeName, employeeId, department, trainingModule,
                    trainingType, instructor, status, parsedDate, remarks, certificateNumber, file);

            return ResponseEntity.ok("Training record saved successfully.");
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("Error saving record: " + e.getMessage());
        }
    }

    // ── EMPLOYEE: Get own records by Employee ID ──────────────────
    // GET /api/certificates/employee/{employeeId}
    @GetMapping("/employee/{employeeId}")
    public ResponseEntity<List<TrainingRecord>> getRecordsByEmployeeId(
            @PathVariable String employeeId) {
        List<TrainingRecord> records = trainingRepo.findByEmployee_EmployeeId(employeeId);
        return ResponseEntity.ok(records);
    }

    // ── REPORTING OFFICER: Get ALL training records ───────────────
    // GET /api/certificates/all
    @GetMapping("/all")
    public ResponseEntity<List<TrainingRecord>> getAllRecords() {
        List<TrainingRecord> records = trainingRepo.findAll();
        return ResponseEntity.ok(records);
    }

    // ── REPORTING OFFICER: Get ALL employees ──────────────────────
    // GET /api/certificates/employees
    @GetMapping("/employees")
    public ResponseEntity<List<Employee>> getAllEmployees() {
        List<Employee> employees = employeeRepo.findAll();
        return ResponseEntity.ok(employees);
    }

    // ── REPORTING OFFICER: Get records filtered by status ─────────
    // GET /api/certificates/status/{status}
    @GetMapping("/status/{status}")
    public ResponseEntity<List<TrainingRecord>> getRecordsByStatus(
            @PathVariable String status) {
        List<TrainingRecord> records = trainingRepo.findByStatus(status);
        return ResponseEntity.ok(records);
    }

    // ── REPORTING OFFICER: Get records by department ──────────────
    // GET /api/certificates/department/{departmentName}
    @GetMapping("/department/{departmentName}")
    public ResponseEntity<List<TrainingRecord>> getRecordsByDepartment(
            @PathVariable String departmentName) {
        List<TrainingRecord> records =
                trainingRepo.findByEmployee_Department_DepartmentName(departmentName);
        return ResponseEntity.ok(records);
    }

    // ── DOWNLOAD certificate file ─────────────────────────────────
    // GET /api/certificates/download/{recordId}
    @GetMapping("/download/{recordId}")
    public ResponseEntity<Resource> downloadCertificate(@PathVariable Long recordId) {
        try {
            Optional<TrainingRecord> record = trainingRepo.findById(recordId);
            if (record.isPresent() && record.get().getFilePath() != null) {
                TrainingRecord r = record.get();
                Path filePath = Paths.get(r.getFilePath()).normalize();
                Resource resource = new UrlResource(filePath.toUri());
                if (resource.exists()) {
                    return ResponseEntity.ok()
                            .contentType(MediaType.parseMediaType(r.getFileType()))
                            .header(HttpHeaders.CONTENT_DISPOSITION,
                                    "inline; filename=\"" + r.getFileName() + "\"")
                            .body(resource);
                }
            }
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.internalServerError().build();
        }
    }
}
