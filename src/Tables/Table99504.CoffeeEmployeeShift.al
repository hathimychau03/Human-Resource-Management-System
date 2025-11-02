table 99504 "Coffee Employee Shift"
{
    Caption = 'Coffee Employee Shift Assignment';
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

        field(3; "Shift Code"; Code[20])
        {
            Caption = 'Shift Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Work Shift"."Shift Code";
        }

        field(4; "Work Date"; Date)
        {
            Caption = 'Work Date';
            DataClassification = CustomerContent;
        }

        field(5; "Store Code"; Code[20])
        {
            Caption = 'Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(6; "Planned Start Time"; Time)
        {
            Caption = 'Planned Start Time';
            DataClassification = CustomerContent;
        }

        field(7; "Planned End Time"; Time)
        {
            Caption = 'Planned End Time';
            DataClassification = CustomerContent;
        }

        field(8; "Actual Start Time"; Time)
        {
            Caption = 'Actual Start Time';
            DataClassification = CustomerContent;
        }

        field(9; "Actual End Time"; Time)
        {
            Caption = 'Actual End Time';
            DataClassification = CustomerContent;
        }

        field(10; "Break Start Time"; Time)
        {
            Caption = 'Break Start Time';
            DataClassification = CustomerContent;
        }

        field(11; "Break End Time"; Time)
        {
            Caption = 'Break End Time';
            DataClassification = CustomerContent;
        }

        field(12; "Planned Hours"; Decimal)
        {
            Caption = 'Planned Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(13; "Actual Hours"; Decimal)
        {
            Caption = 'Actual Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(14; "Overtime Hours"; Decimal)
        {
            Caption = 'Overtime Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(15; "Late Minutes"; Integer)
        {
            Caption = 'Late Minutes';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(16; "Early Leave Minutes"; Integer)
        {
            Caption = 'Early Leave Minutes';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(17; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Scheduled,CheckedIn,OnBreak,CheckedOut,Absent,Completed;
            OptionCaption = 'Scheduled,Checked In,On Break,Checked Out,Absent,Completed';
        }

        field(18; "Assignment Type"; Option)
        {
            Caption = 'Assignment Type';
            DataClassification = CustomerContent;
            OptionMembers = Regular,Overtime,Holiday,Substitute;
            OptionCaption = 'Regular,Overtime,Holiday,Substitute';
        }

        field(19; "Substitute For"; Code[20])
        {
            Caption = 'Substitute For';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(20; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(21; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }

        field(22; "Is Holiday"; Boolean)
        {
            Caption = 'Is Holiday';
            DataClassification = CustomerContent;
        }

        field(23; "Holiday Rate"; Decimal)
        {
            Caption = 'Holiday Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(24; "Notes"; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(25; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(26; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }

        field(27; "Modified Date"; Date)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
        }

        field(28; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(Employee; "Employee Code", "Work Date")
        {
        }

        key(Shift; "Shift Code", "Work Date")
        {
        }

        key(Store; "Store Code", "Work Date", Status)
        {
        }

        key(Date; "Work Date", "Employee Code")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
        "Created By" := UserId;
        CalculateHours();
    end;

    trigger OnModify()
    begin
        "Modified Date" := Today;
        "Modified By" := UserId;
        CalculateHours();
    end;

    local procedure CalculateHours()
    var
        PlannedStartDateTime: DateTime;
        PlannedEndDateTime: DateTime;
        ActualStartDateTime: DateTime;
        ActualEndDateTime: DateTime;
    begin
        // Calculate Planned Hours
        if ("Planned Start Time" <> 0T) and ("Planned End Time" <> 0T) then begin
            PlannedStartDateTime := CreateDateTime("Work Date", "Planned Start Time");
            PlannedEndDateTime := CreateDateTime("Work Date", "Planned End Time");

            if "Planned End Time" < "Planned Start Time" then
                PlannedEndDateTime := CreateDateTime(CalcDate('+1D', "Work Date"), "Planned End Time");

            "Planned Hours" := Round((PlannedEndDateTime - PlannedStartDateTime) / 3600000, 0.01);
        end;

        // Calculate Actual Hours and Overtime
        if ("Actual Start Time" <> 0T) and ("Actual End Time" <> 0T) then begin
            ActualStartDateTime := CreateDateTime("Work Date", "Actual Start Time");
            ActualEndDateTime := CreateDateTime("Work Date", "Actual End Time");

            if "Actual End Time" < "Actual Start Time" then
                ActualEndDateTime := CreateDateTime(CalcDate('+1D', "Work Date"), "Actual End Time");

            "Actual Hours" := Round((ActualEndDateTime - ActualStartDateTime) / 3600000, 0.01);

            // Calculate Overtime
            if "Actual Hours" > "Planned Hours" then
                "Overtime Hours" := "Actual Hours" - "Planned Hours"
            else
                "Overtime Hours" := 0;

            // Calculate Late Minutes
            if "Actual Start Time" > "Planned Start Time" then
                "Late Minutes" := Round((CreateDateTime("Work Date", "Actual Start Time") - CreateDateTime("Work Date", "Planned Start Time")) / 60000, 1)
            else
                "Late Minutes" := 0;

            // Calculate Early Leave Minutes
            if "Actual End Time" < "Planned End Time" then
                "Early Leave Minutes" := Round((CreateDateTime("Work Date", "Planned End Time") - CreateDateTime("Work Date", "Actual End Time")) / 60000, 1)
            else
                "Early Leave Minutes" := 0;
        end;
    end;
}