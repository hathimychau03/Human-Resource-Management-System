table 99552 "Coffee Employee Benefit"
{
    Caption = 'Coffee Employee Benefit';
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

        field(3; "Benefit Type"; Option)
        {
            Caption = 'Benefit Type';
            DataClassification = CustomerContent;
            OptionMembers = MaternitySupport,PhoneAllowance,MealAllowance,Transportation,Housing,Education,Medical,Other;
            OptionCaption = 'Maternity Support,Phone Allowance,Meal Allowance,Transportation,Housing,Education,Medical,Other';
        }

        field(4; "Benefit Name"; Text[100])
        {
            Caption = 'Benefit Name';
            DataClassification = CustomerContent;
        }

        field(5; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        field(6; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(7; "Frequency"; Option)
        {
            Caption = 'Frequency';
            DataClassification = CustomerContent;
            OptionMembers = OneTime,Daily,Weekly,Monthly,Quarterly,Annually;
            OptionCaption = 'One Time,Daily,Weekly,Monthly,Quarterly,Annually';
        }

        field(8; "Start Date"; Date)
        {
            Caption = 'Start Date';
            DataClassification = CustomerContent;
        }

        field(9; "End Date"; Date)
        {
            Caption = 'End Date';
            DataClassification = CustomerContent;
        }

        field(10; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(11; "Total Disbursed"; Decimal)
        {
            Caption = 'Total Disbursed';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(12; "Last Disbursement Date"; Date)
        {
            Caption = 'Last Disbursement Date';
            DataClassification = CustomerContent;
        }

        field(13; "Next Disbursement Date"; Date)
        {
            Caption = 'Next Disbursement Date';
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
        key(Employee; "Employee Code", "Benefit Type")
        {
        }
        key(Active; "Employee Code", "Is Active")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
    end;
}
