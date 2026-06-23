# NextGen HRMS — Training Module (Backend)
**Government of Tripura | Spring Boot + PostgreSQL**

## Tech Stack
| Tool | Purpose |
|------|---------|
| Java 17 | Programming language |
| Spring Boot 3 | Backend framework |
| Spring Data JPA | Database ORM |
| PostgreSQL | Database |
| Maven | Build tool |
| Docker | Containerization |

## Database Schema
4 tables — run `schema.sql` to set up:
```sql
department       -- stores all departments
employee         -- stores employee details
training_module  -- stores training course info
training_record  -- stores certificate records + file paths
```

## REST API Endpoints
| Method | Endpoint | Role | Description |
|--------|----------|------|-------------|
| POST | /api/certificates/save | Employee | Submit training record + certificate file |
| GET | /api/certificates/employee/{id} | Employee | Get own records by Employee ID |
| GET | /api/certificates/all | Admin | Get ALL training records |
| GET | /api/certificates/employees | Admin | Get ALL employees list |
| GET | /api/certificates/status/{status} | Admin | Filter by Completed/In Progress/Pending |
| GET | /api/certificates/department/{name} | Admin | Filter by department |
| GET | /api/certificates/download/{recordId} | Both | Download certificate file |

## Run Locally
### Step 1 — Create PostgreSQL database
```sql
CREATE DATABASE hrmsdb;
```

### Step 2 — Run schema.sql
Open pgAdmin → Query Tool → paste schema.sql → Run

### Step 3 — Set environment variables
**Windows:**
```cmd
set DB_URL=jdbc:postgresql://localhost:5432/hrmsdb
set DB_USERNAME=postgres
set DB_PASSWORD=yourpassword
```
**Mac/Linux:**
```bash
export DB_URL=jdbc:postgresql://localhost:5432/hrmsdb
export DB_USERNAME=postgres
export DB_PASSWORD=yourpassword
```

### Step 4 — Start Spring Boot
```bash
./mvnw spring-boot:run
# Runs on http://localhost:8080
```

## Deploy to Render
### Step 1 — Create PostgreSQL on Render
- render.com → New → PostgreSQL → Free plan
- Copy the External Database URL

### Step 2 — Deploy Web Service on Render
- New → Web Service → Connect GitHub repo
- Build command: `./mvnw clean package -DskipTests`
- Start command: `java -jar target/*.jar`

### Step 3 — Set environment variables on Render
```
DB_URL      = postgresql://user:pass@host.render.com/hrmsdb
DB_USERNAME = (from Render DB page)
DB_PASSWORD = (from Render DB page)
PORT        = 8080
```

## Project Structure
```
src/main/java/com/MyNicProject/hrms/
├── controller/
│   └── TrainingRecordController.java   ← All REST endpoints
├── entity/
│   ├── Department.java
│   ├── Employee.java
│   ├── TrainingModule.java
│   └── TrainingRecord.java
├── repository/
│   ├── DepartmentRepository.java
│   ├── EmployeeRepository.java
│   ├── TrainingModuleRepository.java
│   └── TrainingRecordRepository.java
├── service/
│   └── TrainingRecordService.java
└── HrmsApplication.java
```
