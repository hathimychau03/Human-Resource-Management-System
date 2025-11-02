# CẤU TRÚC NGHIỆP VỤ HỆ THỐNG QUẢN LÝ NHÂN SỰ COFFEE SHOP

## Tóm Tắt Các Thay Đổi

Hệ thống đã được cải tiến toàn diện theo yêu cầu nghiệp vụ, bao gồm:
- ✅ 20+ bảng mới được tạo
- ✅ Các bảng hiện có được mở rộng và tối ưu
- ✅ Cấu trúc database hoàn chỉnh cho tất cả module nghiệp vụ

---

## 1. QUẢN TRỊ HỆ THỐNG

### Tables Mới
- **Table 99520: Coffee System Setting**
  - Quản lý tất cả tham số vận hành hệ thống
  - Phân loại theo category: General, Attendance, Payroll, Leave, Notification, Security, Integration
  - Hỗ trợ nhiều kiểu dữ liệu: Text, Number, Boolean, Date, Time, DateTime
  - Có giá trị mặc định và khóa chỉnh sửa cho setting hệ thống

### Tables Hiện Có (Đã Có)
- **Table 99509: Coffee System Audit Log**
  - Theo dõi mọi thao tác: Login, Logout, Create, Update, Delete, View, Export, Import
  - Lưu thông tin thiết bị, IP, session, browser
  - Phân cấp rủi ro: Low, Medium, High, Critical
  - Lưu old value và new value khi update

- **Table 99508: Coffee User Account** (Đã Cập Nhật)
  - ✅ **Role đã thay đổi**: STAFF, MANAGER, ADMIN (thay vì Employee/Manager/Admin/SuperAdmin)
  - Quản lý đăng nhập, mật khẩu hash với salt
  - Failed login tracking và auto lock account
  - Two-factor authentication support
  - Multi-platform support: Web, iOS, Android, Windows

---

## 2. DANH MỤC & CẤU HÌNH

### Tables Mới
- **Table 99521: Coffee Department**
  - Khai báo phòng ban
  - Hỗ trợ phân cấp (parent department)
  - Manager cho từng phòng ban

- **Table 99522: Coffee Position**
  - Chức danh/vị trí công việc
  - Liên kết với phòng ban
  - Job level và salary range (min/max)

- **Table 99523: Coffee Salary Grade**
  - Bậc lương chi tiết cho từng position
  - Base salary, min/max range
  - Các hệ số: Overtime (1.5x), Holiday (2.0x), Night Shift (1.3x)
  - Effective date và end date

- **Table 99524: Coffee Leave Type**
  - Loại nghỉ phép (Annual, Sick, Personal, Maternity, Paternity, Emergency, Unpaid)
  - Quy tắc tích lũy: Annually, Monthly, Per Working Day
  - Annual entitlement, max carry forward
  - Yêu cầu giấy chứng nhận y tế
  - Min notice days, allow half day

- **Table 99525: Coffee Allowance Type**
  - Loại phụ cấp: Transportation, Housing, Meal, Phone, Position, Skill, Area, Special
  - Calculation method: Fixed Amount, Percent of Salary, Per Working Day, Per Attendance
  - Taxable và insurance subject flags
  - Auto apply to payroll option

- **Table 99526: Coffee Deduction Type**
  - Loại khấu trừ: Tax, Social Insurance, Health Insurance, Unemployment Insurance, Loan, Advance, Penalty
  - Calculation method: Fixed Amount, Percent of Gross, Percent of Base, Progressive Tax
  - Employer và employee contribution rates
  - Min/Max amount constraints

---

## 3. NHÂN SỰ & ĐIỀU CHUYỂN

### Tables Hiện Có (Đã Cập Nhật)
- **Table 99502: Coffee Employee** (Mở Rộng)
  - ✅ Thêm: Position Code, Department Code, Salary Grade Code (liên kết tables mới)
  - ✅ Thêm: Health Insurance Number, Passport Number, Nationality
  - ✅ Thêm: Marital Status, Number of Dependents
  - ✅ Thêm: Tax Reduction Amount
  - ✅ Thêm: Bank Branch, Bank Account Holder Name
  - ✅ Thêm: Probation End Date, Contract End Date
  - ✅ Thêm: Termination Date, Termination Reason

### Tables Mới
- **Table 99530: Coffee Employee Assignment**
  - Ghi nhận mọi lần điều chuyển nhân sự
  - Branch Employee Code (mã riêng cho từng chi nhánh)
  - Assignment type: Initial, Transfer, Promotion, Demotion, Temporary
  - Effective from/to dates
  - Approval workflow

