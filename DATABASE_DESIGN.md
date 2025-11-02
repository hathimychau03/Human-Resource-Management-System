# COFFEE SHOP CHAIN HR MANAGEMENT SYSTEM - DATABASE DESIGN

## 🏗️ DATABASE ARCHITECTURE OVERVIEW

### Core Tables Structure

```
Coffee Store (99501)
├── Store Code (PK)
├── Store Name
├── Address, City, Province
├── Manager Code → Coffee Employee
├── GPS Location (Latitude, Longitude)
├── Check-in Radius
└── Operating Hours

Coffee Employee (99502)
├── Employee Code (PK)
├── Personal Information (Name, DOB, Gender, etc.)
├── Contact Information (Phone, Email, Address)
├── Employment Details (Position, Department, Hire Date)
├── Store Code → Coffee Store
├── Contract Type, Salary Information
├── Biometric Data (Face ID, Fingerprint)
└── Status

Coffee Work Shift (99503)
├── Shift Code (PK)
├── Store Code → Coffee Store
├── Shift Name, Times (Start, End, Break)
├── Days of Week (Monday - Sunday)
├── Employee Limits (Min, Max)
├── Overtime & Holiday Rates
└── Status

Coffee Employee Shift (99504)
├── Entry No. (PK)
├── Employee Code → Coffee Employee
├── Shift Code → Coffee Work Shift
├── Work Date
├── Store Code → Coffee Store
├── Planned vs Actual Times
├── Hours Calculation (Regular, Overtime)
├── Late/Early Leave Minutes
└── Assignment Status

Coffee Attendance (99505)
├── Entry No. (PK)
├── Employee Code → Coffee Employee
├── Store Code → Coffee Store
├── Attendance Date/Time
├── Check Method (Mobile, Face ID, etc.)
├── GPS Data & Validation
├── Device Information
├── Verification Status
├── Exception Handling
└── Shift Assignment Link

Coffee Leave Request (99506)
├── Request No. (PK)
├── Employee Code → Coffee Employee
├── Leave Type & Duration
├── Approval Workflow
├── Substitute Assignment
├── Medical Certificate Tracking
└── Balance Management

Coffee Payroll (99507)
├── Entry No. (PK)
├── Employee Code → Coffee Employee
├── Payroll Period
├── Hours & Pay Calculation
├── Deductions (Tax, Insurance)
├── Bonuses & Allowances
├── Net Pay Calculation
└── Payment Status

Coffee User Account (99508)
├── User ID (PK)
├── Employee Code → Coffee Employee
├── Authentication (Username, Password Hash)
├── Role & Permissions
├── Security Settings (2FA, Lock Status)
├── Device & Session Management
└── Preferences

Coffee System Audit Log (99509)
├── Entry No. (PK)
├── User ID → Coffee User Account
├── Action Tracking (CRUD Operations)
├── Data Change History
├── Security Events
├── Risk Assessment
└── Review Requirements

Coffee Performance Metrics (99510)
├── Entry No. (PK)
├── Employee Code → Coffee Employee
├── Store Code → Coffee Store
├── Performance Indicators
├── Goal Tracking
├── Rating & Grading
└── Review Management
```

## 🔗 TABLE RELATIONSHIPS

### Primary Relationships

1. **Store → Employee** (One-to-Many)
   - Each store has multiple employees
   - Each employee belongs to one primary store

2. **Store → Work Shift** (One-to-Many)
   - Each store has multiple shifts
   - Shifts are store-specific

3. **Employee + Shift → Employee Shift Assignment** (Many-to-Many through junction table)
   - Employees can be assigned to multiple shifts
   - Shifts can have multiple employees

4. **Employee Shift → Attendance** (One-to-Many)
   - Each shift assignment can have multiple attendance records
   - Attendance records link to specific shift assignments

5. **Employee → Leave Request** (One-to-Many)
   - Each employee can have multiple leave requests
   - Leave requests belong to one employee

6. **Employee → Payroll** (One-to-Many)
   - Each employee has multiple payroll records (per period)
   - Payroll records belong to one employee

7. **Employee → User Account** (One-to-One)
   - Each employee can have one user account
   - Each user account belongs to one employee

8. **User Account → Audit Log** (One-to-Many)
   - Each user can generate multiple audit log entries
   - Audit logs track user activities

9. **Employee → Performance Metrics** (One-to-Many)
   - Each employee has multiple performance evaluations
   - Performance records belong to one employee

### Secondary Relationships

- **Manager Assignment**: Store.Manager Code → Employee.Employee Code
- **Substitute Arrangement**: Leave Request.Substitute Employee → Employee.Employee Code
- **Approval Chain**: Multiple tables have "Approved By" linking to User Account
- **Cross-Reference**: Attendance.Shift Assignment Entry → Employee Shift.Entry No.

## 🎯 KEY FEATURES BY MODULE

### 1. Store Management
- Multi-location support with GPS boundaries
- Store-specific shift templates
- Manager assignment and hierarchy

### 2. Employee Management
- Comprehensive employee profiles
- Biometric data storage for authentication
- Role-based access control

### 3. Attendance & Time Tracking
- GPS-based location verification
- Multiple check-in methods (Mobile, Face ID, Fingerprint)
- Real-time exception detection
- Automated shift assignment matching

### 4. Shift Management
- Flexible shift templates
- Dynamic employee assignment
- Overtime and holiday rate calculation
- Capacity management (min/max employees)

### 5. Leave Management
- Multiple leave types with different policies
- Approval workflow with substitute assignment
- Balance tracking and accrual
- Medical certificate management

### 6. Payroll Processing
- Automated hours calculation from attendance
- Multiple pay components (basic, overtime, bonuses)
- Statutory deductions (tax, insurance)
- Multiple payment methods

### 7. Security & Audit
- Comprehensive audit trail
- Risk-based monitoring
- Failed login protection
- Data change tracking

### 8. Performance Management
- Multi-dimensional performance metrics
- Goal tracking and achievement
- Automated rating calculations
- Review workflow management

## 📱 MOBILE APP INTEGRATION POINTS

### Authentication
- Face ID/Fingerprint verification
- Device registration and token management
- GPS location validation

### Check-in/Check-out
- Location-based attendance
- Photo capture for verification
- Offline capability with sync

### Real-time Features
- Shift schedules and assignments
- Leave request submission
- Notification delivery
- Performance dashboard

## 🛡️ SECURITY CONSIDERATIONS

### Data Protection
- Password hashing with salt
- Biometric data encryption
- Sensitive field classification
- Audit trail for all data access

### Access Control
- Role-based permissions
- Store-level data isolation
- Time-based access restrictions
- Device authentication

### Compliance
- Data retention policies
- Privacy protection (GDPR compliance ready)
- Audit requirements
- Backup and recovery procedures

## 📈 SCALABILITY FEATURES

### Performance Optimization
- Indexed key fields for fast queries
- Partitioning by date for large tables
- Calculated fields to reduce runtime computation
- Efficient relationship structures

### Business Growth Support
- Unlimited store locations
- Flexible shift patterns
- Configurable approval workflows
- Extensible performance metrics

This database design provides a robust foundation for a comprehensive HR management system specifically tailored for coffee shop chain operations, with strong mobile integration and security features.