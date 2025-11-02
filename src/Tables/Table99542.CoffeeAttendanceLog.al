table 99542 "Coffee Attendance Log"
{
    Caption = 'Coffee Attendance Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }

        field(2; "Attendance Day Entry"; Integer)
        {
            Caption = 'Attendance Day Entry';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Attendance Day"."Entry No.";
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

        field(5; "Log Date"; Date)
        {
            Caption = 'Log Date';
            DataClassification = CustomerContent;
        }

        field(6; "Log Time"; Time)
        {
            Caption = 'Log Time';
            DataClassification = CustomerContent;
        }

        field(7; "Log DateTime"; DateTime)
        {
            Caption = 'Log Date Time';
            DataClassification = CustomerContent;
        }

        field(8; "Log Type"; Option)
        {
            Caption = 'Log Type';
            DataClassification = CustomerContent;
            OptionMembers = CheckIn,CheckOut,BreakStart,BreakEnd;
            OptionCaption = 'Check In,Check Out,Break Start,Break End';
        }

        field(9; "Check Method"; Option)
        {
            Caption = 'Check Method';
            DataClassification = CustomerContent;
            OptionMembers = Mobile,FaceID,Fingerprint,Manual,QRCode,Web;
            OptionCaption = 'Mobile App,Face ID,Fingerprint,Manual,QR Code,Web';
        }

        field(10; "GPS Latitude"; Decimal)
        {
            Caption = 'GPS Latitude';
            DataClassification = CustomerContent;
            DecimalPlaces = 6 : 6;
        }

        field(11; "GPS Longitude"; Decimal)
        {
            Caption = 'GPS Longitude';
            DataClassification = CustomerContent;
            DecimalPlaces = 6 : 6;
        }

        field(12; "GPS Accuracy (m)"; Decimal)
        {
            Caption = 'GPS Accuracy (meters)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(13; "Distance from Branch (m)"; Decimal)
        {
            Caption = 'Distance from Branch (meters)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(14; "Is Valid Location"; Boolean)
        {
            Caption = 'Is Valid Location';
            DataClassification = CustomerContent;
        }

        field(15; "Device ID"; Text[100])
        {
            Caption = 'Device ID';
            DataClassification = CustomerContent;
        }

        field(16; "Device Model"; Text[100])
        {
            Caption = 'Device Model';
            DataClassification = CustomerContent;
        }

        field(17; "App Version"; Text[20])
        {
            Caption = 'App Version';
            DataClassification = CustomerContent;
        }

        field(18; "IP Address"; Text[50])
        {
            Caption = 'IP Address';
            DataClassification = CustomerContent;
        }

        field(19; "Photo"; Blob)
        {
            Caption = 'Attendance Photo';
            DataClassification = CustomerContent;
        }

        field(20; "Verification Status"; Option)
        {
            Caption = 'Verification Status';
            DataClassification = CustomerContent;
            OptionMembers = Pending,Verified,Failed,ManualOverride;
            OptionCaption = 'Pending,Verified,Failed,Manual Override';
        }

        field(21; "Verification Score"; Decimal)
        {
            Caption = 'Verification Score (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(22; "Is Manual Entry"; Boolean)
        {
            Caption = 'Is Manual Entry';
            DataClassification = CustomerContent;
        }

        field(23; "Manual Entry By"; Code[50])
        {
            Caption = 'Manual Entry By';
            DataClassification = CustomerContent;
        }

        field(24; "Manual Entry Reason"; Text[250])
        {
            Caption = 'Manual Entry Reason';
            DataClassification = CustomerContent;
        }

        field(25; "Sync Status"; Option)
        {
            Caption = 'Sync Status';
            DataClassification = CustomerContent;
            OptionMembers = Pending,Synced,Failed;
            OptionCaption = 'Pending,Synced,Failed';
        }

        field(26; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(DayEntry; "Attendance Day Entry", "Log Type")
        {
        }
        key(Employee; "Employee Code", "Log Date", "Log Time")
        {
        }
        key(DateTime; "Log DateTime")
        {
        }
    }
}
