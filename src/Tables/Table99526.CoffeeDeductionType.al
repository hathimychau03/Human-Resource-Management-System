table 99526 "Coffee Deduction Type"
{
    Caption = 'Coffee Deduction Type';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Deduction Type Code';
            DataClassification = CustomerContent;
        }

        field(2; "Name"; Text[100])
        {
            Caption = 'Deduction Type Name';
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
            OptionMembers = Tax,SocialInsurance,HealthInsurance,UnemploymentInsurance,Loan,Advance,Penalty,Other;
            OptionCaption = 'Tax,Social Insurance,Health Insurance,Unemployment Insurance,Loan,Advance,Penalty,Other';
        }

        field(5; "Calculation Method"; Option)
        {
            Caption = 'Calculation Method';
            DataClassification = CustomerContent;
            OptionMembers = FixedAmount,PercentOfGross,PercentOfBase,Progressive;
            OptionCaption = 'Fixed Amount,Percent of Gross,Percent of Base,Progressive Tax';
        }

        field(6; "Default Rate"; Decimal)
        {
            Caption = 'Default Rate (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 4;
        }

        field(7; "Default Amount"; Decimal)
        {
            Caption = 'Default Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(8; "Min Amount"; Decimal)
        {
            Caption = 'Minimum Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(9; "Max Amount"; Decimal)
        {
            Caption = 'Maximum Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(10; "Is Mandatory"; Boolean)
        {
            Caption = 'Is Mandatory';
            DataClassification = CustomerContent;
        }

        field(11; "Auto Apply"; Boolean)
        {
            Caption = 'Auto Apply to Payroll';
            DataClassification = CustomerContent;
        }

        field(12; "Employer Contribution"; Decimal)
        {
            Caption = 'Employer Contribution (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 4;
        }

        field(13; "Employee Contribution"; Decimal)
        {
            Caption = 'Employee Contribution (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 4;
        }

        field(14; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(15; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(16; "Created By"; Code[50])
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
