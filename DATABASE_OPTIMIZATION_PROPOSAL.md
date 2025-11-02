# PHƯƠNG ÁN RÚT GỌN DATABASE - TỪ 43 BẢNG → 20 BẢNG

## 📊 PHÂN TÍCH HIỆN TRẠNG

### Tổng Quan Database Hiện Tại:
- **Tổng số bảng:** 43 bảng
- **Phân loại:**
  - Master Data: 6 bảng
  - Employee & HR: 6 bảng  
  - Shift & Schedule: 4 bảng
  - Attendance: 3 bảng
  - Leave: 2 bảng
  - Allowance & Benefit: 2 bảng
  - Payroll: 4 bảng
  - System: 4 bảng
  - Account Management: 1 bảng
  - Performance: 1 bảng
  - Branch: 1 bảng

### Vấn Đề:
- ❌ Quá nhiều bảng → Phức tạp trong quản lý
- ❌ Nhiều bảng có field trùng lặp
- ❌ Một số bảng có thể merge được
- ❌ Tăng độ phức tạp query và join

---

## 🎯 CHIẾN LƯỢC RÚT GỌN

### Nguyên Tắc:
1. ✅ **Giữ 100% chức năng nghiệp vụ**
2. ✅ **Merge các bảng có cấu trúc tương tự**
3. ✅ **Sử dụng JSON/Text field cho dữ liệu linh hoạt**
4. ✅ **Giữ lại các bảng core quan trọng**
5. ✅ **Loại bỏ bảng trung gian không cần thiết**

### Mục Tiêu:
**Từ 43 bảng → 20 bảng (giảm 53%)**

---

## 📋 PHƯƠNG ÁN RÚT GỌN CHI TIẾT

### ✅ NHÓM 1: MASTER DATA (6→3 bảng)

#### TRƯỚC (6 bảng):
```
Table99521.CoffeeDepartment
Table99522.CoffeePosition
Table99523.CoffeeSalaryGrade
Table99524.CoffeeLeaveType
Table99525.CoffeeAllowanceType
Table99526.CoffeeDeductionType
```

#### SAU (3 bảng):

**1. Table99521.CoffeeMasterData** (MERGE Department + Position + Salary Grade)
```al
table 99521 "Coffee Master Data"
{
    fields
    {
        field(1; "Entry Type"; Option)
        {
            // Department, Position, SalaryGrade
            OptionMembers = Department,Position,SalaryGrade;
        }
        
        field(2; "Code"; Code[20]) { }
        field(3; "Name"; Text[100]) { }
        field(4; "Parent Code"; Code[20]) 
        {
            // Department → null
            // Position → Department Code
            // SalaryGrade → Position Code
        }
        
        // Department specific
        field(10; "Manager Code"; Code[20]) { }
        
        // Position specific
        field(20; "Job Level"; Integer) { }
        field(21; "Min Salary"; Decimal) { }
        field(22; "Max Salary"; Decimal) { }
        
        // Salary Grade specific
        field(30; "Base Salary"; Decimal) { }
        field(31; "Overtime Multiplier"; Decimal) { }
        field(32; "Holiday Multiplier"; Decimal) { }
        field(33; "Night Shift Multiplier"; Decimal) { }
        
        // Common
        field(100; "Is Active"; Boolean) { }
        field(101; "Effective Date"; Date) { }
        field(102; "End Date"; Date) { }
    }
}
```

**2. Table99524.CoffeeLeaveType** (GIỮ NGUYÊN)

