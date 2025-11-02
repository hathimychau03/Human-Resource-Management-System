table 99541 "Coffee Attendance Day"
{
    Caption = 'Coffee Attendance Day';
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

        field(4; "Attendance Date"; Date)
        {
            Caption = 'Attendance Date';
            DataClassification = CustomerContent;
        }

        field(5; "Schedule Entry"; Integer)
        {
            Caption = 'Schedule Entry';
            DataClassification = CustomerContent;
            // TableRelation = "Coffee Work Schedule"."Entry No."; // Table merged into Employee Shift
        }

        field(6; "Shift Code"; Code[20])
        {
            Caption = 'Shift Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Work Shift"."Shift Code";
        }

        field(7; "Check In Time"; Time)
        {
            Caption = 'Check In Time';
            DataClassification = CustomerContent;
        }

        field(8; "Check Out Time"; Time)
        {
            Caption = 'Check Out Time';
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

        field(11; "Scheduled Start Time"; Time)
        {
            Caption = 'Scheduled Start Time';
            DataClassification = CustomerContent;
        }

        field(12; "Scheduled End Time"; Time)
        {
            Caption = 'Scheduled End Time';
            DataClassification = CustomerContent;
        }

        field(13; "Late Minutes"; Integer)
        {
            Caption = 'Late Minutes';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(14; "Early Leave Minutes"; Integer)
        {
            Caption = 'Early Leave Minutes';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(15; "Break Overtime Minutes"; Integer)
        {
            Caption = 'Break Overtime Minutes';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(16; "Total Work Hours"; Decimal)
        {
            Caption = 'Total Work Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(17; "Regular Hours"; Decimal)
        {
            Caption = 'Regular Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(18; "Overtime Hours"; Decimal)
        {
            Caption = 'Overtime Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(19; "Night Shift Hours"; Decimal)
        {
            Caption = 'Night Shift Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(20; "Is Holiday"; Boolean)
        {
            Caption = 'Is Holiday';
            DataClassification = CustomerContent;
        }

        field(21; "Attendance Status"; Option)
        {
            Caption = 'Attendance Status';
            DataClassification = CustomerContent;
            OptionMembers = Present,Absent,Late,EarlyLeave,OnLeave,Holiday,Weekend;
            OptionCaption = 'Present,Absent,Late,Early Leave,On Leave,Holiday,Weekend';
        }

        field(22; "Has Check In"; Boolean)
        {
            Caption = 'Has Check In';
            DataClassification = CustomerContent;
        }

        field(23; "Has Check Out"; Boolean)
        {
            Caption = 'Has Check Out';
            DataClassification = CustomerContent;
        }

        field(24; "Exception Type"; Option)
        {
            Caption = 'Exception Type';
            DataClassification = CustomerContent;
            OptionMembers = None,Late,EarlyLeave,MissedCheckIn,MissedCheckOut,LocationViolation,Unapproved;
            OptionCaption = 'None,Late,Early Leave,Missed Check In,Missed Check Out,Location Violation,Unapproved';
        }

        field(25; "Exception Approved"; Boolean)
        {
            Caption = 'Exception Approved';
            DataClassification = CustomerContent;
        }

        field(26; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(27; "Approval Date"; DateTime)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }

        field(28; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(29; "Processed for Payroll"; Boolean)
        {
            Caption = 'Processed for Payroll';
            DataClassification = CustomerContent;
        }

        // ===== OVERTIME REQUEST FIELDS (MERGED) =====
        field(200; "Overtime Requested"; Boolean)
        {
            Caption = 'Overtime Requested';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        field(201; "Overtime Type"; Option)
        {
            Caption = 'Overtime Type';
            DataClassification = CustomerContent;
            OptionMembers = " ",Weekday,Weekend,Holiday,"Night Shift";
            OptionCaption = ' ,Weekday,Weekend,Holiday,Night Shift';
        }

        field(202; "Overtime Hours Requested"; Decimal)
        {
            Caption = 'Overtime Hours Requested';
            DataClassification = CustomerContent;
            MinValue = 0;
        }

        field(203; "Overtime Hours Approved"; Decimal)
        {
            Caption = 'Overtime Hours Approved';
            DataClassification = CustomerContent;
            MinValue = 0;
        }

        field(204; "Overtime Hours Actual"; Decimal)
        {
            Caption = 'Overtime Hours Actual';
            DataClassification = CustomerContent;
            MinValue = 0;
        }

        field(205; "Overtime Status"; Option)
        {
            Caption = 'Overtime Status';
            DataClassification = CustomerContent;
            OptionMembers = " ",Submitted,Approved,Rejected,Completed,Cancelled;
            OptionCaption = ' ,Submitted,Approved,Rejected,Completed,Cancelled';
        }

        field(206; "Overtime Reason"; Text[250])
        {
            Caption = 'Overtime Reason';
            DataClassification = CustomerContent;
        }

        field(207; "Overtime Rate Multiplier"; Decimal)
        {
            Caption = 'Overtime Rate Multiplier';
            DataClassification = CustomerContent;
            InitValue = 1.5;
            MinValue = 1.0;
        }

        field(208; "Overtime Approved By"; Code[50])
        {
            Caption = 'Overtime Approved By';
            DataClassification = CustomerContent;
        }

        field(209; "Overtime Approval Date"; DateTime)
        {
            Caption = 'Overtime Approval Date';
            DataClassification = CustomerContent;
        }

        field(210; "Overtime Rejection Reason"; Text[250])
        {
            Caption = 'Overtime Rejection Reason';
            DataClassification = CustomerContent;
        }

        field(30; "Created Date"; DateTime)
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
        key(Employee; "Employee Code", "Attendance Date")
        {
        }
        key(Branch; "Branch Code", "Attendance Date")
        {
        }
        key(Date; "Attendance Date")
        {
        }
        key(Payroll; "Employee Code", "Processed for Payroll", "Attendance Date")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
    end;
}
