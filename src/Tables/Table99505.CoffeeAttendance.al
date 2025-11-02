table 99505 "Coffee Attendance"
{
    Caption = 'Coffee Attendance';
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

        field(3; "Store Code"; Code[20])
        {
            Caption = 'Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(4; "Attendance Date"; Date)
        {
            Caption = 'Attendance Date';
            DataClassification = CustomerContent;
        }

        field(5; "Attendance Time"; Time)
        {
            Caption = 'Attendance Time';
            DataClassification = CustomerContent;
        }

        field(6; "Attendance Type"; Option)
        {
            Caption = 'Attendance Type';
            DataClassification = CustomerContent;
            OptionMembers = CheckIn,CheckOut,BreakStart,BreakEnd;
            OptionCaption = 'Check In,Check Out,Break Start,Break End';
        }

        field(7; "Check Method"; Option)
        {
            Caption = 'Check Method';
            DataClassification = CustomerContent;
            OptionMembers = Mobile,FaceID,Fingerprint,Manual,QRCode;
            OptionCaption = 'Mobile App,Face ID,Fingerprint,Manual,QR Code';
        }

        field(8; "GPS Latitude"; Decimal)
        {
            Caption = 'GPS Latitude';
            DataClassification = CustomerContent;
            DecimalPlaces = 6 : 6;
        }

        field(9; "GPS Longitude"; Decimal)
        {
            Caption = 'GPS Longitude';
            DataClassification = CustomerContent;
            DecimalPlaces = 6 : 6;
        }

        field(10; "GPS Accuracy (m)"; Decimal)
        {
            Caption = 'GPS Accuracy (meters)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(11; "Distance from Store (m)"; Decimal)
        {
            Caption = 'Distance from Store (meters)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(12; "Device ID"; Text[100])
        {
            Caption = 'Device ID';
            DataClassification = CustomerContent;
        }

        field(13; "Device Model"; Text[100])
        {
            Caption = 'Device Model';
            DataClassification = CustomerContent;
        }

        field(14; "App Version"; Text[20])
        {
            Caption = 'App Version';
            DataClassification = CustomerContent;
        }

        field(15; "IP Address"; Text[50])
        {
            Caption = 'IP Address';
            DataClassification = CustomerContent;
        }

        field(16; "Photo"; Blob)
        {
            Caption = 'Attendance Photo';
            DataClassification = CustomerContent;
        }

        field(17; "Verification Status"; Option)
        {
            Caption = 'Verification Status';
            DataClassification = CustomerContent;
            OptionMembers = Pending,Verified,Failed,ManualOverride;
            OptionCaption = 'Pending,Verified,Failed,Manual Override';
        }

        field(18; "Verification Score"; Decimal)
        {
            Caption = 'Verification Score (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(19; "Is Valid Location"; Boolean)
        {
            Caption = 'Is Valid Location';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(20; "Shift Assignment Entry"; Integer)
        {
            Caption = 'Shift Assignment Entry';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee Shift"."Entry No.";
        }

        field(21; "Exception Type"; Option)
        {
            Caption = 'Exception Type';
            DataClassification = CustomerContent;
            OptionMembers = None,Late,EarlyLeave,MissedCheckIn,MissedCheckOut,LocationViolation;
            OptionCaption = 'None,Late,Early Leave,Missed Check In,Missed Check Out,Location Violation';
        }

        field(22; "Exception Reason"; Text[250])
        {
            Caption = 'Exception Reason';
            DataClassification = CustomerContent;
        }

        field(23; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(24; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }

        field(25; "Manager Notes"; Text[250])
        {
            Caption = 'Manager Notes';
            DataClassification = CustomerContent;
        }

        field(26; "Sync Status"; Option)
        {
            Caption = 'Sync Status';
            DataClassification = CustomerContent;
            OptionMembers = Pending,Synced,Failed;
            OptionCaption = 'Pending,Synced,Failed';
        }

        field(27; "Sync Date Time"; DateTime)
        {
            Caption = 'Sync Date Time';
            DataClassification = CustomerContent;
        }

        field(28; "Created Date Time"; DateTime)
        {
            Caption = 'Created Date Time';
            DataClassification = CustomerContent;
        }

        field(29; "Modified Date Time"; DateTime)
        {
            Caption = 'Modified Date Time';
            DataClassification = CustomerContent;
        }

        field(30; "Created By"; Code[50])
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

        key(Employee; "Employee Code", "Attendance Date", "Attendance Time")
        {
        }

        key(Store; "Store Code", "Attendance Date")
        {
        }

        key(DateTime; "Attendance Date", "Attendance Time")
        {
        }

        key(Sync; "Sync Status", "Created Date Time")
        {
        }

        key(Exception; "Exception Type", "Attendance Date")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date Time" := CurrentDateTime;
        "Created By" := UserId;
        "Sync Status" := "Sync Status"::Pending;
        ValidateLocation();
        CheckForExceptions();
    end;

    trigger OnModify()
    begin
        "Modified Date Time" := CurrentDateTime;
    end;

    local procedure ValidateLocation()
    var
        CoffeeStore: Record "Coffee Store";
        Distance: Decimal;
    begin
        if CoffeeStore.Get("Store Code") then begin
            if ("GPS Latitude" <> 0) and ("GPS Longitude" <> 0) and
               (CoffeeStore."GPS Latitude" <> 0) and (CoffeeStore."GPS Longitude" <> 0) then begin
                Distance := CalculateDistance("GPS Latitude", "GPS Longitude",
                                             CoffeeStore."GPS Latitude", CoffeeStore."GPS Longitude");
                "Distance from Store (m)" := Distance;
                "Is Valid Location" := Distance <= CoffeeStore."Check-in Radius (m)";

                if not "Is Valid Location" then
                    "Exception Type" := "Exception Type"::LocationViolation;
            end;
        end;
    end;

    local procedure CheckForExceptions()
    var
        EmployeeShift: Record "Coffee Employee Shift";
        PlannedTime: Time;
        ActualTime: Time;
        TimeDifference: Integer;
    begin
        // Find corresponding shift assignment
        EmployeeShift.SetRange("Employee Code", "Employee Code");
        EmployeeShift.SetRange("Work Date", "Attendance Date");
        EmployeeShift.SetRange(Status, EmployeeShift.Status::Scheduled, EmployeeShift.Status::CheckedIn);

        if EmployeeShift.FindFirst() then begin
            "Shift Assignment Entry" := EmployeeShift."Entry No.";

            case "Attendance Type" of
                "Attendance Type"::CheckIn:
                    begin
                        PlannedTime := EmployeeShift."Planned Start Time";
                        ActualTime := "Attendance Time";
                        TimeDifference := Round((CreateDateTime("Attendance Date", ActualTime) -
                                               CreateDateTime("Attendance Date", PlannedTime)) / 60000, 1);

                        if TimeDifference > 0 then begin
                            "Exception Type" := "Exception Type"::Late;
                            "Exception Reason" := StrSubstNo('Late by %1 minutes', TimeDifference);
                        end;
                    end;

                "Attendance Type"::CheckOut:
                    begin
                        PlannedTime := EmployeeShift."Planned End Time";
                        ActualTime := "Attendance Time";
                        TimeDifference := Round((CreateDateTime("Attendance Date", PlannedTime) -
                                               CreateDateTime("Attendance Date", ActualTime)) / 60000, 1);

                        if TimeDifference > 0 then begin
                            "Exception Type" := "Exception Type"::EarlyLeave;
                            "Exception Reason" := StrSubstNo('Early leave by %1 minutes', TimeDifference);
                        end;
                    end;
            end;
        end;
    end;

    local procedure CalculateDistance(Lat1: Decimal; Lon1: Decimal; Lat2: Decimal; Lon2: Decimal): Decimal
    var
        dLat: Decimal;
        dLon: Decimal;
        Distance: Decimal;
    begin
        // Simplified distance calculation using Euclidean distance
        // Convert degrees to approximate meters (1 degree ≈ 111000 meters)
        dLat := (Lat2 - Lat1) * 111000;
        dLon := (Lon2 - Lon1) * 111000;

        // Calculate approximate distance using simplified calculation
        Distance := Abs(dLat) + Abs(dLon); // Manhattan distance approximation

        exit(Distance);
    end;
}