**3. Table99525.CoffeeCompensationType** (MERGE Allowance + Deduction)
```al
table 99525 "Coffee Compensation Type"
{
    fields
    {
        field(1; "Type Category"; Option)
        {
            // Allowance, Deduction
            OptionMembers = Allowance,Deduction;
        }
        
        field(2; "Type Code"; Code[20]) { }
        field(3; "Type Name"; Text[100]) { }
        
        field(10; "Calculation Method"; Option)
        {
            OptionMembers = "Fixed Amount","Percent of Salary","Per Working Day","Per Attendance","Progressive Tax";
        }
        
        field(11; "Default Amount"; Decimal) { }
        field(12; "Default Percentage"; Decimal) { }
        
        field(20; "Is Taxable"; Boolean) { }
        field(21; "Is Insurance Subject"; Boolean) { }
        field(22; "Auto Apply to Payroll"; Boolean) { }
        
        // For Deduction only
        field(30; "Employer Rate"; Decimal) { }
        field(31; "Employee Rate"; Decimal) { }
    }
}
```

**LỢI ÍCH:**
- Giảm 6 → 3 bảng (50%)
- Dễ quản lý master data từ 1 page
- Vẫn giữ đầy đủ thông tin

---

### ✅ NHÓM 2: EMPLOYEE & HR (6→2 bảng)

#### TRƯỚC (6 bảng):
```
Table99502.CoffeeEmployee (CORE - GIỮ)
Table99530.CoffeeEmployeeAssignment
Table99531.CoffeeEmployeeDependent
Table99532.CoffeeEmployeeCertificate
Table99533.CoffeeContractHistory
Table99534.CoffeeSalaryHistory
```

#### SAU (2 bảng):

**1. Table99502.CoffeeEmployee** (GIỮ NGUYÊN + MỞ RỘNG)
```al
// Thêm fields để lưu thông tin mở rộng
field(500; "Dependents JSON"; Text[2000])
{
    // JSON array: [
    //   {name: "Nguyễn Văn A", relation: "Spouse", dob: "1990-01-01", taxDependent: true},
    //   {name: "Nguyễn Văn B", relation: "Child", dob: "2015-05-05", taxDependent: true}
    // ]
}

field(501; "Certificates JSON"; Text[2000])
{
    // JSON array: [
    //   {type: "Education", name: "Bachelor", issueDate: "2015-06-01", expiryDate: null},
    //   {type: "Professional", name: "CPA", issueDate: "2018-03-15", expiryDate: "2025-03-15"}
    // ]
}
```

**2. Table99530.CoffeeEmployeeHistory** (MERGE Assignment + Contract + Salary History)
```al
table 99530 "Coffee Employee History"
{
    fields
    {
        field(1; "Entry No."; Integer) { AutoIncrement = true; }
        field(2; "Employee Code"; Code[20]) { }
        
        field(10; "History Type"; Option)
        {
            OptionMembers = Assignment,Contract,Salary,Position,Department;
        }
        
        field(20; "Change Date"; Date) { }
        field(21; "Effective From"; Date) { }
        field(22; "Effective To"; Date) { }
        
        // Assignment
        field(30; "From Store Code"; Code[20]) { }
        field(31; "To Store Code"; Code[20]) { }
        field(32; "Branch Employee Code"; Code[20]) { }
        
        // Contract
        field(40; "Contract Type"; Option) { }
        field(41; "Contract Number"; Code[20]) { }
        
        // Salary
        field(50; "Old Salary"; Decimal) { }
        field(51; "New Salary"; Decimal) { }
        field(52; "Old Grade"; Code[20]) { }
        field(53; "New Grade"; Code[20]) { }
        field(54; "Change Reason"; Text[250]) { }
        
        // Common
        field(100; "Old Value"; Text[250]) { }
        field(101; "New Value"; Text[250]) { }
        field(102; "Approved By"; Code[50]) { }
        field(103; "Approval Date"; DateTime) { }
    }
}
```

**LỢI ÍCH:**
- Giảm 6 → 2 bảng (67%)
- Lịch sử tập trung một chỗ
- JSON cho data linh hoạt, ít query

---

### ✅ NHÓM 3: SHIFT & ATTENDANCE (7→3 bảng)

