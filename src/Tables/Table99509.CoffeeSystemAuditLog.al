table 99509 "Coffee System Audit Log"
{
    Caption = 'Coffee System Audit Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }

        field(2; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = CustomerContent;
        }

        field(3; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(4; "Action Type"; Option)
        {
            Caption = 'Action Type';
            DataClassification = CustomerContent;
            OptionMembers = Login,Logout,Create,Update,Delete,View,Export,Import,CheckIn,CheckOut;
            OptionCaption = 'Login,Logout,Create,Update,Delete,View,Export,Import,Check In,Check Out';
        }

        field(5; "Table Name"; Text[100])
        {
            Caption = 'Table Name';
            DataClassification = CustomerContent;
        }

        field(6; "Record ID"; Text[100])
        {
            Caption = 'Record ID';
            DataClassification = CustomerContent;
        }

        field(7; "Field Name"; Text[100])
        {
            Caption = 'Field Name';
            DataClassification = CustomerContent;
        }

        field(8; "Old Value"; Text[250])
        {
            Caption = 'Old Value';
            DataClassification = CustomerContent;
        }

        field(9; "New Value"; Text[250])
        {
            Caption = 'New Value';
            DataClassification = CustomerContent;
        }

        field(10; "Description"; Text[500])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        field(11; "IP Address"; Text[50])
        {
            Caption = 'IP Address';
            DataClassification = CustomerContent;
        }

        field(12; "Device Info"; Text[250])
        {
            Caption = 'Device Info';
            DataClassification = CustomerContent;
        }

        field(13; "Browser Info"; Text[250])
        {
            Caption = 'Browser Info';
            DataClassification = CustomerContent;
        }

        field(14; "Session ID"; Text[100])
        {
            Caption = 'Session ID';
            DataClassification = CustomerContent;
        }

        field(15; "Module"; Text[50])
        {
            Caption = 'Module';
            DataClassification = CustomerContent;
        }

        field(16; "Function"; Text[100])
        {
            Caption = 'Function';
            DataClassification = CustomerContent;
        }

        field(17; "Result"; Option)
        {
            Caption = 'Result';
            DataClassification = CustomerContent;
            OptionMembers = Success,Failed,Warning;
            OptionCaption = 'Success,Failed,Warning';
        }

        field(18; "Error Message"; Text[500])
        {
            Caption = 'Error Message';
            DataClassification = CustomerContent;
        }

        field(19; "Execution Time (ms)"; Integer)
        {
            Caption = 'Execution Time (milliseconds)';
            DataClassification = CustomerContent;
        }

        field(20; "Date Time"; DateTime)
        {
            Caption = 'Date Time';
            DataClassification = CustomerContent;
        }

        field(21; "Store Code"; Code[20])
        {
            Caption = 'Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(22; "Risk Level"; Option)
        {
            Caption = 'Risk Level';
            DataClassification = CustomerContent;
            OptionMembers = Low,Medium,High,Critical;
            OptionCaption = 'Low,Medium,High,Critical';
        }

        field(23; "Requires Review"; Boolean)
        {
            Caption = 'Requires Review';
            DataClassification = CustomerContent;
        }

        field(24; "Reviewed By"; Code[50])
        {
            Caption = 'Reviewed By';
            DataClassification = CustomerContent;
        }

        field(25; "Review Date"; DateTime)
        {
            Caption = 'Review Date';
            DataClassification = CustomerContent;
        }

        field(26; "Review Notes"; Text[500])
        {
            Caption = 'Review Notes';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(User; "User ID", "Date Time")
        {
        }

        key(Action; "Action Type", "Date Time")
        {
        }

        key(DateTime; "Date Time")
        {
        }

        key(Table; "Table Name", "Record ID")
        {
        }

        key(Risk; "Risk Level", "Requires Review")
        {
        }
    }

    trigger OnInsert()
    begin
        if "Date Time" = 0DT then
            "Date Time" := CurrentDateTime;
    end;

    procedure LogAction(ActionType: Option; TableName: Text; RecordID: Text; Description: Text)
    begin
        Init();
        "Action Type" := ActionType;
        "Table Name" := TableName;
        "Record ID" := RecordID;
        "Description" := Description;
        "User ID" := UserId;
        SetRiskLevel();
        Insert();
    end;

    procedure LogFieldChange(ActionType: Option; TableName: Text; RecordID: Text; FieldName: Text; OldValue: Text; NewValue: Text)
    begin
        Init();
        "Action Type" := ActionType;
        "Table Name" := TableName;
        "Record ID" := RecordID;
        "Field Name" := FieldName;
        "Old Value" := OldValue;
        "New Value" := NewValue;
        "User ID" := UserId;
        "Description" := StrSubstNo('Field %1 changed from "%2" to "%3"', FieldName, OldValue, NewValue);
        SetRiskLevel();
        Insert();
    end;

    procedure LogLogin(UserID: Code[50]; IPAddr: Text; DeviceInfo: Text; Success: Boolean)
    begin
        Init();
        "User ID" := UserID;
        "Action Type" := "Action Type"::Login;
        "IP Address" := IPAddr;
        "Device Info" := DeviceInfo;
        if Success then begin
            Result := Result::Success;
            "Description" := 'User logged in successfully';
        end else begin
            Result := Result::Failed;
            "Description" := 'User login failed';
            "Risk Level" := "Risk Level"::Medium;
            "Requires Review" := true;
        end;
        Insert();
    end;

    local procedure SetRiskLevel()
    begin
        case "Action Type" of
            "Action Type"::Delete:
                begin
                    "Risk Level" := "Risk Level"::High;
                    "Requires Review" := true;
                end;
            "Action Type"::Export:
                begin
                    "Risk Level" := "Risk Level"::Medium;
                    "Requires Review" := true;
                end;
            "Action Type"::Login, "Action Type"::Logout:
                begin
                    "Risk Level" := "Risk Level"::Low;
                end;
            else begin
                "Risk Level" := "Risk Level"::Low;
            end;
        end;
    end;
}