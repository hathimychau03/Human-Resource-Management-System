table 99528 "Coffee Compensation Type"
{
    Caption = 'Coffee Compensation Type';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Type Category"; Option)
        {
            Caption = 'Type Category';
            DataClassification = CustomerContent;
            OptionMembers = Allowance,Deduction;
            OptionCaption = 'Allowance,Deduction';
        }

        field(2; "Type Code"; Code[20])
        {
            Caption = 'Type Code';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Type Code" <> xRec."Type Code" then
                    TestField("Type Code");
            end;
        }

        field(3; "Type Name"; Text[100])
        {
            Caption = 'Type Name';
            DataClassification = CustomerContent;
        }

        field(4; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        // ===== CALCULATION FIELDS =====
        field(10; "Calculation Method"; Option)
        {
            Caption = 'Calculation Method';
            DataClassification = CustomerContent;
            OptionMembers = "Fixed Amount","Percent of Salary","Per Working Day","Per Attendance","Progressive Tax";
            OptionCaption = 'Fixed Amount,Percent of Salary,Per Working Day,Per Attendance,Progressive Tax';
        }

        field(11; "Default Amount"; Decimal)
        {
            Caption = 'Default Amount';
            DataClassification = CustomerContent;
            MinValue = 0;
        }

        field(12; "Default Percentage"; Decimal)
        {
            Caption = 'Default Percentage (%)';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }

        field(13; "Min Amount"; Decimal)
        {
            Caption = 'Min Amount';
            DataClassification = CustomerContent;
            MinValue = 0;
        }

        field(14; "Max Amount"; Decimal)
        {
            Caption = 'Max Amount';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            begin
                if ("Max Amount" <> 0) and ("Max Amount" < "Min Amount") then
                    Error('Max Amount cannot be less than Min Amount');
            end;
        }

        // ===== TAX & INSURANCE FIELDS =====
        field(20; "Is Taxable"; Boolean)
        {
            Caption = 'Is Taxable';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        field(21; "Is Insurance Subject"; Boolean)
        {
            Caption = 'Is Subject to Insurance';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        // ===== DEDUCTION SPECIFIC FIELDS =====
        field(30; "Employer Rate"; Decimal)
        {
            Caption = 'Employer Rate (%)';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;

            trigger OnValidate()
            begin
                if ("Employer Rate" <> 0) and ("Type Category" <> "Type Category"::Deduction) then
                    Error('Employer Rate can only be set for Deduction');
            end;
        }

        field(31; "Employee Rate"; Decimal)
        {
            Caption = 'Employee Rate (%)';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;

            trigger OnValidate()
            begin
                if ("Employee Rate" <> 0) and ("Type Category" <> "Type Category"::Deduction) then
                    Error('Employee Rate can only be set for Deduction');
            end;
        }

        field(32; "Deduction Sub-Type"; Option)
        {
            Caption = 'Deduction Sub-Type';
            DataClassification = CustomerContent;
            OptionMembers = " ",Tax,"Social Insurance","Health Insurance","Unemployment Insurance",Loan,Advance,Penalty,Other;
            OptionCaption = ' ,Tax,Social Insurance,Health Insurance,Unemployment Insurance,Loan,Advance,Penalty,Other';

            trigger OnValidate()
            begin
                if ("Deduction Sub-Type" <> "Deduction Sub-Type"::" ") and ("Type Category" <> "Type Category"::Deduction) then
                    Error('Deduction Sub-Type can only be set for Deduction');
            end;
        }

        // ===== ALLOWANCE SPECIFIC FIELDS =====
        field(40; "Allowance Sub-Type"; Option)
        {
            Caption = 'Allowance Sub-Type';
            DataClassification = CustomerContent;
            OptionMembers = " ",Transportation,Housing,Meal,Phone,Position,Skill,Area,Special,Other;
            OptionCaption = ' ,Transportation,Housing,Meal,Phone,Position,Skill,Area,Special,Other';

            trigger OnValidate()
            begin
                if ("Allowance Sub-Type" <> "Allowance Sub-Type"::" ") and ("Type Category" <> "Type Category"::Allowance) then
                    Error('Allowance Sub-Type can only be set for Allowance');
            end;
        }

        field(41; "Auto Apply to Payroll"; Boolean)
        {
            Caption = 'Auto Apply to Payroll';
            DataClassification = CustomerContent;
            InitValue = false;

            trigger OnValidate()
            begin
                if "Auto Apply to Payroll" and ("Type Category" <> "Type Category"::Allowance) then
                    Error('Auto Apply to Payroll is typically used for Allowance');
            end;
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
        key(PK; "Type Category", "Type Code")
        {
            Clustered = true;
        }

        key(Name; "Type Category", "Type Name")
        {
        }

        key(Active; "Is Active", "Type Category")
        {
        }

        key(DisplayOrder; "Type Category", "Display Order")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
        "Created By" := UserId;
        ValidateByCategory();
    end;

    trigger OnModify()
    begin
        "Modified Date" := CurrentDateTime;
        "Modified By" := UserId;
        ValidateByCategory();
    end;

    local procedure ValidateByCategory()
    begin
        case "Type Category" of
            "Type Category"::Allowance:
                begin
                    // Clear deduction fields
                    Clear("Employer Rate");
                    Clear("Employee Rate");
                    Clear("Deduction Sub-Type");
                end;

            "Type Category"::Deduction:
                begin
                    // Clear allowance fields
                    Clear("Allowance Sub-Type");
                    Clear("Auto Apply to Payroll");
                end;
        end;
    end;

    procedure CalculateAmount(BaseAmount: Decimal; Quantity: Decimal): Decimal
    begin
        case "Calculation Method" of
            "Calculation Method"::"Fixed Amount":
                exit("Default Amount");

            "Calculation Method"::"Percent of Salary":
                exit(BaseAmount * "Default Percentage" / 100);

            "Calculation Method"::"Per Working Day",
            "Calculation Method"::"Per Attendance":
                exit("Default Amount" * Quantity);

            "Calculation Method"::"Progressive Tax":
                exit(CalculateProgressiveTax(BaseAmount));
        end;
    end;

    local procedure CalculateProgressiveTax(TaxableIncome: Decimal): Decimal
    var
        TaxAmount: Decimal;
    begin
        // Vietnam progressive tax rates (simplified)
        // You can customize this based on actual tax laws
        
        if TaxableIncome <= 5000000 then
            TaxAmount := TaxableIncome * 0.05
        else if TaxableIncome <= 10000000 then
            TaxAmount := 5000000 * 0.05 + (TaxableIncome - 5000000) * 0.10
        else if TaxableIncome <= 18000000 then
            TaxAmount := 5000000 * 0.05 + 5000000 * 0.10 + (TaxableIncome - 10000000) * 0.15
        else if TaxableIncome <= 32000000 then
            TaxAmount := 5000000 * 0.05 + 5000000 * 0.10 + 8000000 * 0.15 + (TaxableIncome - 18000000) * 0.20
        else if TaxableIncome <= 52000000 then
            TaxAmount := 5000000 * 0.05 + 5000000 * 0.10 + 8000000 * 0.15 + 14000000 * 0.20 + (TaxableIncome - 32000000) * 0.25
        else if TaxableIncome <= 80000000 then
            TaxAmount := 5000000 * 0.05 + 5000000 * 0.10 + 8000000 * 0.15 + 14000000 * 0.20 + 20000000 * 0.25 + (TaxableIncome - 52000000) * 0.30
        else
            TaxAmount := 5000000 * 0.05 + 5000000 * 0.10 + 8000000 * 0.15 + 14000000 * 0.20 + 20000000 * 0.25 + 28000000 * 0.30 + (TaxableIncome - 80000000) * 0.35;

        exit(TaxAmount);
    end;

    procedure GetInsuranceRates(var EmployerRate: Decimal; var EmployeeRate: Decimal)
    begin
        EmployerRate := "Employer Rate";
        EmployeeRate := "Employee Rate";
    end;
}