#### TRƯỚC (7 bảng):
```
Table99503.CoffeeWorkShift (GIỮ)
Table99504.CoffeeEmployeeShift (GIỮ)
Table99540.CoffeeWorkSchedule (XÓA - merge vào Employee Shift)
Table99541.CoffeeAttendanceDay (GIỮ - CORE)
Table99542.CoffeeAttendanceLog (GIỮ - CORE)
Table99543.CoffeeOvertimeRequest (XÓA - merge vào Attendance Day)
Table99505.CoffeeAttendance (XÓA - duplicate với Attendance Day/Log)
```

#### SAU (3 bảng):

**1. Table99503.CoffeeWorkShift** (GIỮ NGUYÊN)

**2. Table99504.CoffeeEmployeeShift** (MỞ RỘNG - merge Work Schedule)
```al
table 99504 "Coffee Employee Shift"
{
    // Existing fields...
    
    // Add schedule status
    field(100; "Schedule Status"; Option)
    {
        OptionMembers = Draft,Published,Confirmed,Modified,Cancelled;
    }
    
    field(101; "Published Date"; DateTime) { }
    field(102; "Is Overtime"; Boolean) { }
    field(103; "Is Holiday"; Boolean) { }
    field(104; "Substitute Employee"; Code[20]) { }
}
```

**3. Table99541.CoffeeAttendanceDay** (MỞ RỘNG - merge Overtime Request)
```al
table 99541 "Coffee Attendance Day"
{
    // Existing fields...
    
    // Add overtime request fields
    field(200; "Overtime Requested"; Boolean) { }
    field(201; "Overtime Hours Requested"; Decimal) { }
    field(202; "Overtime Hours Approved"; Decimal) { }
    field(203; "Overtime Status"; Option)
    {
        OptionMembers = " ",Submitted,Approved,Rejected;
    }
    field(204; "Overtime Reason"; Text[250]) { }
    field(205; "Overtime Rate"; Decimal) { }
}
```

**XÓA:**
- Table99540.CoffeeWorkSchedule
- Table99543.CoffeeOvertimeRequest
- Table99505.CoffeeAttendance (duplicate)
- Table99542.CoffeeAttendanceLog (GIỮ - cần cho chi tiết check in/out)

**LỢI ÍCH:**
- Giảm 7 → 4 bảng (43%) → Chỉnh lại: 4 bảng (Work Shift, Employee Shift, Attendance Day, Attendance Log)
- Tất cả thông tin attendance ở Attendance Day
- Không cần bảng trung gian

---

### ✅ NHÓM 4: LEAVE (2→1 bảng)

#### TRƯỚC (2 bảng):
```
Table99506.CoffeeLeaveRequest (GIỮ - CORE)
Table99550.CoffeeEmployeeLeaveBalance (XÓA - tính FlowField)
```

#### SAU (1 bảng):

**1. Table99506.CoffeeLeaveRequest** (MỞ RỘNG)
```al
table 99506 "Coffee Leave Request"
{
    // Existing fields...
    
    // Add balance calculation fields (FlowFields)
    field(200; "Current Balance"; Decimal)
    {
        FieldClass = FlowField;
        CalcFormula = sum("Coffee Leave Request"."Days Taken" 
                         where("Employee Code" = field("Employee Code"),
                               "Leave Type" = field("Leave Type"),
                               "Leave Year" = field("Leave Year"),
                               Status = const(Approved)));
    }
    
    field(201; "Leave Year"; Integer) { }
    field(202; "Annual Entitlement"; Decimal) { }
}
```

**Tính Balance:**
- Dùng FlowField để tính động
- Không cần bảng riêng
- Function `GetLeaveBalance(EmployeeCode, LeaveType, Year): Decimal`

**LỢI ÍCH:**
- Giảm 2 → 1 bảng (50%)
- Balance tính real-time từ Leave Request
- Không lo sync data

---

