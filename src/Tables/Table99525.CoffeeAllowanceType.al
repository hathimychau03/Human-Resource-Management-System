table 99525 "Coffee Allowance Type"
{
    Caption = 'Coffee Allowance Type';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Allowance Type Code';
            DataClassification = CustomerContent;
        }

        field(2; "Name"; Text[100])
        {
            Caption = 'Allowance Type Name';
            DataClassification = CustomerContent;
        }

        field(3; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        field(4; "Category"; Option)
        {
            Caption = 'Category';
            DataClassification = CustomerContent;
            OptionMembers = Transportation,Housing,Meal,Phone,Position,Skill,Area,Special;
            OptionCaption = 'Transportation,Housing,Meal,Phone,Position,Skill,Area,Special';
        }

        field(5; "Calculation Method"; Option)
        {
            Caption = 'Calculation Method';
            DataClassification = CustomerContent;
            OptionMembers = FixedAmount,PercentOfSalary,PerWorkingDay,PerAttendance;
            OptionCaption = 'Fixed Amount,Percent of Salary,Per Working Day,Per Attendance';
        }

        field(6; "Default Amount"; Decimal)
        {
            Caption = 'Default Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(7; "Default Percentage"; Decimal)
        {
            Caption = 'Default Percentage (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(8; "Is Taxable"; Boolean)
        {
            Caption = 'Is Taxable';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(9; "Is Subject to Insurance"; Boolean)
        {
            Caption = 'Subject to Insurance Calculation';
            DataClassification = CustomerContent;
        }

        field(10; "Auto Apply"; Boolean)
        {
            Caption = 'Auto Apply to Payroll';
            DataClassification = CustomerContent;
        }

        field(11; "Require Approval"; Boolean)
        {
            Caption = 'Require Approval';
            DataClassification = CustomerContent;
        }

        field(12; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(13; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(14; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(Category; "Category")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", "Name", "Category")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
    end;
}
