table 99503 "Coffee Work Shift"
{
    Caption = 'Coffee Work Shift';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Shift Code"; Code[20])
        {
            Caption = 'Shift Code';
            DataClassification = CustomerContent;
        }

        field(2; "Shift Name"; Text[100])
        {
            Caption = 'Shift Name';
            DataClassification = CustomerContent;
        }

        field(3; "Store Code"; Code[20])
        {
            Caption = 'Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(4; "Start Time"; Time)
        {
            Caption = 'Start Time';
            DataClassification = CustomerContent;
        }

        field(5; "End Time"; Time)
        {
            Caption = 'End Time';
            DataClassification = CustomerContent;
        }

        field(6; "Break Start Time"; Time)
        {
            Caption = 'Break Start Time';
            DataClassification = CustomerContent;
        }

        field(7; "Break End Time"; Time)
        {
            Caption = 'Break End Time';
            DataClassification = CustomerContent;
        }

        field(8; "Work Hours"; Decimal)
        {
            Caption = 'Work Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(9; "Break Hours"; Decimal)
        {
            Caption = 'Break Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(10; "Net Work Hours"; Decimal)
        {
            Caption = 'Net Work Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(11; "Monday"; Boolean)
        {
            Caption = 'Monday';
            DataClassification = CustomerContent;
        }

        field(12; "Tuesday"; Boolean)
        {
            Caption = 'Tuesday';
            DataClassification = CustomerContent;
        }

        field(13; "Wednesday"; Boolean)
        {
            Caption = 'Wednesday';
            DataClassification = CustomerContent;
        }

        field(14; "Thursday"; Boolean)
        {
            Caption = 'Thursday';
            DataClassification = CustomerContent;
        }

        field(15; "Friday"; Boolean)
        {
            Caption = 'Friday';
            DataClassification = CustomerContent;
        }

        field(16; "Saturday"; Boolean)
        {
            Caption = 'Saturday';
            DataClassification = CustomerContent;
        }

        field(17; "Sunday"; Boolean)
        {
            Caption = 'Sunday';
            DataClassification = CustomerContent;
        }

        field(18; "Max Employees"; Integer)
        {
            Caption = 'Maximum Employees';
            DataClassification = CustomerContent;
        }

        field(19; "Min Employees"; Integer)
        {
            Caption = 'Minimum Employees';
            DataClassification = CustomerContent;
        }

        field(20; "Overtime Rate"; Decimal)
        {
            Caption = 'Overtime Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            InitValue = 1.5;
        }

        field(21; "Holiday Rate"; Decimal)
        {
            Caption = 'Holiday Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            InitValue = 2.0;
        }

        field(22; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Inactive;
            OptionCaption = 'Active,Inactive';
        }

        field(23; "Allow Late Check-in (min)"; Integer)
        {
            Caption = 'Allow Late Check-in (minutes)';
            DataClassification = CustomerContent;
            InitValue = 15;
        }

        field(24; "Allow Early Check-out (min)"; Integer)
        {
            Caption = 'Allow Early Check-out (minutes)';
            DataClassification = CustomerContent;
            InitValue = 15;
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
    }

    keys
    {
        key(PK; "Shift Code")
        {
            Clustered = true;
        }

        key(Store; "Store Code", "Start Time")
        {
        }

        key(Time; "Start Time", "End Time")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
        "Created By" := UserId;
        CalculateWorkHours();
    end;

    trigger OnModify()
    begin
        CalculateWorkHours();
    end;

    local procedure CalculateWorkHours()
    var
        StartDateTime: DateTime;
        EndDateTime: DateTime;
        BreakStartDateTime: DateTime;
        BreakEndDateTime: DateTime;
    begin
        if ("Start Time" <> 0T) and ("End Time" <> 0T) then begin
            StartDateTime := CreateDateTime(Today, "Start Time");
            EndDateTime := CreateDateTime(Today, "End Time");

            if "End Time" < "Start Time" then
                EndDateTime := CreateDateTime(CalcDate('+1D', Today), "End Time");

            "Work Hours" := Round((EndDateTime - StartDateTime) / 3600000, 0.01);

            if ("Break Start Time" <> 0T) and ("Break End Time" <> 0T) then begin
                BreakStartDateTime := CreateDateTime(Today, "Break Start Time");
                BreakEndDateTime := CreateDateTime(Today, "Break End Time");

                if "Break End Time" < "Break Start Time" then
                    BreakEndDateTime := CreateDateTime(CalcDate('+1D', Today), "Break End Time");

                "Break Hours" := Round((BreakEndDateTime - BreakStartDateTime) / 3600000, 0.01);
            end else
                "Break Hours" := 0;

            "Net Work Hours" := "Work Hours" - "Break Hours";
        end;
    end;
}