### ✅ NHÓM 5: COMPENSATION (2→0 bảng - MERGE VÀO PAYROLL)

#### TRƯỚC (2 bảng):
```
Table99551.CoffeeEmployeeAllowance (XÓA)
Table99552.CoffeeEmployeeBenefit (XÓA)
```

#### SAU (0 bảng - merge vào Payroll Detail):

**Lý do:**
- Allowance và Benefit cuối cùng cũng vào Payroll
- Không cần lưu riêng, lưu trực tiếp trong Payroll Detail
- Employee có allowance gì thì add line type = "Allowance" vào Payroll Detail

**Cách thay thế:**
```al
// Trong Payroll Detail
field(10; "Line Type"; Option)
{
    OptionMembers = "Regular Pay","Overtime Pay","Allowance","Benefit","Bonus","Deduction","Tax","Insurance";
}

field(11; "Component Code"; Code[20])
{
    // Link to Coffee Compensation Type
}

field(12; "Is Recurring"; Boolean)
{
    // Allowance/Benefit cố định hàng tháng
}
```

**LỢI ÍCH:**
- Giảm 2 bảng
- Đơn giản hóa payroll calculation
- Tất cả compensation ở một chỗ

---

### ✅ NHÓM 6: PAYROLL (4→3 bảng)

#### TRƯỚC (4 bảng):
```
Table99560.CoffeePayrollPeriod (GIỮ)
Table99561.CoffeePayrollHeader (GIỮ)
Table99562.CoffeePayrollDetail (GIỮ + MỞ RỘNG)
Table99563.CoffeePenaltyRecord (XÓA - merge vào Payroll Detail)
```

#### SAU (3 bảng):

**1. Table99560.CoffeePayrollPeriod** (GIỮ NGUYÊN)
**2. Table99561.CoffeePayrollHeader** (GIỮ NGUYÊN)
**3. Table99562.CoffeePayrollDetail** (MỞ RỘNG)

```al
table 99562 "Coffee Payroll Detail"
{
    field(10; "Line Type"; Option)
    {
        OptionMembers = "Regular Pay","Overtime","Allowance","Benefit","Bonus","Penalty","Deduction","Tax","Insurance";
        // Add "Penalty" and "Bonus"
    }
    
    field(30; "Penalty Category"; Option)
    {
        OptionMembers = " ",Attendance,Performance,Discipline,Safety,"Customer Service";
    }
    
    field(31; "Severity Level"; Option)
    {
        OptionMembers = " ",Low,Medium,High,Critical;
    }
}
```

**LỢI ÍCH:**
- Giảm 4 → 3 bảng (25%)
- Penalty/Bonus là dòng trong Payroll Detail
- Không cần bảng riêng

---

### ✅ NHÓM 7: SYSTEM (5→3 bảng)

#### TRƯỚC (5 bảng):
```
Table99508.CoffeeUserAccount (GIỮ)
Table99509.CoffeeSystemAuditLog (GIỮ)
Table99520.CoffeeSystemSetting (GIỮ)
Table99514.CoffeeProfileChangeRequest (GIỮ - quan trọng)
Table99510.CoffeePerformanceMetrics (XÓA - merge vào Employee)
```

#### SAU (4 bảng):

**GIỮ:**
- Table99508.CoffeeUserAccount
- Table99509.CoffeeSystemAuditLog
- Table99520.CoffeeSystemSetting
- Table99514.CoffeeProfileChangeRequest

**XÓA:**
- Table99510.CoffeePerformanceMetrics

**Thay thế Performance:**
```al
// Trong Coffee Employee, thêm field
field(600; "Performance Metrics JSON"; Text[2000])
{
    // JSON: {
    //   "attendanceScore": 95,
    //   "customerServiceScore": 88,
    //   "salesTarget": 100000,
    //   "salesActual": 95000,
    //   "lastEvaluationDate": "2025-10-01"
    // }
}

field(601; "Last Performance Score"; Decimal) { }
field(602; "Performance Rating"; Option)
{
    OptionMembers = Poor,Fair,Good,VeryGood,Excellent;
}
```

