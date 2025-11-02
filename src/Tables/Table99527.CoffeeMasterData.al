table 99527 "Coffee Master Data"
{
    Caption = 'Coffee Master Data';
    DataClassification = CustomerContent;
    // LookupPageId = "Coffee Master Data List";
    // DrillDownPageId = "Coffee Master Data List";

    fields
    {
        field(1; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            DataClassification = CustomerContent;
            OptionMembers = Department,Position,"Salary Grade";
            OptionCaption = 'Department,Position,Salary Grade';
        }

        field(2; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Code" <> xRec."Code" then
                    TestField("Code");
            end;
        }

        field(3; "Name"; Text[100])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;
        }

        field(4; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        field(5; "Parent Code"; Code[20])
        {
            Caption = 'Parent Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = field("Parent Entry Type"));

            trigger OnValidate()
            begin
                case "Entry Type" of
                    "Entry Type"::Department:
                        if "Parent Code" <> '' then
                            Error('Department cannot have a parent');
                    "Entry Type"::Position:
                        if "Parent Code" <> '' then
                            "Parent Entry Type" := "Parent Entry Type"::Department;
                    "Entry Type"::"Salary Grade":
                        if "Parent Code" <> '' then
                            "Parent Entry Type" := "Parent Entry Type"::Position;
                end;
            end;
        }

        field(6; "Parent Entry Type"; Option)
        {
            Caption = 'Parent Entry Type';
            DataClassification = CustomerContent;
            OptionMembers = Department,Position,"Salary Grade";
            OptionCaption = 'Department,Position,Salary Grade';
            Editable = false;
        }

        // ===== DEPARTMENT SPECIFIC FIELDS =====
        field(10; "Manager Code"; Code[20])
        {
            Caption = 'Manager Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";

            trigger OnValidate()
            begin
                if ("Manager Code" <> '') and ("Entry Type" <> "Entry Type"::Department) then
                    Error('Manager Code can only be set for Department');
            end;
        }

        field(11; "Department Head Count"; Integer)
        {
            Caption = 'Head Count';
            FieldClass = FlowField;
            CalcFormula = count("Coffee Employee" where("Department Code" = field(Code)));
            Editable = false;
        }

        // ===== POSITION SPECIFIC FIELDS =====
        field(20; "Job Level"; Integer)
        {
            Caption = 'Job Level';
            DataClassification = CustomerContent;
            MinValue = 1;
            MaxValue = 10;

            trigger OnValidate()
            begin
                if ("Job Level" <> 0) and ("Entry Type" <> "Entry Type"::Position) then
                    Error('Job Level can only be set for Position');
            end;
        }

        field(21; "Min Salary"; Decimal)
        {
            Caption = 'Min Salary';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            begin
                if "Min Salary" > "Max Salary" then
                    Error('Min Salary cannot be greater than Max Salary');
            end;
        }

        field(22; "Max Salary"; Decimal)
        {
            Caption = 'Max Salary';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            begin
                if ("Max Salary" <> 0) and ("Max Salary" < "Min Salary") then
                    Error('Max Salary cannot be less than Min Salary');
            end;
        }

        field(23; "Position Employee Count"; Integer)
        {
            Caption = 'Employee Count';
            FieldClass = FlowField;
            CalcFormula = count("Coffee Employee" where("Position Code" = field(Code)));
            Editable = false;
        }

        // ===== SALARY GRADE SPECIFIC FIELDS =====
        field(30; "Base Salary"; Decimal)
        {
            Caption = 'Base Salary';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            begin
                if ("Base Salary" <> 0) and ("Entry Type" <> "Entry Type"::"Salary Grade") then
                    Error('Base Salary can only be set for Salary Grade');
            end;
        }

        field(31; "Overtime Multiplier"; Decimal)
        {
            Caption = 'Overtime Multiplier';
            DataClassification = CustomerContent;
            InitValue = 1.5;
            MinValue = 1.0;

            trigger OnValidate()
            begin
                if ("Overtime Multiplier" <> 0) and ("Entry Type" <> "Entry Type"::"Salary Grade") then
                    Error('Overtime Multiplier can only be set for Salary Grade');
            end;
        }

        field(32; "Holiday Multiplier"; Decimal)
        {
            Caption = 'Holiday Multiplier';
            DataClassification = CustomerContent;
            InitValue = 2.0;
            MinValue = 1.0;

            trigger OnValidate()
            begin
                if ("Holiday Multiplier" <> 0) and ("Entry Type" <> "Entry Type"::"Salary Grade") then
                    Error('Holiday Multiplier can only be set for Salary Grade');
            end;
        }

        field(33; "Night Shift Multiplier"; Decimal)
        {
            Caption = 'Night Shift Multiplier';
            DataClassification = CustomerContent;
            InitValue = 1.3;
            MinValue = 1.0;

            trigger OnValidate()
            begin
                if ("Night Shift Multiplier" <> 0) and ("Entry Type" <> "Entry Type"::"Salary Grade") then
                    Error('Night Shift Multiplier can only be set for Salary Grade');
            end;
        }

        field(34; "Grade Employee Count"; Integer)
        {
            Caption = 'Employee Count';
            FieldClass = FlowField;
            CalcFormula = count("Coffee Employee" where("Salary Grade Code" = field(Code)));
            Editable = false;
        }

        // ===== COMMON FIELDS =====
        field(100; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(101; "Effective Date"; Date)
        {
            Caption = 'Effective Date';
            DataClassification = CustomerContent;
        }

        field(102; "End Date"; Date)
        {
            Caption = 'End Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if ("End Date" <> 0D) and ("End Date" < "Effective Date") then
                    Error('End Date cannot be earlier than Effective Date');
            end;
        }

        field(103; "Display Order"; Integer)
        {
            Caption = 'Display Order';
            DataClassification = CustomerContent;
        }

        field(110; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(111; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(112; "Modified Date"; DateTime)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(113; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Entry Type", "Code")
        {
            Clustered = true;
        }

        key(Name; "Entry Type", Name)
        {
        }

        key(Parent; "Parent Code", "Entry Type")
        {
        }

        key(Active; "Is Active", "Entry Type")
        {
        }

        key(DisplayOrder; "Entry Type", "Display Order")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
        "Created By" := UserId;
        ValidateByEntryType();
    end;

    trigger OnModify()
    begin
        "Modified Date" := CurrentDateTime;
        "Modified By" := UserId;
        ValidateByEntryType();
    end;

    trigger OnDelete()
    var
        Employee: Record "Coffee Employee";
    begin
        // Check if in use
        case "Entry Type" of
            "Entry Type"::Department:
                begin
                    Employee.SetRange("Department Code", Code);
                    if not Employee.IsEmpty then
                        Error('Cannot delete Department %1 because it is assigned to employees', Code);
                end;
            "Entry Type"::Position:
                begin
                    Employee.SetRange("Position Code", Code);
                    if not Employee.IsEmpty then
                        Error('Cannot delete Position %1 because it is assigned to employees', Code);
                end;
            "Entry Type"::"Salary Grade":
                begin
                    Employee.SetRange("Salary Grade Code", Code);
                    if not Employee.IsEmpty then
                        Error('Cannot delete Salary Grade %1 because it is assigned to employees', Code);
                end;
        end;
    end;

    local procedure ValidateByEntryType()
    begin
        case "Entry Type" of
            "Entry Type"::Department:
                begin
                    // Department must have Manager Code
                    if "Manager Code" = '' then
                        Message('Warning: Department %1 has no manager assigned', Code);
                    
                    // Clear position/salary grade fields
                    Clear("Job Level");
                    Clear("Min Salary");
                    Clear("Max Salary");
                    Clear("Base Salary");
                    Clear("Overtime Multiplier");
                    Clear("Holiday Multiplier");
                    Clear("Night Shift Multiplier");
                end;

            "Entry Type"::Position:
                begin
                    // Position should have parent department
                    if "Parent Code" = '' then
                        Message('Warning: Position %1 is not assigned to a department', Code);
                    
                    // Clear department/salary grade fields
                    Clear("Manager Code");
                    Clear("Base Salary");
                    if "Overtime Multiplier" = 0 then
                        "Overtime Multiplier" := 1.5;
                    if "Holiday Multiplier" = 0 then
                        "Holiday Multiplier" := 2.0;
                    if "Night Shift Multiplier" = 0 then
                        "Night Shift Multiplier" := 1.3;
                end;

            "Entry Type"::"Salary Grade":
                begin
                    // Salary Grade should have parent position
                    if "Parent Code" = '' then
                        Message('Warning: Salary Grade %1 is not assigned to a position', Code);
                    
                    // Clear department/position fields
                    Clear("Manager Code");
                    Clear("Job Level");
                    
                    // Set default multipliers
                    if "Overtime Multiplier" = 0 then
                        "Overtime Multiplier" := 1.5;
                    if "Holiday Multiplier" = 0 then
                        "Holiday Multiplier" := 2.0;
                    if "Night Shift Multiplier" = 0 then
                        "Night Shift Multiplier" := 1.3;
                end;
        end;
    end;

    procedure GetDepartmentName(DeptCode: Code[20]): Text[100]
    var
        MasterData: Record "Coffee Master Data";
    begin
        if MasterData.Get(MasterData."Entry Type"::Department, DeptCode) then
            exit(MasterData.Name);
        exit('');
    end;

    procedure GetPositionName(PosCode: Code[20]): Text[100]
    var
        MasterData: Record "Coffee Master Data";
    begin
        if MasterData.Get(MasterData."Entry Type"::Position, PosCode) then
            exit(MasterData.Name);
        exit('');
    end;

    procedure GetSalaryGradeName(GradeCode: Code[20]): Text[100]
    var
        MasterData: Record "Coffee Master Data";
    begin
        if MasterData.Get(MasterData."Entry Type"::"Salary Grade", GradeCode) then
            exit(MasterData.Name);
        exit('');
    end;

    procedure GetMultipliers(GradeCode: Code[20]; var OvertimeRate: Decimal; var HolidayRate: Decimal; var NightShiftRate: Decimal)
    var
        MasterData: Record "Coffee Master Data";
    begin
        if MasterData.Get(MasterData."Entry Type"::"Salary Grade", GradeCode) then begin
            OvertimeRate := MasterData."Overtime Multiplier";
            HolidayRate := MasterData."Holiday Multiplier";
            NightShiftRate := MasterData."Night Shift Multiplier";
        end else begin
            OvertimeRate := 1.5;
            HolidayRate := 2.0;
            NightShiftRate := 1.3;
        end;
    end;
}