- **Table 99531: Coffee Employee Dependent**
  - Thông tin người phụ thuộc
  - Tax dependent và insurance dependent flags
  - Relationship: Spouse, Child, Parent, Sibling, Other

- **Table 99532: Coffee Employee Certificate**
  - Chứng chỉ: Education, Professional, Language, Skill, Training, Safety
  - Issue date, expiry date, auto detect expired
  - Verification status: Pending, Verified, Rejected
  - Document attachment path

- **Table 99533: Coffee Contract History**
  - Lịch sử hợp đồng lao động
  - Contract type: Full-time, Part-time, Contract, Intern, Probation, Seasonal
  - Probation period, notice period
  - Contract status: Active, Completed, Terminated, Renewed, Cancelled
  - Termination reason
  - Signed by employee/employer flags

- **Table 99534: Coffee Salary History**
  - Lịch sử tăng/giảm lương
  - Change type: Initial, Increment, Promotion, Adjustment, Demotion, Grade Change
  - Old và new salary grade
  - Auto calculate difference và percentage change
  - Approval workflow

---

## 4. CHI NHÁNH (BRANCH)

### Tables Hiện Có (Đã Cập Nhật)
- **Table 99501: Coffee Store** (Mở Rộng)
  - ✅ Thêm: Employee Code Prefix (prefix mã nhân viên theo chi nhánh)
  - ✅ Thêm: Last Employee Sequence (counter tự động tăng)
  - ✅ Thêm: Is Headquarters flag
  - ✅ Thêm: Region, Area Code
  - ✅ Thêm: Modified Date, Modified By
  - ✅ Trigger: Auto set Created/Modified Date and User

**Cách hoạt động**:
- Mỗi chi nhánh có prefix riêng (VD: HN, HCM, DN)
- Sequence tự động tăng cho mỗi chi nhánh
- Khi nhân viên chuyển chi nhánh → sinh mã mới → lưu trong Employee Assignment

---

## 5. LỊCH LÀM VIỆC & CHẤM CÔNG

### Tables Hiện Có
- **Table 99503: Coffee Work Shift** (Giữ Nguyên)
  - Định nghĩa ca làm việc template
  - Start/end time, break time
  - Ngày trong tuần áp dụng

- **Table 99504: Coffee Employee Shift** (Giữ Nguyên)
  - Gán nhân viên vào ca làm việc cụ thể

### Tables Mới
- **Table 99540: Coffee Work Schedule**
  - Lịch làm việc chi tiết theo ngày
  - Link đến Assignment Entry
  - Schedule status: Draft, Published, Confirmed, Modified, Cancelled
  - Is Overtime, Is Holiday flags
  - Substitute employee support
  - Published by/date tracking

- **Table 99541: Coffee Attendance Day** (Tổng Hợp Ngày)
  - Tổng hợp chấm công mỗi ngày cho từng nhân viên
  - Check in/out time, break time
  - Late minutes, early leave minutes, break overtime
  - Total work hours = Regular + Overtime + Night shift
  - Attendance status: Present, Absent, Late, Early Leave, On Leave, Holiday, Weekend
  - Exception type: Late, Early Leave, Missed Check In/Out, Location Violation
  - Exception approval workflow
  - Processed for payroll flag

- **Table 99542: Coffee Attendance Log** (Chi Tiết Log)
  - Mọi log check in/out/break chi tiết
  - Link đến Attendance Day Entry
  - GPS coordinates, accuracy, distance from branch
  - Device info, IP address, app version
  - Photo attachment
  - Verification status và score
  - Manual entry support
  - Sync status: Pending, Synced, Failed

- **Table 99543: Coffee Overtime Request**
  - Yêu cầu làm thêm giờ
  - Overtime type: Weekday, Weekend, Holiday, Night Shift
  - Rate multiplier (1.5x, 2.0x, etc.)
  - Requested vs Approved vs Actual hours
  - Status: Draft, Submitted, Approved, Rejected, Completed, Cancelled
  - Link đến Attendance Day Entry
  - Processed for payroll flag

**Flow Chấm Công**:
1. Employee check in → tạo Attendance Log
2. Employee check out → tạo Attendance Log
3. Cuối ngày → tổng hợp tạo Attendance Day từ các Logs
4. Tính toán late minutes, early leave, overtime
5. Manager approve exceptions
6. Process vào Payroll

---

## 6. NGHỈ PHÉP & PHÚC LỢI

