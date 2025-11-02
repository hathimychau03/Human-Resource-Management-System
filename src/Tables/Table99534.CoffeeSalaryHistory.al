table 99534 "Coffee Salary History"
{
    Caption = 'Coffee Salary History';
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

        field(3; "Effective Date"; Date)
        {
            Caption = 'Effective Date';
            DataClassification = CustomerContent;
        }

        field(4; "Change Type"; Option)
        {
            Caption = 'Change Type';
            DataClassification = CustomerContent;
            OptionMembers = Initial,Increment,Promotion,Adjustment,Demotion,GradeChange;
            OptionCaption = 'Initial,Increment,Promotion,Adjustment,Demotion,Grade Change';
        }

        field(5; "Old Salary Grade"; Code[20])
        {
            Caption = 'Old Salary Grade';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Salary Grade".Code;
        }

        field(6; "New Salary Grade"; Code[20])
        {
            Caption = 'New Salary Grade';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Salary Grade".Code;
        }

        field(7; "Old Basic Salary"; Decimal)
        {
            Caption = 'Old Basic Salary';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(8; "New Basic Salary"; Decimal)
        {
            Caption = 'New Basic Salary';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(9; "Salary Difference"; Decimal)
        {
            Caption = 'Salary Difference';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(10; "Percentage Change"; Decimal)
        {
            Caption = 'Percentage Change (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(11; "Old Hourly Rate"; Decimal)
        {
            Caption = 'Old Hourly Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(12; "New Hourly Rate"; Decimal)
        {
            Caption = 'New Hourly Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(13; "Reason"; Text[250])
        {
            Caption = 'Reason';
            DataClassification = CustomerContent;
        }

        field(14; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(15; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }

        field(16; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(17; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(18; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Employee; "Employee Code", "Effective Date")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
        CalculateDifferences();
    end;

    trigger OnModify()
    begin
        CalculateDifferences();
    end;

    local procedure CalculateDifferences()
    begin
        "Salary Difference" := "New Basic Salary" - "Old Basic Salary";
        if "Old Basic Salary" <> 0 then
            "Percentage Change" := ("Salary Difference" / "Old Basic Salary") * 100;
    end;
}
