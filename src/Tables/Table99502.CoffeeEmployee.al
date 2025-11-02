table 99502 "Coffee Employee"
{
    Caption = 'Coffee Employee';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Employee Code" <> xRec."Employee Code" then begin
                    TestField("Employee Code");
                end;
            end;
        }

        field(2; "Employee Name"; Text[100])
        {
            Caption = 'Employee Name';
            DataClassification = CustomerContent;
        }

        field(3; "First Name"; Text[50])
        {
            Caption = 'First Name';
            DataClassification = CustomerContent;
        }

        field(4; "Last Name"; Text[50])
        {
            Caption = 'Last Name';
            DataClassification = CustomerContent;
        }

        field(5; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
            DataClassification = CustomerContent;
        }

        field(6; "Gender"; Option)
        {
            Caption = 'Gender';
            DataClassification = CustomerContent;
            OptionMembers = Male,Female,Other;
            OptionCaption = 'Male,Female,Other';
        }

        field(7; "Phone Number"; Text[30])
        {
            Caption = 'Phone Number';
            DataClassification = CustomerContent;
        }

        field(8; "Email"; Text[80])
        {
            Caption = 'Email';
            DataClassification = CustomerContent;
        }

        field(9; "Address"; Text[250])
        {
            Caption = 'Address';
            DataClassification = CustomerContent;
        }

        field(10; "City"; Text[50])
        {
            Caption = 'City';
            DataClassification = CustomerContent;
        }

        field(11; "Province"; Text[50])
        {
            Caption = 'Province';
            DataClassification = CustomerContent;
        }

        field(12; "ID Number"; Text[20])
        {
            Caption = 'ID Number';
            DataClassification = CustomerContent;
        }

        field(13; "Position"; Text[50])
        {
            Caption = 'Position';
            DataClassification = CustomerContent;
        }

        field(131; "Position Code"; Code[20])
        {
            Caption = 'Position Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const(Position));
        }

        field(14; "Department"; Text[50])
        {
            Caption = 'Department';
            DataClassification = CustomerContent;
        }

        field(141; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const(Department));
        }

        field(142; "Salary Grade Code"; Code[20])
        {
            Caption = 'Salary Grade Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const("Salary Grade"));
        }

        field(15; "Store Code"; Code[20])
        {
            Caption = 'Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(16; "Hire Date"; Date)
        {
            Caption = 'Hire Date';
            DataClassification = CustomerContent;
        }

        field(17; "Contract Type"; Option)
        {
            Caption = 'Contract Type';
            DataClassification = CustomerContent;
            OptionMembers = "Full-time","Part-time",Contract,Intern;
            OptionCaption = 'Full-time,Part-time,Contract,Intern';
        }

        field(18; "Basic Salary"; Decimal)
        {
            Caption = 'Basic Salary';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(19; "Hourly Rate"; Decimal)
        {
            Caption = 'Hourly Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(20; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Inactive,Terminated,OnLeave;
            OptionCaption = 'Active,Inactive,Terminated,On Leave';
        }

        field(21; "Face ID Data"; Blob)
        {
            Caption = 'Face ID Data';
            DataClassification = CustomerContent;
        }

        field(22; "Fingerprint Data"; Blob)
        {
            Caption = 'Fingerprint Data';
            DataClassification = CustomerContent;
        }

        field(23; "Mobile Phone"; Text[30])
        {
            Caption = 'Mobile Phone';
            DataClassification = CustomerContent;
        }

        field(24; "Emergency Contact"; Text[100])
        {
            Caption = 'Emergency Contact';
            DataClassification = CustomerContent;
        }

        field(25; "Emergency Phone"; Text[30])
        {
            Caption = 'Emergency Phone';
            DataClassification = CustomerContent;
        }

        field(26; "Bank Account"; Text[50])
        {
            Caption = 'Bank Account';
            DataClassification = CustomerContent;
        }

        field(27; "Bank Name"; Text[100])
        {
            Caption = 'Bank Name';
            DataClassification = CustomerContent;
        }

        field(28; "Tax Code"; Text[20])
        {
            Caption = 'Tax Code';
            DataClassification = CustomerContent;
        }

        field(29; "Social Insurance"; Text[20])
        {
            Caption = 'Social Insurance Number';
            DataClassification = CustomerContent;
        }

        field(291; "Health Insurance Number"; Text[20])
        {
            Caption = 'Health Insurance Number';
            DataClassification = CustomerContent;
        }

        field(292; "Passport Number"; Text[20])
        {
            Caption = 'Passport Number';
            DataClassification = CustomerContent;
        }

        field(293; "Nationality"; Text[50])
        {
            Caption = 'Nationality';
            DataClassification = CustomerContent;
            InitValue = 'Vietnamese';
        }

        field(294; "Marital Status"; Option)
        {
            Caption = 'Marital Status';
            DataClassification = CustomerContent;
            OptionMembers = Single,Married,Divorced,Widowed;
            OptionCaption = 'Single,Married,Divorced,Widowed';
        }

        field(295; "Number of Dependents"; Integer)
        {
            Caption = 'Number of Dependents (Tax)';
            DataClassification = CustomerContent;
        }

        field(296; "Tax Reduction Amount"; Decimal)
        {
            Caption = 'Tax Reduction Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(297; "Bank Branch"; Text[100])
        {
            Caption = 'Bank Branch';
            DataClassification = CustomerContent;
        }

        field(298; "Bank Account Holder"; Text[100])
        {
            Caption = 'Bank Account Holder Name';
            DataClassification = CustomerContent;
        }

        field(299; "Probation End Date"; Date)
        {
            Caption = 'Probation End Date';
            DataClassification = CustomerContent;
        }

        field(2991; "Contract End Date"; Date)
        {
            Caption = 'Contract End Date';
            DataClassification = CustomerContent;
        }

        field(2992; "Termination Date"; Date)
        {
            Caption = 'Termination Date';
            DataClassification = CustomerContent;
        }

        field(2993; "Termination Reason"; Text[250])
        {
            Caption = 'Termination Reason';
            DataClassification = CustomerContent;
        }

        // ===== PROFILE MANAGEMENT FIELDS =====
        field(2994; "Profile Editable By Employee"; Boolean)
        {
            Caption = 'Profile Editable By Employee';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(2995; "Last Profile Change Date"; DateTime)
        {
            Caption = 'Last Profile Change Date';
            DataClassification = CustomerContent;
        }

        field(2996; "Last Profile Changed By"; Code[50])
        {
            Caption = 'Last Profile Changed By';
            DataClassification = CustomerContent;
        }

        field(2997; "Pending Profile Changes"; Integer)
        {
            Caption = 'Pending Profile Changes';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Coffee Profile Change Request" where("Employee Code" = field("Employee Code"), Status = const(Pending)));
        }

        field(2998; "Profile Locked"; Boolean)
        {
            Caption = 'Profile Locked';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        field(2999; "Profile Lock Reason"; Text[250])
        {
            Caption = 'Profile Lock Reason';
            DataClassification = CustomerContent;
        }

        // ===== JSON FIELDS FOR OPTIMIZED DATABASE =====
        field(3000; "Dependents JSON"; Text[2000])
        {
            Caption = 'Dependents JSON';
            DataClassification = CustomerContent;
            
            // JSON Structure:
            // [
            //   {"name":"Nguyen Van A","relation":"Spouse","dob":"1990-01-01","taxDependent":true,"insuranceDependent":true},
            //   {"name":"Nguyen Van B","relation":"Child","dob":"2015-05-05","taxDependent":true,"insuranceDependent":false}
            // ]
        }

        field(3001; "Certificates JSON"; Text[2000])
        {
            Caption = 'Certificates JSON';
            DataClassification = CustomerContent;
            
            // JSON Structure:
            // [
            //   {"type":"Education","name":"Bachelor in Business","issueDate":"2015-06-01","expiryDate":null,"verified":true},
            //   {"type":"Professional","name":"CPA","issueDate":"2018-03-15","expiryDate":"2025-03-15","verified":true},
            //   {"type":"Language","name":"TOEIC 850","issueDate":"2020-01-10","expiryDate":"2022-01-10","verified":false}
            // ]
        }

        field(3002; "Performance Metrics JSON"; Text[2000])
        {
            Caption = 'Performance Metrics JSON';
            DataClassification = CustomerContent;
            
            // JSON Structure:
            // {
            //   "attendanceScore":95.5,
            //   "customerServiceScore":88.0,
            //   "salesTarget":100000000,
            //   "salesActual":95000000,
            //   "salesAchievement":95.0,
            //   "qualityScore":92.0,
            //   "teamworkScore":90.0,
            //   "lastEvaluationDate":"2025-10-01",
            //   "nextEvaluationDate":"2026-01-01"
            // }
        }

        field(3004; "Tax Dependents Count"; Integer)
        {
            Caption = 'Tax Dependents Count';
            DataClassification = CustomerContent;
            MinValue = 0;
            
            // Count of dependents with taxDependent = true
        }

        field(3005; "Last Performance Score"; Decimal)
        {
            Caption = 'Last Performance Score';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }

        field(3006; "Performance Rating"; Option)
        {
            Caption = 'Performance Rating';
            DataClassification = CustomerContent;
            OptionMembers = " ",Poor,Fair,Good,"Very Good",Excellent;
            OptionCaption = ' ,Poor,Fair,Good,Very Good,Excellent';
        }

        field(3007; "Last Evaluation Date"; Date)
        {
            Caption = 'Last Evaluation Date';
            DataClassification = CustomerContent;
        }

        field(3008; "Next Evaluation Date"; Date)
        {
            Caption = 'Next Evaluation Date';
            DataClassification = CustomerContent;
        }

        field(30; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(31; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }

        field(32; "Modified Date"; Date)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
        }

        field(33; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Employee Code")
        {
            Clustered = true;
        }

        key(Name; "Employee Name")
        {
        }

        key(Store; "Store Code", Status)
        {
        }

        key(Position; Position, Department)
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
        "Created By" := UserId;
    end;

    trigger OnModify()
    begin
        "Modified Date" := Today;
        "Modified By" := UserId;
    end;
}