### Tables Hiện Có (Đã Cập Nhật)
- **Table 99506: Coffee Leave Request** (Mở Rộng)
  - ✅ Thêm: Leave Type Code (link đến Coffee Leave Type)
  - Giữ nguyên các tính năng: half day, substitute, medical certificate, approval workflow

### Tables Mới
- **Table 99550: Coffee Employee Leave Balance**
  - Tồn nghỉ phép theo từng loại, theo năm
  - Opening balance, annual entitlement, carried forward
  - Accrued to date (tích lũy dần theo tháng/ngày)
  - Taken, pending approval, available balance
  - Manual adjustment với reason
  - Expiry date cho carried forward
  - Auto calculate available balance

- **Table 99551: Coffee Employee Allowance**
  - Phụ cấp riêng cho từng nhân viên
  - Link đến Allowance Type Code
  - Amount hoặc percentage
  - Effective from/to dates
  - Status: Draft, Active, Suspended, Expired
  - Auto apply to payroll flag
  - Approval workflow

- **Table 99552: Coffee Employee Benefit**
  - Phúc lợi đặc thù: Maternity Support, Phone, Meal, Transportation, Housing, Education, Medical
  - Frequency: One Time, Daily, Weekly, Monthly, Quarterly, Annually
  - Total disbursed tracking
  - Next disbursement date
  - Approval workflow

**Flow Nghỉ Phép**:
1. Mỗi năm auto reset balance (event ev_reset_leave_balance)
2. Employee tạo Leave Request
3. System check Available Balance
4. Manager approve/reject
5. Approved → trừ vào Taken trong Leave Balance
6. Hàng tháng accrual tự động cập nhật

---

## 7. TIỀN LƯƠNG (PAYROLL)

### Tables Hiện Có (Đã Thay Thế)
- **Table 99507: Coffee Payroll** → DEPRECATED, thay bằng cấu trúc mới

### Tables Mới
- **Table 99560: Coffee Payroll Period**
  - Kỳ lương: Year, Month, Period Code
  - Period start/end date, payment date
  - Status: Open, Calculating, Review, Approved, Paid, Closed
  - Total employees, gross pay, deductions, net pay
  - Calculation/approval/closed tracking với user và datetime

- **Table 99561: Coffee Payroll Header**
  - Bảng lương tổng hợp cho từng nhân viên mỗi kỳ
  - Link đến Period Code và Employee Code
  - Working days, regular/overtime/holiday/night hours
  - Regular pay, overtime pay, holiday pay, night shift pay
  - Total allowances, total bonuses
  - **Gross Pay** = tổng thu nhập
  - Income tax
  - Insurance (employee + employer contribution):
    - Social Insurance
    - Health Insurance
    - Unemployment Insurance
  - Other deductions
  - **Total Deductions**
  - **Net Pay** = Gross - Deductions
  - Payment method: Bank Transfer, Cash, Check
  - Bank account info
  - Payment status: Pending, Approved, Paid, Failed
  - Payment reference

- **Table 99562: Coffee Payroll Detail**
  - Chi tiết từng thành phần lương
  - Link đến Payroll Header Entry
  - Line type: Earning, Allowance, Bonus, Deduction, Insurance, Tax
  - Component code và name
  - Calculation base, rate/percentage, quantity
  - Amount
  - Is taxable, is subject to insurance flags
  - Source document type: Attendance, Overtime, Allowance, Benefit, Penalty, Bonus
  - Source entry no. (link về entry gốc)

- **Table 99563: Coffee Penalty Record**
  - Ghi nhận vi phạm và thưởng
  - Record type: Penalty, Bonus
  - Category: Attendance, Performance, Discipline, Safety, Customer Service, Sales, Quality
  - Amount (tiền phạt/thưởng)
  - Severity level: Low, Medium, High, Critical
  - Status: Draft, Submitted, Approved, Rejected, Applied, Cancelled
  - Apply to payroll period
  - Applied to payroll flag (đã tính vào lương)
  - Employee acknowledgement
  - Attachment path

**Flow Tính Lương**:
1. Mở Payroll Period (Status = Open)
2. Thu thập dữ liệu:
   - Attendance Day → regular/overtime/night hours
   - Overtime Request → approved overtime
   - Employee Allowance → phụ cấp
   - Employee Benefit → phúc lợi
   - Penalty Record → phạt/thưởng
3. Tính toán (Status = Calculating):
   - Tạo Payroll Header cho mỗi nhân viên
   - Tạo Payroll Detail cho từng thành phần
   - Calculate gross pay
   - Calculate deductions (tax, insurance)
   - Calculate net pay
4. Review (Status = Review)
5. Approve (Status = Approved)
6. Payment (Status = Paid)
7. Close period (Status = Closed)

