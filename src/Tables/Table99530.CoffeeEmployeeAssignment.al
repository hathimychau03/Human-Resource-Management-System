table 99530 "Coffee Employee Assignment"
{
    Caption = 'Coffee Employee Assignment';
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

        field(3; "Branch Code"; Code[20])
        {
            Caption = 'Branch Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(4; "Branch Employee Code"; Code[20])
        {
            Caption = 'Branch Employee Code';
            DataClassification = CustomerContent;
        }

        field(5; "Assignment Date"; Date)
        {
            Caption = 'Assignment Date';
            DataClassification = CustomerContent;
        }

        field(6; "Effective From"; Date)
        {
            Caption = 'Effective From';
            DataClassification = CustomerContent;
        }

        field(7; "Effective To"; Date)
        {
            Caption = 'Effective To';
            DataClassification = CustomerContent;
        }

        field(8; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Department".Code;
        }

        field(9; "Position Code"; Code[20])
        {
            Caption = 'Position Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Position".Code;
        }

        field(10; "Salary Grade Code"; Code[20])
        {
            Caption = 'Salary Grade Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Salary Grade".Code;
        }

        field(11; "Assignment Type"; Option)
        {
            Caption = 'Assignment Type';
            DataClassification = CustomerContent;
            OptionMembers = Initial,Transfer,Promotion,Demotion,Temporary;
            OptionCaption = 'Initial,Transfer,Promotion,Demotion,Temporary';
        }

        field(12; "Reason"; Text[250])
        {
            Caption = 'Reason';
            DataClassification = CustomerContent;
        }

        field(13; "Is Current"; Boolean)
        {
            Caption = 'Is Current Assignment';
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

        field(16; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }

        field(17; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Employee; "Employee Code", "Effective From")
        {
        }
        key(Branch; "Branch Code", "Employee Code")
        {
        }
        key(Current; "Employee Code", "Is Current")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
    end;
}
