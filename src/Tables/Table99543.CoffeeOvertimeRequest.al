table 99543 "Coffee Overtime Request"
{
    Caption = 'Coffee Overtime Request';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Request No."; Code[20])
        {
            Caption = 'Request No.';
            DataClassification = CustomerContent;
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

        field(4; "Request Date"; Date)
        {
            Caption = 'Request Date';
            DataClassification = CustomerContent;
        }

        field(5; "Overtime Date"; Date)
        {
            Caption = 'Overtime Date';
            DataClassification = CustomerContent;
        }

        field(6; "Start Time"; Time)
        {
            Caption = 'Start Time';
            DataClassification = CustomerContent;
        }

        field(7; "End Time"; Time)
        {
            Caption = 'End Time';
            DataClassification = CustomerContent;
        }

        field(8; "Requested Hours"; Decimal)
        {
            Caption = 'Requested Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(9; "Approved Hours"; Decimal)
        {
            Caption = 'Approved Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(10; "Actual Hours"; Decimal)
        {
            Caption = 'Actual Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(11; "Overtime Type"; Option)
        {
            Caption = 'Overtime Type';
            DataClassification = CustomerContent;
            OptionMembers = Weekday,Weekend,Holiday,Night;
            OptionCaption = 'Weekday,Weekend,Holiday,Night Shift';
        }

        field(12; "Rate Multiplier"; Decimal)
        {
            Caption = 'Rate Multiplier';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            InitValue = 1.5;
        }

        field(13; "Reason"; Text[250])
        {
            Caption = 'Reason';
            DataClassification = CustomerContent;
        }

        field(14; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Draft,Submitted,Approved,Rejected,Completed,Cancelled;
            OptionCaption = 'Draft,Submitted,Approved,Rejected,Completed,Cancelled';
        }

        field(15; "Submitted Date"; DateTime)
        {
            Caption = 'Submitted Date';
            DataClassification = CustomerContent;
        }

        field(16; "Submitted By"; Code[50])
        {
            Caption = 'Submitted By';
            DataClassification = CustomerContent;
        }

        field(17; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(18; "Approval Date"; DateTime)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }

        field(19; "Rejection Reason"; Text[250])
        {
            Caption = 'Rejection Reason';
            DataClassification = CustomerContent;
        }

        field(20; "Attendance Day Entry"; Integer)
        {
            Caption = 'Attendance Day Entry';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Attendance Day"."Entry No.";
        }

        field(21; "Processed for Payroll"; Boolean)
        {
            Caption = 'Processed for Payroll';
            DataClassification = CustomerContent;
        }

        field(22; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(23; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(24; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Request No.")
        {
            Clustered = true;
        }
        key(Employee; "Employee Code", "Overtime Date")
        {
        }
        key(Status; "Status")
        {
        }
        key(Payroll; "Employee Code", "Processed for Payroll", "Overtime Date")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
    end;
}
