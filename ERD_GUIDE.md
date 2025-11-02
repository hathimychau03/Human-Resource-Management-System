# HƯỚNG DẪN VẼ SƠ ĐỒ ERD - HỆ THỐNG QUẢN LÝ NHÂN SỰ COFFEE SHOP

## 📋 MỤC LỤC
1. [Tổng Quan Hệ Thống](#tổng-quan-hệ-thống)
2. [Danh Sách Các Entities (Bảng)](#danh-sách-các-entities)
3. [Mối Quan Hệ (Relationships)](#mối-quan-hệ-relationships)
4. [Hướng Dẫn Vẽ ERD](#hướng-dẫn-vẽ-erd)
5. [Công Cụ Gợi Ý](#công-cụ-gợi-ý)
6. [Ví Dụ Mã PlantUML](#ví-dụ-mã-plantuml)

---

## 🎯 TỔNG QUAN HỆ THỐNG

Hệ thống gồm **43 bảng (tables)** được chia thành **11 nhóm chức năng**:

### Phân Nhóm Module
1. **CHI NHÁNH (BRANCH)** - 1 bảng
2. **NHÂN SỰ (EMPLOYEE)** - 6 bảng
3. **DANH MỤC (MASTER DATA)** - 6 bảng
4. **CA LÀM VIỆC (SHIFT)** - 2 bảng
5. **LỊCH & CHẤM CÔNG (SCHEDULE & ATTENDANCE)** - 4 bảng
6. **NGHỈ PHÉP (LEAVE)** - 2 bảng
7. **PHỤ CẤP & PHÚC LỢI (ALLOWANCE & BENEFIT)** - 2 bảng
8. **LƯƠNG (PAYROLL)** - 4 bảng
9. **HIỆU SUẤT (PERFORMANCE)** - 1 bảng
10. **HỆ THỐNG & BẢO MẬT (SYSTEM & SECURITY)** - 4 bảng
11. **QUẢN LÝ TÀI KHOẢN (ACCOUNT MANAGEMENT)** - 1 bảng mới

---

## 📊 DANH SÁCH CÁC ENTITIES (BẢNG)

### 1️⃣ CHI NHÁNH (BRANCH)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee Store** | 99501 | Store Code | Thông tin cửa hàng/chi nhánh |

**Các Field Quan Trọng:**
- `Store Code` (PK) - Mã cửa hàng
- `Store Name` - Tên cửa hàng
- `Manager Code` (FK → Coffee Employee) - Quản lý cửa hàng
- `GPS Latitude/Longitude` - Tọa độ GPS
- `Check-in Radius` - Bán kính cho phép chấm công
- `Employee Code Prefix` - Tiền tố mã nhân viên
- `Last Employee Sequence` - Số thứ tự cuối cùng

---

### 2️⃣ NHÂN SỰ (EMPLOYEE)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee Employee** | 99502 | Employee Code | Hồ sơ nhân viên |
| **Coffee Employee Assignment** | 99530 | Entry No. | Điều chuyển nhân viên |
| **Coffee Employee Dependent** | 99531 | Entry No. | Người phụ thuộc |
| **Coffee Employee Certificate** | 99532 | Entry No. | Chứng chỉ |
| **Coffee Contract History** | 99533 | Entry No. | Lịch sử hợp đồng |
| **Coffee Salary History** | 99534 | Entry No. | Lịch sử lương |

**Coffee Employee - Field Quan Trọng:**
- `Employee Code` (PK)
- `Employee Name`, `First Name`, `Last Name`
- `Store Code` (FK → Coffee Store)
- `Position Code` (FK → Coffee Position)
- `Department Code` (FK → Coffee Department)
- `Salary Grade Code` (FK → Coffee Salary Grade)
- `Contract Type` - Full-time/Part-time/Contract/Intern
- `Basic Salary`, `Hourly Rate`
- `Emergency Contact`
- `Bank Account`, `Bank Name`, `Bank Account Holder`
- `Profile Editable By Employee` - Cho phép nhân viên sửa
- `Pending Profile Changes` - Số yêu cầu chờ duyệt
- `Profile Locked` - Khóa profile

---

### 3️⃣ DANH MỤC (MASTER DATA)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee Department** | 99521 | Department Code | Phòng ban |
| **Coffee Position** | 99522 | Position Code | Chức danh/vị trí |
| **Coffee Salary Grade** | 99523 | Grade Code | Bậc lương |
| **Coffee Leave Type** | 99524 | Type Code | Loại nghỉ phép |
| **Coffee Allowance Type** | 99525 | Type Code | Loại phụ cấp |
| **Coffee Deduction Type** | 99526 | Type Code | Loại khấu trừ |

**Mối quan hệ:**
- Department ← Position (1:N)
- Position ← Employee (1:N)
- Position ← Salary Grade (1:N)
- Salary Grade ← Employee (1:N)

---

### 4️⃣ CA LÀM VIỆC (SHIFT)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee Work Shift** | 99503 | Shift Code | Định nghĩa ca làm việc |
| **Coffee Employee Shift** | 99504 | Entry No. | Phân công ca cho nhân viên |

**Mối quan hệ:**
- Store → Work Shift (1:N)
- Work Shift → Employee Shift (1:N)
- Employee → Employee Shift (1:N)

---

### 5️⃣ LỊCH & CHẤM CÔNG (SCHEDULE & ATTENDANCE)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee Work Schedule** | 99540 | Entry No. | Lịch làm việc theo ngày |
| **Coffee Attendance Day** | 99541 | Entry No. | Tổng hợp chấm công ngày |
| **Coffee Attendance Log** | 99542 | Entry No. | Log chi tiết check in/out |
| **Coffee Overtime Request** | 99543 | Entry No. | Yêu cầu làm thêm giờ |

**Mối quan hệ:**
- Employee → Work Schedule (1:N)
- Employee Shift → Work Schedule (1:N)
- Work Schedule → Attendance Day (1:1)
- Attendance Day → Attendance Log (1:N)
- Employee → Overtime Request (1:N)
- Attendance Day ← Overtime Request (1:1)

---

### 6️⃣ NGHỈ PHÉP (LEAVE)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee Leave Request** | 99506 | Request No. | Đơn xin nghỉ phép |
| **Coffee Employee Leave Balance** | 99550 | Entry No. | Số dư nghỉ phép |

**Mối quan hệ:**
- Employee → Leave Balance (1:N)
- Leave Type → Leave Balance (1:N)
- Employee → Leave Request (1:N)
- Leave Type → Leave Request (1:N)

---

### 7️⃣ PHỤ CẤP & PHÚC LỢI (ALLOWANCE & BENEFIT)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee Employee Allowance** | 99551 | Entry No. | Phụ cấp nhân viên |
| **Coffee Employee Benefit** | 99552 | Entry No. | Phúc lợi nhân viên |

**Mối quan hệ:**
- Employee → Employee Allowance (1:N)
- Allowance Type → Employee Allowance (1:N)
- Employee → Employee Benefit (1:N)

---

### 8️⃣ LƯƠNG (PAYROLL)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee Payroll Period** | 99560 | Period Code | Kỳ tính lương |
| **Coffee Payroll Header** | 99561 | Entry No. | Bảng lương tổng hợp |
| **Coffee Payroll Detail** | 99562 | Entry No. | Chi tiết lương |
| **Coffee Penalty Record** | 99563 | Entry No. | Phạt/thưởng |

**Mối quan hệ:**
- Payroll Period → Payroll Header (1:N)
- Employee → Payroll Header (1:N)
- Payroll Header → Payroll Detail (1:N)
- Employee → Penalty Record (1:N)
- Payroll Period ← Penalty Record (1:N)

---

### 9️⃣ HIỆU SUẤT (PERFORMANCE)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee Performance Metrics** | 99510 | Entry No. | Đánh giá hiệu suất |

**Mối quan hệ:**
- Employee → Performance Metrics (1:N)
- Store → Performance Metrics (1:N)

---

### 🔟 HỆ THỐNG & BẢO MẬT (SYSTEM & SECURITY)
| Tên Bảng | Mã Table | Khóa Chính | Mô Tả |
|----------|----------|------------|-------|
| **Coffee User Account** | 99508 | User ID | Tài khoản người dùng |
| **Coffee System Audit Log** | 99509 | Entry No. | Nhật ký hệ thống |
| **Coffee System Setting** | 99520 | Setting Code | Cấu hình hệ thống |
| **Coffee Profile Change Request** | 99514 | Entry No. | **MỚI** - Yêu cầu thay đổi thông tin |

**Coffee User Account - Field Mới:**
- `User ID` (PK)
- `Employee Code` (FK → Coffee Employee)
- `Role` - STAFF/MANAGER/ADMIN
- `Can Manage Users` - Quyền quản lý user
- `Can Approve Changes` - Quyền duyệt thay đổi
- `Managed Store Code` (FK → Coffee Store) - Cửa hàng quản lý
- `Approval Required` - Cần duyệt khi thay đổi
- `Pending Changes Count` - Số thay đổi chờ duyệt
- `Account Status` - Active/Inactive/Suspended/PendingApproval/Locked
- `Profile Photo Path`

**Coffee Profile Change Request - Field Chính:**
- `Entry No.` (PK)
- `User ID` (FK → Coffee User Account)
- `Employee Code` (FK → Coffee Employee)
- `Change Type` - Personal Info/Contact Info/Bank Info/etc.
- `Field Name` - Tên field thay đổi
- `Old Value`, `New Value` - Giá trị cũ/mới
- `Status` - Pending/Approved/Rejected/Cancelled
- `Requires Manager Approval`
- `Reviewed By`, `Review Date`, `Review Comments`

---

## 🔗 MỐI QUAN HỆ (RELATIONSHIPS)

### Quan Hệ Chính (Primary Relationships)

#### 1. Coffee Store (1) → (N) Coffee Employee
```
Store Code → Employee.Store Code
- Một cửa hàng có nhiều nhân viên
- Một nhân viên thuộc một cửa hàng
```

#### 2. Coffee Employee (1) → (1) Coffee User Account
```
Employee Code → User Account.Employee Code
- Một nhân viên có một tài khoản
- Một tài khoản thuộc một nhân viên
```

#### 3. Coffee User Account (1) → (N) Coffee Profile Change Request
```
User ID → Profile Change Request.User ID
- Một user có nhiều yêu cầu thay đổi
- Một yêu cầu thuộc một user
```

#### 4. Coffee Employee (1) → (N) Coffee Profile Change Request
```
Employee Code → Profile Change Request.Employee Code
- Một nhân viên có nhiều yêu cầu thay đổi
- Một yêu cầu thuộc một nhân viên
```

#### 5. Coffee Department (1) → (N) Coffee Position
```
Department Code → Position.Department Code
- Một phòng ban có nhiều vị trí
```

#### 6. Coffee Position (1) → (N) Coffee Employee
```
Position Code → Employee.Position Code
- Một vị trí có nhiều nhân viên
```

#### 7. Coffee Salary Grade (1) → (N) Coffee Employee
```
Grade Code → Employee.Salary Grade Code
- Một bậc lương có nhiều nhân viên
```

#### 8. Coffee Employee (1) → (N) Coffee Employee Assignment
```
Employee Code → Assignment.Employee Code
- Một nhân viên có nhiều lần điều chuyển
```

#### 9. Coffee Employee (1) → (N) Coffee Attendance Day
```
Employee Code → Attendance Day.Employee Code
- Một nhân viên có nhiều ngày chấm công
```

#### 10. Coffee Attendance Day (1) → (N) Coffee Attendance Log
```
Attendance Day Entry No. → Log.Attendance Day Entry No.
- Một ngày chấm công có nhiều log check in/out
```

#### 11. Coffee Employee (1) → (N) Coffee Leave Request
```
Employee Code → Leave Request.Employee Code
- Một nhân viên có nhiều đơn xin nghỉ
```

#### 12. Coffee Leave Type (1) → (N) Coffee Leave Request
```
Type Code → Leave Request.Leave Type Code
- Một loại nghỉ phép có nhiều đơn xin nghỉ
```

#### 13. Coffee Payroll Period (1) → (N) Coffee Payroll Header
```
Period Code → Payroll Header.Period Code
- Một kỳ lương có nhiều bảng lương nhân viên
```

#### 14. Coffee Employee (1) → (N) Coffee Payroll Header
```
Employee Code → Payroll Header.Employee Code
- Một nhân viên có nhiều kỳ lương
```

#### 15. Coffee Payroll Header (1) → (N) Coffee Payroll Detail
```
Payroll Header Entry No. → Detail.Payroll Header Entry No.
- Một bảng lương có nhiều dòng chi tiết
```

---

## 🎨 HƯỚNG DẪN VẼ ERD

### Bước 1: Xác Định Entities (Hình Chữ Nhật)
Vẽ **43 bảng** dưới dạng hình chữ nhật, mỗi bảng gồm:
- **Tên bảng** (ở trên cùng)
- **Khóa chính (PK)** - đánh dấu 🔑
- **Khóa ngoại (FK)** - đánh dấu 🔗
- **Các field quan trọng**

Ví dụ:
```
┌─────────────────────────────┐
│   Coffee Employee (99502)   │
├─────────────────────────────┤
│ 🔑 Employee Code            │
│ 🔗 Store Code               │
│ 🔗 Position Code            │
│ 🔗 Department Code          │
│ 🔗 Salary Grade Code        │
│    Employee Name            │
│    Email                    │
│    Phone Number             │
│    Profile Locked           │
│    Pending Profile Changes  │
└─────────────────────────────┘
```

### Bước 2: Vẽ Relationships (Mối Quan Hệ)
Sử dụng các ký hiệu:
- **1 : N** (One-to-Many) - Đường thẳng với "1" ở một đầu, "N" hoặc "∞" ở đầu kia
- **1 : 1** (One-to-One) - Đường thẳng với "1" ở cả hai đầu
- **N : M** (Many-to-Many) - Đường thẳng với "N" hoặc "M" ở cả hai đầu (ít dùng, thường phân tách thành 2 mối quan hệ 1:N)

Ví dụ:
```
Coffee Store ─────1:N───── Coffee Employee
    (1 Store có nhiều Employees)

Coffee Employee ─────1:1───── Coffee User Account
    (1 Employee có 1 User Account)

Coffee User Account ─────1:N───── Coffee Profile Change Request
    (1 User có nhiều Change Requests)
```

### Bước 3: Nhóm Các Entities Theo Module
Để ERD dễ đọc hơn, nhóm các bảng theo chức năng:

```
┌──────────────────────────────────────────────┐
│         MODULE: QUẢN LÝ TÀI KHOẢN            │
│  ┌──────────────┐      ┌───────────────┐    │
│  │ User Account │─1:N─→│ Profile Change│    │
│  │              │      │   Request     │    │
│  └──────────────┘      └───────────────┘    │
│         │                                     │
│        1:1                                    │
│         ↓                                     │
│  ┌──────────────┐                            │
│  │   Employee   │                            │
│  └──────────────┘                            │
└──────────────────────────────────────────────┘
```

### Bước 4: Đánh Dấu Cardinality (Số Lượng)
- **Mandatory** (bắt buộc) - Đường liền nét `───`
- **Optional** (tùy chọn) - Đường đứt nét `- - -`

Ví dụ:
```
Coffee Employee ═══1:1═══ Coffee User Account
    (Một Employee BẮT BUỘC có User Account)

Coffee Store - - -1:N- - - Coffee Employee
    (Một Store CÓ THỂ không có Employee)
```

### Bước 5: Thêm Các Thuộc Tính Quan Trọng
Hiển thị **5-10 field quan trọng nhất** cho mỗi bảng, bao gồm:
- Khóa chính (PK)
- Khóa ngoại (FK)
- Field nghiệp vụ quan trọng
- Field đặc biệt (như FlowField, Calculated)

---

## 🛠️ CÔNG CỤ GỢI Ý

### 1. Draw.io / Diagrams.net (Miễn phí, dễ dùng)
- **Link:** https://app.diagrams.net/
- **Ưu điểm:** Giao diện kéo-thả, nhiều template, xuất nhiều định dạng
- **Hướng dẫn:**
  1. Mở Draw.io
  2. Chọn template "Entity Relationship Diagram"
  3. Kéo thả hình chữ nhật cho entities
  4. Dùng connector để vẽ relationships
  5. Thêm text cho field names

### 2. Lucidchart (Trả phí, chuyên nghiệp)
- **Link:** https://www.lucidchart.com/
- **Ưu điểm:** Giao diện đẹp, collaboration tốt, nhiều tính năng
- **Gợi ý:** Dùng "ERD with Crow's Foot notation"

### 3. MySQL Workbench (Miễn phí, cho DB)
- **Link:** https://www.mysql.com/products/workbench/
- **Ưu điểm:** Tự động generate từ SQL script, reverse engineering
- **Hạn chế:** Chỉ hỗ trợ MySQL, không dùng được với AL

### 4. PlantUML (Miễn phí, code-based)
- **Link:** https://plantuml.com/
- **Ưu điểm:** Viết code để generate diagram, version control friendly
- **Hướng dẫn:** Xem phần dưới

### 5. dbdiagram.io (Miễn phí, online)
- **Link:** https://dbdiagram.io/
- **Ưu điểm:** Syntax đơn giản, export SQL, chia sẻ dễ dàng
- **Hướng dẫn:** Xem phần dưới

### 6. Visual Paradigm (Trả phí, mạnh mẽ)
- **Link:** https://www.visual-paradigm.com/
- **Ưu điểm:** Đầy đủ UML, code generation, reverse engineering

---

## 💻 VÍ DỤ MÃ PLANTUML

### PlantUML - Full ERD (Module Quản Lý Tài Khoản)

```plantuml
@startuml Coffee_HRM_Account_Management

!define Table(name,desc) class name as "desc" << (T,#FFAAAA) >>
!define primary_key(x) <b>PK: x</b>
!define foreign_key(x) <i>FK: x</i>

' Entities
Table(CoffeeStore, "Coffee Store\n(99501)") {
  primary_key(Store Code)
  Store Name
  Manager Code
  GPS Latitude
  GPS Longitude
  Check-in Radius
  Employee Code Prefix
  Last Employee Sequence
}

Table(CoffeeEmployee, "Coffee Employee\n(99502)") {
  primary_key(Employee Code)
  foreign_key(Store Code)
  foreign_key(Position Code)
  foreign_key(Department Code)
  foreign_key(Salary Grade Code)
  Employee Name
  Email
  Phone Number
  Bank Account
  Profile Editable By Employee
  Pending Profile Changes
  Profile Locked
  Profile Lock Reason
}

Table(CoffeeUserAccount, "Coffee User Account\n(99508)") {
  primary_key(User ID)
  foreign_key(Employee Code)
  foreign_key(Managed Store Code)
  Username
  Email
  Password Hash
  Role (STAFF/MANAGER/ADMIN)
  Can Manage Users
  Can Approve Changes
  Approval Required
  Pending Changes Count
  Account Status
  Profile Photo Path
  Is Active
  Account Locked
}

Table(CoffeeProfileChangeRequest, "Coffee Profile Change Request\n(99514)") {
  primary_key(Entry No.)
  foreign_key(User ID)
  foreign_key(Employee Code)
  foreign_key(Store Code)
  Change Type
  Field Name
  Old Value
  New Value
  Status (Pending/Approved/Rejected)
  Request Date
  Requested By
  Reviewed By
  Review Date
  Review Comments
  Applied to Record
  Requires Manager Approval
}

Table(CoffeeDepartment, "Coffee Department\n(99521)") {
  primary_key(Department Code)
  Department Name
  Manager Code
}

Table(CoffeePosition, "Coffee Position\n(99522)") {
  primary_key(Position Code)
  foreign_key(Department Code)
  Position Name
  Job Level
  Min Salary
  Max Salary
}

Table(CoffeeSalaryGrade, "Coffee Salary Grade\n(99523)") {
  primary_key(Grade Code)
  foreign_key(Position Code)
  Grade Name
  Base Salary
  Overtime Multiplier
  Holiday Multiplier
}

' Relationships
CoffeeStore "1" -- "N" CoffeeEmployee : manages
CoffeeEmployee "1" -- "1" CoffeeUserAccount : has account
CoffeeUserAccount "1" -- "N" CoffeeProfileChangeRequest : creates
CoffeeEmployee "1" -- "N" CoffeeProfileChangeRequest : changes profile
CoffeeStore "1" -- "N" CoffeeProfileChangeRequest : belongs to
CoffeeDepartment "1" -- "N" CoffeePosition : contains
CoffeePosition "1" -- "N" CoffeeEmployee : employs
CoffeeSalaryGrade "1" -- "N" CoffeeEmployee : has grade
CoffeePosition "1" -- "N" CoffeeSalaryGrade : defines

' Manager relationships
CoffeeUserAccount "1" -- "1" CoffeeStore : manages (for MANAGER role)

@enduml
```

### Cách Sử Dụng PlantUML:
1. Copy code trên
2. Vào https://www.plantuml.com/plantuml/uml/
3. Paste code vào
4. Diagram sẽ tự động generate
5. Export as PNG/SVG/PDF

---

## 💡 VÍ DỤ DBDIAGRAM.IO

### dbdiagram.io Syntax (Module Quản Lý Tài Khoản)

```sql
// Use DBML to define your database structure
// Docs: https://dbml.dbdiagram.io/docs

Table coffee_store {
  store_code varchar [primary key]
  store_name varchar
  manager_code varchar
  gps_latitude decimal
  gps_longitude decimal
  checkin_radius integer
  employee_code_prefix varchar
  last_employee_sequence integer
}

Table coffee_employee {
  employee_code varchar [primary key]
  store_code varchar [ref: > coffee_store.store_code]
  position_code varchar [ref: > coffee_position.position_code]
  department_code varchar [ref: > coffee_department.department_code]
  salary_grade_code varchar [ref: > coffee_salary_grade.grade_code]
  employee_name varchar
  email varchar
  phone_number varchar
  bank_account varchar
  profile_editable_by_employee boolean
  pending_profile_changes integer
  profile_locked boolean
  profile_lock_reason varchar
}

Table coffee_user_account {
  user_id varchar [primary key]
  employee_code varchar [ref: - coffee_employee.employee_code]
  managed_store_code varchar [ref: > coffee_store.store_code]
  username varchar [unique]
  email varchar [unique]
  password_hash varchar
  role varchar [note: 'STAFF/MANAGER/ADMIN']
  can_manage_users boolean
  can_approve_changes boolean
  approval_required boolean
  pending_changes_count integer
  account_status varchar
  profile_photo_path varchar
  is_active boolean
  account_locked boolean
}

Table coffee_profile_change_request {
  entry_no integer [primary key]
  user_id varchar [ref: > coffee_user_account.user_id]
  employee_code varchar [ref: > coffee_employee.employee_code]
  store_code varchar [ref: > coffee_store.store_code]
  change_type varchar
  field_name varchar
  old_value varchar
  new_value varchar
  status varchar [note: 'Pending/Approved/Rejected/Cancelled']
  request_date datetime
  requested_by varchar
  reviewed_by varchar
  review_date datetime
  review_comments varchar
  applied_to_record boolean
  requires_manager_approval boolean
}

Table coffee_department {
  department_code varchar [primary key]
  department_name varchar
  manager_code varchar [ref: > coffee_employee.employee_code]
}

Table coffee_position {
  position_code varchar [primary key]
  department_code varchar [ref: > coffee_department.department_code]
  position_name varchar
  job_level integer
  min_salary decimal
  max_salary decimal
}

Table coffee_salary_grade {
  grade_code varchar [primary key]
  position_code varchar [ref: > coffee_position.position_code]
  grade_name varchar
  base_salary decimal
  overtime_multiplier decimal
  holiday_multiplier decimal
}
```

### Cách Sử Dụng dbdiagram.io:
1. Vào https://dbdiagram.io/d
2. Paste code DBML ở trên
3. Diagram tự động vẽ
4. Export as PNG/PDF hoặc share link

---

## 📋 CHECKLIST VẼ ERD

### ✅ Bước 1: Chuẩn Bị
- [ ] Đọc kỹ tài liệu database structure
- [ ] Liệt kê tất cả 43 bảng
- [ ] Xác định nhóm module (11 nhóm)
- [ ] Liệt kê foreign keys

### ✅ Bước 2: Vẽ Entities
- [ ] Vẽ 43 hình chữ nhật (một cho mỗi bảng)
- [ ] Ghi tên bảng và mã table
- [ ] Đánh dấu Primary Key (PK)
- [ ] Đánh dấu Foreign Key (FK)
- [ ] Thêm 5-10 field quan trọng

### ✅ Bước 3: Vẽ Relationships
- [ ] Kẻ đường nối giữa các bảng có quan hệ
- [ ] Ghi cardinality (1:1, 1:N, N:M)
- [ ] Ghi tên relationship (động từ miêu tả)
- [ ] Đánh dấu mandatory/optional

### ✅ Bước 4: Nhóm và Sắp Xếp
- [ ] Nhóm các bảng theo module
- [ ] Sắp xếp để đường nối ngắn nhất
- [ ] Tránh đường nối chéo nhau
- [ ] Căn chỉnh thẳng hàng

### ✅ Bước 5: Hoàn Thiện
- [ ] Thêm title: "Coffee HRM Database ERD"
- [ ] Thêm legend (chú thích ký hiệu)
- [ ] Thêm date và version
- [ ] Review và sửa lỗi
- [ ] Export file (PNG/PDF/SVG)

---

## 🎯 QUAN HỆ MỚI - MODULE QUẢN LÝ TÀI KHOẢN

### Workflow Quản Lý Tài Khoản

```
┌─────────────────────────────────────────────────────────────┐
│                   QUẢN LÝ TÀI KHOẢN                         │
└─────────────────────────────────────────────────────────────┘

1. ADMIN/MANAGER tạo/sửa/xóa User Account
   - Can Manage Users = true
   - Role = ADMIN hoặc MANAGER

2. STAFF yêu cầu thay đổi thông tin
   - Tạo Profile Change Request
   - Status = Pending
   - Requires Manager Approval = true

3. MANAGER duyệt yêu cầu
   - Can Approve Changes = true
   - Approve() hoặc Reject()
   - Ghi Review Comments

4. Hệ thống áp dụng thay đổi
   - ApplyChange()
   - Cập nhật Employee hoặc User Account
   - Applied to Record = true

┌──────────────────┐       ┌───────────────────┐
│  Coffee Store    │       │ Coffee Department │
│  (99501)         │       │ (99521)           │
└────────┬─────────┘       └─────────┬─────────┘
         │ 1:N                       │ 1:N
         │                           │
         ├──────────┬────────────────┤
         │          │                │
         ▼          ▼                ▼
┌────────────────┬──────────┬──────────────┐
│ Coffee Employee│Coffee    │Coffee Position│
│ (99502)        │Salary    │(99522)       │
│                │Grade     │              │
│ • Profile      │(99523)   │              │
│   Locked       │          │              │
│ • Pending      │          │              │
│   Changes      │          │              │
└────────┬───────┴──────────┴──────────────┘
         │ 1:1
         ▼
┌──────────────────────────┐
│ Coffee User Account      │
│ (99508)                  │
│                          │
│ • Can Manage Users       │
│ • Can Approve Changes    │
│ • Approval Required      │
│ • Account Status         │
│ • Pending Changes Count  │
└──────────┬───────────────┘
           │ 1:N
           ▼
┌────────────────────────────────┐
│ Coffee Profile Change Request  │
│ (99514) - NEW!                 │
│                                │
│ • Change Type                  │
│ • Old Value → New Value        │
│ • Status (Pending/Approved)    │
│ • Reviewed By                  │
│ • Requires Manager Approval    │
└────────────────────────────────┘
```

---

## 📝 GỢI Ý VẼ ERD THEO TỪNG MODULE

### Module 1: Quản Lý Tài Khoản (Ưu tiên cao - MỚI)
**Bảng:** Store, Employee, User Account, Profile Change Request, Department, Position, Salary Grade

**Quan hệ chính:**
1. Store (1) → (N) Employee
2. Employee (1) → (1) User Account
3. User Account (1) → (N) Profile Change Request
4. Employee (1) → (N) Profile Change Request
5. Department (1) → (N) Position
6. Position (1) → (N) Employee
7. Salary Grade (1) → (N) Employee

### Module 2: Chấm Công & Lịch Làm Việc
**Bảng:** Work Shift, Employee Shift, Work Schedule, Attendance Day, Attendance Log, Overtime Request

**Quan hệ chính:**
1. Employee (1) → (N) Work Schedule
2. Work Schedule (1) → (1) Attendance Day
3. Attendance Day (1) → (N) Attendance Log
4. Employee (1) → (N) Overtime Request

### Module 3: Nghỉ Phép & Phúc Lợi
**Bảng:** Leave Type, Leave Request, Employee Leave Balance, Allowance Type, Employee Allowance, Employee Benefit

**Quan hệ chính:**
1. Leave Type (1) → (N) Leave Request
2. Employee (1) → (N) Leave Request
3. Employee (1) → (N) Employee Leave Balance
4. Allowance Type (1) → (N) Employee Allowance

### Module 4: Lương & Payroll
**Bảng:** Payroll Period, Payroll Header, Payroll Detail, Penalty Record, Deduction Type

**Quan hệ chính:**
1. Payroll Period (1) → (N) Payroll Header
2. Payroll Header (1) → (N) Payroll Detail
3. Employee (1) → (N) Payroll Header
4. Employee (1) → (N) Penalty Record

---

## 🎨 MẸO VẼ ERD ĐẸP

1. **Sắp xếp từ trái sang phải:**
   - Trái: Master data (Department, Position, Leave Type...)
   - Giữa: Core entities (Employee, User Account...)
   - Phải: Transactions (Leave Request, Attendance, Payroll...)

2. **Màu sắc phân nhóm:**
   - 🔵 Xanh: System & Security
   - 🟢 Xanh lá: Master Data
   - 🟡 Vàng: Employee & HR
   - 🔴 Đỏ: Transactions
   - 🟣 Tím: Workflow & Approval

3. **Kích thước box:**
   - Bảng quan trọng: Box to hơn
   - Bảng phụ: Box nhỏ hơn

4. **Đường nối:**
   - Thẳng và ngắn nhất có thể
   - Tránh chéo nhau
   - Dùng elbow connector (góc vuông)

5. **Chú thích:**
   - Thêm legend (chú giải)
   - Ghi rõ PK/FK
   - Note các rule đặc biệt

---

## ✅ KẾT LUẬN

Với **43 bảng** và **11 module**, hệ thống HRM Coffee Shop có cấu trúc database hoàn chỉnh và phức tạp.

**Ưu tiên vẽ:**
1. ✅ **Module Quản Lý Tài Khoản** (MỚI nhất - có workflow approval)
2. Module Chấm Công
3. Module Lương
4. Module Nghỉ Phép

**Lợi ích của ERD:**
- Hiểu rõ cấu trúc database
- Xác định mối quan hệ giữa các bảng
- Phát hiện lỗi thiết kế
- Tài liệu hóa hệ thống
- Hỗ trợ training và development

**Công cụ khuyên dùng:**
- **Nhanh:** dbdiagram.io (online, syntax đơn giản)
- **Đẹp:** Draw.io (miễn phí, dễ dùng)
- **Chuyên nghiệp:** Lucidchart hoặc Visual Paradigm
- **Code-based:** PlantUML (version control friendly)

---

**Chúc bạn vẽ ERD thành công! 🎉**

Nếu cần hỗ trợ thêm về bất kỳ module nào hoặc muốn code PlantUML chi tiết hơn, hãy cho tôi biết!