---

## 8. CẤU TRÚC FILE

### Các File Mới Đã Tạo
```
src/Tables/
├── Table99520.CoffeeSystemSetting.al          ✅ Tham số hệ thống
├── Table99521.CoffeeDepartment.al             ✅ Phòng ban
├── Table99522.CoffeePosition.al               ✅ Chức danh
├── Table99523.CoffeeSalaryGrade.al            ✅ Bậc lương
├── Table99524.CoffeeLeaveType.al              ✅ Loại nghỉ phép
├── Table99525.CoffeeAllowanceType.al          ✅ Loại phụ cấp
├── Table99526.CoffeeDeductionType.al          ✅ Loại khấu trừ
├── Table99530.CoffeeEmployeeAssignment.al     ✅ Điều chuyển nhân sự
├── Table99531.CoffeeEmployeeDependent.al      ✅ Người phụ thuộc
├── Table99532.CoffeeEmployeeCertificate.al    ✅ Chứng chỉ
├── Table99533.CoffeeContractHistory.al        ✅ Lịch sử hợp đồng
├── Table99534.CoffeeSalaryHistory.al          ✅ Lịch sử lương
├── Table99540.CoffeeWorkSchedule.al           ✅ Lịch làm việc
├── Table99541.CoffeeAttendanceDay.al          ✅ Chấm công (tổng hợp ngày)
├── Table99542.CoffeeAttendanceLog.al          ✅ Chấm công (log chi tiết)
├── Table99543.CoffeeOvertimeRequest.al        ✅ Yêu cầu tăng ca
├── Table99550.CoffeeEmployeeLeaveBalance.al   ✅ Tồn nghỉ phép
├── Table99551.CoffeeEmployeeAllowance.al      ✅ Phụ cấp nhân viên
├── Table99552.CoffeeEmployeeBenefit.al        ✅ Phúc lợi nhân viên
├── Table99560.CoffeePayrollPeriod.al          ✅ Kỳ lương
├── Table99561.CoffeePayrollHeader.al          ✅ Bảng lương (header)
├── Table99562.CoffeePayrollDetail.al          ✅ Bảng lương (detail)
└── Table99563.CoffeePenaltyRecord.al          ✅ Phạt/thưởng
```

### Các File Đã Cập Nhật
```
src/Tables/
├── Table99501.CoffeeStore.al                  ✅ Thêm branch sequence
├── Table99502.CoffeeEmployee.al               ✅ Mở rộng thông tin
├── Table99506.CoffeeLeaveRequest.al           ✅ Thêm Leave Type Code
└── Table99508.CoffeeUserAccount.al            ✅ Thay đổi Role
```

### Các File Giữ Nguyên
```
src/Tables/
├── Table99503.CoffeeWorkShift.al              ✓ OK
├── Table99504.CoffeeEmployeeShift.al          ✓ OK
├── Table99505.CoffeeAttendance.al             ⚠️ CÓ THỂ XÓA (thay bằng Attendance Day/Log)
├── Table99509.CoffeeSystemAuditLog.al         ✓ OK
└── Table99510.CoffeePerformanceMetrics.al     ✓ OK
```

---

## 9. STORED PROCEDURES & EVENTS (Cần Implement)

Các stored procedures được đề cập trong yêu cầu:

1. **sp_assign_branch_employee_code**
   - Input: Employee Code, New Branch Code
   - Logic: 
     - Lấy prefix và sequence từ Coffee Store
     - Tăng Last Employee Sequence
     - Tạo Branch Employee Code = Prefix + Sequence
     - Insert vào Coffee Employee Assignment với Is Current = true
     - Update Is Current = false cho assignment cũ

2. **sp_backfill_branch_employee_codes**
   - Logic:
     - Lấy tất cả employees chưa có assignment
     - Với mỗi employee, gọi sp_assign_branch_employee_code
     - Log vào System Audit Log

3. **ev_reset_leave_balance** (Event/Scheduled Job)
   - Trigger: Hàng năm (1/1 hoặc theo fiscal year)
   - Logic:
     - Với mỗi employee active
     - Với mỗi leave type
     - Tính carried forward (min với max carry forward)
     - Tạo Leave Balance record mới cho năm mới
     - Opening Balance = Carried Forward
     - Annual Entitlement theo Leave Type setting
     - Available Balance = Opening + Annual - Taken - Pending

---

## 10. QUY TRÌNH NGHIỆP VỤ TỔNG HỢP

