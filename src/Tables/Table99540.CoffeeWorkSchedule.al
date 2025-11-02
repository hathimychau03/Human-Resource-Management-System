table 99540 "Coffee Work Schedule"
{
    Caption = 'Coffee Work Schedule';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }

        field(2; "Assignment Entry"; Integer)
        {
            Caption = 'Assignment Entry';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee Assignment"."Entry No.";
        }

        field(3; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(4; "Branch Code"; Code[20])
        {
            Caption = 'Branch Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(5; "Schedule Date"; Date)
        {
            Caption = 'Schedule Date';
            DataClassification = CustomerContent;
        }

        field(6; "Shift Code"; Code[20])
        {
            Caption = 'Shift Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Work Shift"."Shift Code";
        }

        field(7; "Shift Start Time"; Time)
        {
            Caption = 'Shift Start Time';
            DataClassification = CustomerContent;
        }

        field(8; "Shift End Time"; Time)
        {
            Caption = 'Shift End Time';
            DataClassification = CustomerContent;
        }

        field(9; "Break Start Time"; Time)
        {
            Caption = 'Break Start Time';
            DataClassification = CustomerContent;
        }

        field(10; "Break End Time"; Time)
        {
            Caption = 'Break End Time';
            DataClassification = CustomerContent;
        }

        field(11; "Planned Hours"; Decimal)
        {
            Caption = 'Planned Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(12; "Schedule Status"; Option)
        {
            Caption = 'Schedule Status';
            DataClassification = CustomerContent;
            OptionMembers = Draft,Published,Confirmed,Modified,Cancelled;
            OptionCaption = 'Draft,Published,Confirmed,Modified,Cancelled';
        }

        field(13; "Is Overtime"; Boolean)
        {
            Caption = 'Is Overtime Shift';
            DataClassification = CustomerContent;
        }

        field(14; "Is Holiday"; Boolean)
        {
            Caption = 'Is Holiday';
            DataClassification = CustomerContent;
        }

        field(15; "Holiday Name"; Text[100])
        {
            Caption = 'Holiday Name';
            DataClassification = CustomerContent;
        }

        field(16; "Substitute For"; Code[20])
        {
            Caption = 'Substitute For Employee';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(17; "Notes"; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(18; "Published Date"; DateTime)
        {
            Caption = 'Published Date';
            DataClassification = CustomerContent;
        }

        field(19; "Published By"; Code[50])
        {
            Caption = 'Published By';
            DataClassification = CustomerContent;
        }

        field(20; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(21; "Created By"; Code[50])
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
        key(Employee; "Employee Code", "Schedule Date")
        {
        }
        key(Branch; "Branch Code", "Schedule Date")
        {
        }
        key(Date; "Schedule Date", "Branch Code")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
    end;
}