**LỢI ÍCH:**
- Performance metrics không cần bảng riêng
- Lưu JSON cho flexibility
- Tính toán on-demand

---

### ✅ NHÓM 8: BRANCH (1→1 bảng)

#### GIỮ NGUYÊN:
```
Table99501.CoffeeStore (GIỮ - CORE)
```

---

## 📊 TỔNG KẾT RÚT GỌN

### So Sánh Trước/Sau:

| Nhóm | Trước | Sau | Giảm | Ghi Chú |
|------|-------|-----|------|---------|
| **Master Data** | 6 | 3 | -3 | Merge Department/Position/Grade + Allowance/Deduction |
| **Employee & HR** | 6 | 2 | -4 | Merge history tables, dùng JSON |
| **Shift & Attendance** | 7 | 4 | -3 | Merge schedule, overtime vào Attendance Day |
| **Leave** | 2 | 1 | -1 | Balance tính FlowField |
| **Compensation** | 2 | 0 | -2 | Merge vào Payroll Detail |
| **Payroll** | 4 | 3 | -1 | Merge Penalty/Bonus vào Detail |
| **System** | 5 | 4 | -1 | Performance dùng JSON |
| **Branch** | 1 | 1 | 0 | Giữ nguyên |
| **TỔNG** | **43** | **20** | **-23** | **Giảm 53%** |

---

## 🎯 20 BẢNG CỐT LÕI (FINAL)

### 1. CORE ENTITIES (5 bảng)
1. **Table99501.CoffeeStore** - Cửa hàng
2. **Table99502.CoffeeEmployee** - Nhân viên (+ JSON: dependents, certificates, performance)
3. **Table99503.CoffeeWorkShift** - Ca làm việc
4. **Table99504.CoffeeEmployeeShift** - Phân ca (+ schedule, substitute)
5. **Table99530.CoffeeEmployeeHistory** - Lịch sử (assignment, contract, salary)

### 2. MASTER DATA (3 bảng)
6. **Table99521.CoffeeMasterData** - Master data tổng hợp (department, position, salary grade)
7. **Table99524.CoffeeLeaveType** - Loại nghỉ phép
8. **Table99525.CoffeeCompensationType** - Phụ cấp & khấu trừ

### 3. ATTENDANCE (2 bảng)
9. **Table99541.CoffeeAttendanceDay** - Chấm công ngày (+ overtime request)
10. **Table99542.CoffeeAttendanceLog** - Log check in/out chi tiết

### 4. LEAVE (1 bảng)
11. **Table99506.CoffeeLeaveRequest** - Đơn nghỉ phép (+ FlowField balance)

### 5. PAYROLL (3 bảng)
12. **Table99560.CoffeePayrollPeriod** - Kỳ lương
13. **Table99561.CoffeePayrollHeader** - Bảng lương
14. **Table99562.CoffeePayrollDetail** - Chi tiết lương (+ allowance, benefit, penalty, bonus)

### 6. SYSTEM & SECURITY (4 bảng)
15. **Table99508.CoffeeUserAccount** - Tài khoản
16. **Table99509.CoffeeSystemAuditLog** - Nhật ký hệ thống
17. **Table99520.CoffeeSystemSetting** - Cấu hình
18. **Table99514.CoffeeProfileChangeRequest** - Yêu cầu thay đổi thông tin

---

## ✅ CHỨC NĂNG GIỮ NGUYÊN 100%

### ✅ Quản Lý Cửa Hàng
- Thông tin cửa hàng ✓
- GPS & bán kính chấm công ✓
- Manager assignment ✓