### 10.1. Onboarding Nhân Viên Mới
1. Tạo Coffee Employee (thông tin cơ bản)
2. Gọi sp_assign_branch_employee_code → tạo Assignment
3. Tạo Coffee Contract History (first contract)
4. Tạo Coffee User Account (STAFF role)
5. Tạo Coffee Employee Leave Balance (init year balances)
6. Tạo Coffee Employee Allowance (nếu có)
7. Log vào System Audit Log

### 10.2. Chuyển Chi Nhánh
1. Employee/Manager submit transfer request
2. Admin approve
3. Gọi sp_assign_branch_employee_code
4. Update Coffee Employee.Store Code
5. Update current Work Schedule
6. Log vào System Audit Log

### 10.3. Tăng Lương/Thăng Chức
1. Tạo Coffee Salary History entry
2. Update Coffee Employee (Basic Salary, Salary Grade Code)
3. Có thể update Coffee Employee Assignment (nếu đổi position)
4. Log vào System Audit Log

### 10.4. Chấm Công Hàng Ngày
1. Employee check in → Attendance Log
2. Employee break start/end → Attendance Log
3. Employee check out → Attendance Log
4. End of day job:
   - Tổng hợp Attendance Logs → Attendance Day
   - Calculate late, early leave, overtime
   - Link đến Work Schedule
   - Detect exceptions
5. Manager review exceptions
6. Approve/reject exceptions

### 10.5. Xin Nghỉ Phép
1. Employee check Coffee Employee Leave Balance
2. Create Coffee Leave Request
3. Submit (Status = Submitted)
4. Manager review
5. Approve:
   - Status = Approved
   - Update Coffee Employee Leave Balance (Taken += days)
6. Reject:
   - Status = Rejected
   - Email/notification to employee

### 10.6. Tính Lương Tháng
1. Create Coffee Payroll Period
2. Status = Calculating
3. Collect data:
   - Coffee Attendance Day (where Processed for Payroll = false)
   - Coffee Overtime Request (approved, not processed)
   - Coffee Employee Allowance (active)
   - Coffee Employee Benefit (active, frequency match)
   - Coffee Penalty Record (approved, not applied)
4. For each employee:
   - Create Coffee Payroll Header
   - Create Coffee Payroll Detail lines
   - Calculate gross pay
   - Calculate deductions (tax, insurance)
   - Calculate net pay
5. Mark source records:
   - Attendance Day.Processed for Payroll = true
   - Overtime Request.Processed for Payroll = true
   - Penalty Record.Applied to Payroll = true
6. Status = Review
7. Manager review and approve → Status = Approved
8. Process payment → Status = Paid
9. Close period → Status = Closed

---

## 11. BEST PRACTICES & NOTES

### Data Integrity
- Tất cả bảng có Created Date/By và Modified Date/By
- Auto-increment primary keys cho transaction tables
- TableRelation cho foreign keys
- InitValue cho default values
- Triggers để auto-calculate fields

### Audit Trail
- Mọi thao tác quan trọng log vào System Audit Log
- User actions, login/logout
- Data changes (old value → new value)
- Approval workflows

### Approval Workflows
- Consistent pattern: Status field (Draft → Submitted → Approved → Rejected)
- Approved By, Approval Date fields
- Rejection Reason field

### Performance
- Indexes on frequently queried fields
- Composite keys for multi-field queries
- Editable = false for calculated fields

### Security
- Role-based access: STAFF, MANAGER, ADMIN
- Audit log với risk level
- Failed login tracking và auto lock

### Flexibility
- Master data tables (Leave Type, Allowance Type, Deduction Type)
- Configurable via System Setting
- Support for multiple branches
- Multi-language ready (Language Code field)

---

## 12. NEXT STEPS (Cần Implement)

1. **Codeunits**
   - PayrollCalculation codeunit
   - LeaveBalanceManagement codeunit
   - AttendanceProcessing codeunit
   - BranchEmployeeCodeManagement codeunit

2. **Pages**
   - List pages cho tất cả master data
   - Card pages cho transactions
   - Role centers cho STAFF/MANAGER/ADMIN
   - Dashboards (HR, Attendance, Payroll)

3. **Reports**
   - Payslip report
   - Attendance summary report
   - Leave balance report
   - Tax declaration report
   - Insurance contribution report

4. **Web Services/APIs**
   - Mobile app APIs (check in/out)
   - Integration APIs

5. **Scheduled Jobs**
   - Daily attendance processing
   - Monthly leave balance accrual
   - Annual leave balance reset
   - Audit log cleanup

---

**HOÀN THÀNH**: Database structure đã được thiết kế đầy đủ theo yêu cầu nghiệp vụ!
