table 99529 "Coffee Employee History"
{
    Caption = 'Coffee Employee History';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }

        field(2; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(3; "History Type"; Option)
        {
            Caption = 'History Type';
            DataClassification = CustomerContent;
            OptionMembers = Assignment,Contract,Salary,Position,Department,Termination;
            OptionCaption = 'Assignment,Contract,Salary,Position,Department,Termination';
        }

        field(4; "Change Date"; Date)
        {
            Caption = 'Change Date';
            DataClassification = CustomerContent;
        }

        field(5; "Effective From"; Date)
        {
            Caption = 'Effective From';
            DataClassification = CustomerContent;
        }

        field(6; "Effective To"; Date)
        {
            Caption = 'Effective To';
            DataClassification = CustomerContent;
        }

        // ===== ASSIGNMENT FIELDS =====
        field(10; "From Store Code"; Code[20])
        {
            Caption = 'From Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";

            trigger OnValidate()
            begin
                if ("From Store Code" <> '') and ("History Type" <> "History Type"::Assignment) then
                    Error('From Store Code can only be set for Assignment');
            end;
        }

        field(11; "To Store Code"; Code[20])
        {
            Caption = 'To Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";

            trigger OnValidate()
            begin
                if ("To Store Code" <> '') and ("History Type" <> "History Type"::Assignment) then
                    Error('To Store Code can only be set for Assignment');
            end;
        }

        field(12; "Branch Employee Code"; Code[20])
        {
            Caption = 'Branch Employee Code';
            DataClassification = CustomerContent;
        }

        field(13; "Assignment Type"; Option)
        {
            Caption = 'Assignment Type';
            DataClassification = CustomerContent;
            OptionMembers = " ",Initial,Transfer,Promotion,Demotion,Temporary;
            OptionCaption = ' ,Initial,Transfer,Promotion,Demotion,Temporary';

            trigger OnValidate()
            begin
                if ("Assignment Type" <> "Assignment Type"::" ") and ("History Type" <> "History Type"::Assignment) then
                    Error('Assignment Type can only be set for Assignment');
            end;
        }

        field(14; "Is Current Assignment"; Boolean)
        {
            Caption = 'Is Current Assignment';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        // ===== CONTRACT FIELDS =====
        field(20; "Contract Type"; Option)
        {
            Caption = 'Contract Type';
            DataClassification = CustomerContent;
            OptionMembers = " ","Full-time","Part-time",Contract,Intern,Probation,Seasonal;
            OptionCaption = ' ,Full-time,Part-time,Contract,Intern,Probation,Seasonal';

            trigger OnValidate()
            begin
                if ("Contract Type" <> "Contract Type"::" ") and ("History Type" <> "History Type"::Contract) then
                    Error('Contract Type can only be set for Contract');
            end;
        }

        field(21; "Contract Number"; Code[20])
        {
            Caption = 'Contract Number';
            DataClassification = CustomerContent;
        }

        field(22; "Contract Start Date"; Date)
        {
            Caption = 'Contract Start Date';
            DataClassification = CustomerContent;
        }

        field(23; "Contract End Date"; Date)
        {
            Caption = 'Contract End Date';
            DataClassification = CustomerContent;
        }

        field(24; "Probation Period (Days)"; Integer)
        {
            Caption = 'Probation Period (Days)';
            DataClassification = CustomerContent;
            MinValue = 0;
        }

        field(25; "Notice Period (Days)"; Integer)
        {
            Caption = 'Notice Period (Days)';
            DataClassification = CustomerContent;
            MinValue = 0;
        }

        field(26; "Contract Status"; Option)
        {
            Caption = 'Contract Status';
            DataClassification = CustomerContent;
            OptionMembers = " ",Active,Completed,Terminated,Renewed,Cancelled;
            OptionCaption = ' ,Active,Completed,Terminated,Renewed,Cancelled';
        }

        field(27; "Signed by Employee"; Boolean)
        {
            Caption = 'Signed by Employee';
            DataClassification = CustomerContent;
        }

        field(28; "Signed by Employer"; Boolean)
        {
            Caption = 'Signed by Employer';
            DataClassification = CustomerContent;
        }

        // ===== SALARY FIELDS =====
        field(30; "Old Salary"; Decimal)
        {
            Caption = 'Old Salary';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            begin
                if ("Old Salary" <> 0) and ("History Type" <> "History Type"::Salary) then
                    Error('Old Salary can only be set for Salary');
            end;
        }

        field(31; "New Salary"; Decimal)
        {
            Caption = 'New Salary';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            begin
                if ("New Salary" <> 0) and ("History Type" <> "History Type"::Salary) then
                    Error('New Salary can only be set for Salary');
                
                if ("New Salary" <> 0) and ("Old Salary" <> 0) then begin
                    "Salary Difference" := "New Salary" - "Old Salary";
                    if "Old Salary" <> 0 then
                        "Percentage Change" := ("Salary Difference" / "Old Salary") * 100;
                end;
            end;
        }

        field(32; "Salary Difference"; Decimal)
        {
            Caption = 'Salary Difference';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(33; "Percentage Change"; Decimal)
        {
            Caption = 'Percentage Change (%)';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(34; "Old Grade Code"; Code[20])
        {
            Caption = 'Old Grade Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const("Salary Grade"));
        }

        field(35; "New Grade Code"; Code[20])
        {
            Caption = 'New Grade Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const("Salary Grade"));
        }

        field(36; "Salary Change Type"; Option)
        {
            Caption = 'Salary Change Type';
            DataClassification = CustomerContent;
            OptionMembers = " ",Initial,Increment,Promotion,Adjustment,Demotion,"Grade Change";
            OptionCaption = ' ,Initial,Increment,Promotion,Adjustment,Demotion,Grade Change';
        }

        // ===== POSITION/DEPARTMENT FIELDS =====
        field(40; "Old Position Code"; Code[20])
        {
            Caption = 'Old Position Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const(Position));
        }

        field(41; "New Position Code"; Code[20])
        {
            Caption = 'New Position Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const(Position));
        }

        field(42; "Old Department Code"; Code[20])
        {
            Caption = 'Old Department Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const(Department));
        }

        field(43; "New Department Code"; Code[20])
        {
            Caption = 'New Department Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const(Department));
        }

        // ===== TERMINATION FIELDS =====
        field(50; "Termination Date"; Date)
        {
            Caption = 'Termination Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if ("Termination Date" <> 0D) and ("History Type" <> "History Type"::Termination) then
                    Error('Termination Date can only be set for Termination');
            end;
        }

        field(51; "Termination Reason"; Text[250])
        {
            Caption = 'Termination Reason';
            DataClassification = CustomerContent;
        }

        field(52; "Termination Type"; Option)
        {
            Caption = 'Termination Type';
            DataClassification = CustomerContent;
            OptionMembers = " ",Resignation,Retirement,Dismissal,"Contract End","Mutual Agreement",Death;
            OptionCaption = ' ,Resignation,Retirement,Dismissal,Contract End,Mutual Agreement,Death';
        }

        // ===== COMMON FIELDS =====
        field(100; "Old Value"; Text[250])
        {
            Caption = 'Old Value';
            DataClassification = CustomerContent;
        }

        field(101; "New Value"; Text[250])
        {
            Caption = 'New Value';
            DataClassification = CustomerContent;
        }

        field(102; "Change Reason"; Text[500])
        {
            Caption = 'Change Reason';
            DataClassification = CustomerContent;
        }

        field(103; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(110; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(111; "Approval Date"; DateTime)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }

        field(112; "Approval Status"; Option)
        {
            Caption = 'Approval Status';
            DataClassification = CustomerContent;
            OptionMembers = Pending,Approved,Rejected;
            OptionCaption = 'Pending,Approved,Rejected';
            InitValue = Approved;
        }

        field(120; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(121; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(122; "Modified Date"; DateTime)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(123; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(Employee; "Employee Code", "History Type", "Change Date")
        {
        }

        key(HistoryType; "History Type", "Change Date")
        {
        }

        key(EffectiveDate; "Effective From", "Effective To")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
        "Created By" := UserId;
        "Change Date" := Today;
    end;

    trigger OnModify()
    begin
        "Modified Date" := CurrentDateTime;
        "Modified By" := UserId;
    end;

    procedure CreateAssignmentHistory(EmployeeCode: Code[20]; FromStore: Code[20]; ToStore: Code[20]; AssignType: Option)
    begin
        Init();
        "Employee Code" := EmployeeCode;
        "History Type" := "History Type"::Assignment;
        "From Store Code" := FromStore;
        "To Store Code" := ToStore;
        "Assignment Type" := AssignType;
        "Effective From" := Today;
        "Is Current Assignment" := true;
        Insert(true);
        
        // Update previous assignment
        UpdatePreviousAssignment(EmployeeCode);
    end;

    local procedure UpdatePreviousAssignment(EmployeeCode: Code[20])
    var
        PrevHistory: Record "Coffee Employee History";
    begin
        PrevHistory.SetRange("Employee Code", EmployeeCode);
        PrevHistory.SetRange("History Type", "History Type"::Assignment);
        PrevHistory.SetRange("Is Current Assignment", true);
        PrevHistory.SetFilter("Entry No.", '<>%1', "Entry No.");
        if PrevHistory.FindSet() then
            repeat
                PrevHistory."Is Current Assignment" := false;
                PrevHistory."Effective To" := Today;
                PrevHistory.Modify();
            until PrevHistory.Next() = 0;
    end;

    procedure CreateSalaryHistory(EmployeeCode: Code[20]; OldSal: Decimal; NewSal: Decimal; OldGrade: Code[20]; NewGrade: Code[20]; ChangeType: Option; Reason: Text[500])
    begin
        Init();
        "Employee Code" := EmployeeCode;
        "History Type" := "History Type"::Salary;
        "Old Salary" := OldSal;
        "New Salary" := NewSal;
        "Old Grade Code" := OldGrade;
        "New Grade Code" := NewGrade;
        "Salary Change Type" := ChangeType;
        "Change Reason" := Reason;
        "Effective From" := Today;
        Validate("New Salary");
        Insert(true);
    end;

    procedure CreateContractHistory(EmployeeCode: Code[20]; ContractType: Option; ContractNo: Code[20]; StartDate: Date; EndDate: Date)
    begin
        Init();
        "Employee Code" := EmployeeCode;
        "History Type" := "History Type"::Contract;
        "Contract Type" := ContractType;
        "Contract Number" := ContractNo;
        "Contract Start Date" := StartDate;
        "Contract End Date" := EndDate;
        "Effective From" := StartDate;
        "Effective To" := EndDate;
        "Contract Status" := "Contract Status"::Active;
        Insert(true);
    end;
}