### ✅ Quản Lý Nhân Sự
- Hồ sơ đầy đủ ✓
- Người phụ thuộc (JSON) ✓
- Chứng chỉ (JSON) ✓
- Lịch sử điều chuyển ✓
- Lịch sử hợp đồng ✓
- Lịch sử lương ✓

### ✅ Phân Quyền & Tài Khoản
- ADMIN/MANAGER/STAFF ✓
- Workflow phê duyệt ✓
- Profile change request ✓

### ✅ Ca Làm Việc
- Định nghĩa ca ✓
- Phân công ca ✓
- Lịch làm việc ✓
- Nhân viên thay thế ✓

### ✅ Chấm Công
- Check in/out GPS + Face ID ✓
- Attendance Day tổng hợp ✓
- Attendance Log chi tiết ✓
- Late/Early detection ✓
- Overtime request ✓
- Exception approval ✓

### ✅ Nghỉ Phép
- Đơn xin nghỉ ✓
- Workflow approval ✓
- Leave balance (FlowField) ✓
- Các loại nghỉ phép ✓

### ✅ Lương & Thưởng
- Tính lương tự động ✓
- Phụ cấp (trong Payroll Detail) ✓
- Khấu trừ (thuế, BHXH) ✓
- Thưởng/Phạt (trong Payroll Detail) ✓
- Phiếu lương chi tiết ✓

### ✅ Hiệu Suất
- Performance metrics (JSON trong Employee) ✓
- Đánh giá định kỳ ✓
- KPI tracking ✓

### ✅ Hệ Thống
- Audit log ✓
- System settings ✓
- Security ✓

---

## 💡 LỢI ÍCH CỦA PHƯƠNG ÁN RÚT GỌN

### 1. Hiệu Suất
- ✅ Ít table → ít join → query nhanh hơn
- ✅ Ít index → update/insert nhanh hơn
- ✅ Ít foreign key constraint → less overhead

### 2. Quản Lý
- ✅ Đơn giản hơn trong backup/restore
- ✅ Dễ hiểu cấu trúc database
- ✅ Dễ training cho dev mới

### 3. Development
- ✅ Ít page cần tạo
- ✅ Ít codeunit cần viết
- ✅ Code gọn gàng hơn

### 4. Maintenance
- ✅ Ít schema changes
- ✅ Dễ migration/upgrade
- ✅ Ít bug potential

### 5. Flexibility
- ✅ JSON field cho data động
- ✅ Dễ thêm field mới
- ✅ Không cần alter schema thường xuyên

---

## ⚠️ LƯU Ý KHI DÙNG JSON

### Ưu Điểm JSON:
- ✅ Linh hoạt, dễ mở rộng
- ✅ Không cần alter table
- ✅ Phù hợp với data ít query

### Nhược Điểm JSON:
- ❌ Không index được (trong AL)
- ❌ Không query trực tiếp bằng SQL
- ❌ Cần parse trong code

### Khi Nào Dùng JSON:
- ✅ Data ít thay đổi (Dependents, Certificates)
- ✅ Data không cần search (Performance Metrics)
- ✅ Data chỉ hiển thị, không filter
- ✅ Data có cấu trúc linh hoạt

### Khi Nào KHÔNG Dùng JSON:
- ❌ Data cần search/filter thường xuyên
- ❌ Data cần report/aggregate
- ❌ Data có validation phức tạp
- ❌ Data cần foreign key

---

## 🚀 KẾ HOẠCH TRIỂN KHAI

### Phase 1: Backup & Test (1 ngày)
```powershell
# 1. Backup database hiện tại
# 2. Tạo test environment
# 3. Chạy migration script
# 4. Test toàn bộ chức năng
```

### Phase 2: Migration (2-3 ngày)

**Bước 1: Tạo bảng mới**
- CoffeeMasterData
- CoffeeCompensationType
- CoffeeEmployeeHistory

