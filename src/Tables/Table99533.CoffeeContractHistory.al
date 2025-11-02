table 99533 "Coffee Contract History"
{
    Caption = 'Coffee Contract History';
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

        field(3; "Contract Number"; Code[30])
        {
            Caption = 'Contract Number';
            DataClassification = CustomerContent;
        }

        field(4; "Contract Type"; Option)
        {
            Caption = 'Contract Type';
            DataClassification = CustomerContent;
            OptionMembers = "Full-time","Part-time",Contract,Intern,Probation,Seasonal;
            OptionCaption = 'Full-time,Part-time,Contract,Intern,Probation,Seasonal';
        }

        field(5; "Start Date"; Date)
        {
            Caption = 'Start Date';
            DataClassification = CustomerContent;
        }

        field(6; "End Date"; Date)
        {
            Caption = 'End Date';
            DataClassification = CustomerContent;
        }

        field(7; "Position Code"; Code[20])
        {
            Caption = 'Position Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Position".Code;
        }

        field(8; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Department".Code;
        }

        field(9; "Basic Salary"; Decimal)
        {
            Caption = 'Basic Salary';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(10; "Working Hours per Week"; Decimal)
        {
            Caption = 'Working Hours per Week';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(11; "Probation Period (Days)"; Integer)
        {
            Caption = 'Probation Period (Days)';
            DataClassification = CustomerContent;
        }

        field(12; "Notice Period (Days)"; Integer)
        {
            Caption = 'Notice Period (Days)';
            DataClassification = CustomerContent;
        }

        field(13; "Contract Status"; Option)
        {
            Caption = 'Contract Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Completed,Terminated,Renewed,Cancelled;
            OptionCaption = 'Active,Completed,Terminated,Renewed,Cancelled';
        }

        field(14; "Termination Date"; Date)
        {
            Caption = 'Termination Date';
            DataClassification = CustomerContent;
        }

        field(15; "Termination Reason"; Text[250])
        {
            Caption = 'Termination Reason';
            DataClassification = CustomerContent;
        }

        field(16; "Renewed Contract Entry"; Integer)
        {
            Caption = 'Renewed Contract Entry';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Contract History"."Entry No.";
        }

        field(17; "Document Attachment"; Text[250])
        {
            Caption = 'Document Attachment Path';
            DataClassification = CustomerContent;
        }

        field(18; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(19; "Signed By Employee"; Boolean)
        {
            Caption = 'Signed By Employee';
            DataClassification = CustomerContent;
        }

        field(20; "Signed By Employer"; Boolean)
        {
            Caption = 'Signed By Employer';
            DataClassification = CustomerContent;
        }

        field(21; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(22; "Created By"; Code[50])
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
        key(Employee; "Employee Code", "Start Date")
        {
        }
        key(Status; "Contract Status")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
    end;
}
