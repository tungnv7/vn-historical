# Web Lịch Sử Việt Nam (`vn-historical`)

## Cấu trúc thư mục
- `db/` — Script PostgreSQL DDL (`01_schema.sql`) và dữ liệu mẫu (`02_seed.sql`) cho database `vn_historical` (`localhost:5432`)
- `backend/` — Spring Boot 4.2 (Java 17, Spring Data JPA, Spring Security, PostgreSQL)
- `frontend/` — Next.js 16 (App Router, TypeScript, Tailwind CSS)

## Cách chạy local

### 1. Chạy Backend (port 8080)
```powershell
cd D:\dev\vn-historical\backend
.\mvnw.cmd spring-boot:run
```
API mẫu:
- `GET http://localhost:8080/api/v1/thoi-ky`
- `GET http://localhost:8080/api/v1/su-kien`
- `GET http://localhost:8080/api/v1/su-kien/chien-thang-bach-dang-938`
- `GET http://localhost:8080/api/v1/nhan-vat?q=tran hung dao`
- `GET http://localhost:8080/api/v1/dia-danh`

### 2. Chạy Frontend (port 3000)
```powershell
cd D:\dev\vn-historical\frontend
npm run dev
```
Mở trình duyệt tại `http://localhost:3000`.