**Bước 2: Migrate data**
```al
// VD: Migrate Department → MasterData
foreach Department in CoffeeDepartment do begin
    MasterData.Init();
    MasterData."Entry Type" := MasterData."Entry Type"::Department;
    MasterData.Code := Department."Department Code";
    MasterData.Name := Department."Department Name";
    MasterData."Manager Code" := Department."Manager Code";
    MasterData.Insert();
end;
```

**Bước 3: Update foreign keys**
```al
// Employee.Department Code vẫn giữ nguyên
// Chỉ cần update TableRelation
TableRelation = "Coffee Master Data".Code 
                where("Entry Type" = const(Department));
```

**Bước 4: Migrate JSON fields**
```al
// Migrate Dependents
foreach Dependent in CoffeeEmployeeDependent do begin
    Employee.Get(Dependent."Employee Code");
    DependentsArray := ParseJSON(Employee."Dependents JSON");
    AddToArray(DependentsArray, Dependent);
    Employee."Dependents JSON" := SerializeJSON(DependentsArray);
    Employee.Modify();
end;
```

**Bước 5: Update pages**
- Update list pages để dùng bảng mới
- Update card pages với JSON editor
- Test UI

**Bước 6: Xóa bảng cũ**
- Chỉ sau khi verify 100% OK
- Giữ backup ít nhất 30 ngày

### Phase 3: Testing & Validation (2 ngày)
- Unit test từng chức năng
- Integration test workflow
- Performance test
- UAT với users

---

## 📝 SO SÁNH CODE MẪU

### TRƯỚC (6 bảng Master Data):
```al
// Phải query 6 bảng
Department.Get(DeptCode);
Position.Get(PosCode);
SalaryGrade.Get(GradeCode);
LeaveType.Get(LeaveTypeCode);
AllowanceType.Get(AllowanceCode);
DeductionType.Get(DeductCode);
```

### SAU (3 bảng):
```al
// Chỉ cần query 3 bảng
MasterData.Get(MasterData."Entry Type"::Department, DeptCode);
MasterData.Get(MasterData."Entry Type"::Position, PosCode);
CompensationType.Get(CompensationType."Type Category"::Allowance, AllowanceCode);
```

### TRƯỚC (Lấy dependents từ bảng):
```al
Dependent.SetRange("Employee Code", Employee."Employee Code");
if Dependent.FindSet() then
    repeat
        // Process each dependent
    until Dependent.Next() = 0;
```

### SAU (Lấy dependents từ JSON):
```al
DependentsArray := ParseJSON(Employee."Dependents JSON");
foreach Dependent in DependentsArray do begin
    // Process each dependent
end;
```

---

## ✅ KẾT LUẬN

### Khuyến Nghị:
**CHỌN PHƯƠNG ÁN RÚT GỌN 20 BẢNG**

**Lý do:**
1. ✅ Giảm 53% số lượng bảng (43 → 20)
2. ✅ Giữ 100% chức năng nghiệp vụ
3. ✅ Tăng hiệu suất query và maintenance
4. ✅ Code đơn giản, dễ hiểu hơn
5. ✅ Dễ scale và mở rộng sau này

**Không khuyến nghị:**
- ❌ Rút gọn quá mức (< 15 bảng) → mất tính rõ ràng
- ❌ Dùng JSON cho tất cả → khó query
- ❌ Merge quá nhiều vào 1 bảng → bảng quá phức tạp

### Next Steps:
1. Review phương án này với team
2. Quyết định có triển khai không
3. Nếu OK → Tôi sẽ tạo migration scripts
4. Test kỹ trước khi deploy production

---

**Bạn muốn tôi triển khai phương án này không?** 🚀

Nếu đồng ý, tôi sẽ:
1. Tạo các bảng mới (MasterData, CompensationType, EmployeeHistory)
2. Viết migration scripts
3. Update các bảng hiện có với JSON fields
4. Tạo helper functions để parse JSON
5. Update documentation

Hãy cho tôi biết ý kiến của bạn! 😊
