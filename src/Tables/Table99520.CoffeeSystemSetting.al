table 99520 "Coffee System Setting"
{
    Caption = 'Coffee System Setting';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Setting Key"; Code[50])
        {
            Caption = 'Setting Key';
            DataClassification = CustomerContent;
        }

        field(2; "Setting Category"; Option)
        {
            Caption = 'Setting Category';
            DataClassification = CustomerContent;
            OptionMembers = General,Attendance,Payroll,Leave,Notification,Security,Integration;
            OptionCaption = 'General,Attendance,Payroll,Leave,Notification,Security,Integration';
        }

        field(3; "Setting Name"; Text[100])
        {
            Caption = 'Setting Name';
            DataClassification = CustomerContent;
        }

        field(4; "Setting Value"; Text[250])
        {
            Caption = 'Setting Value';
            DataClassification = CustomerContent;
        }

        field(5; "Value Type"; Option)
        {
            Caption = 'Value Type';
            DataClassification = CustomerContent;
            OptionMembers = Text,Number,Boolean,Date,Time,DateTime;
            OptionCaption = 'Text,Number,Boolean,Date,Time,DateTime';
        }

        field(6; "Default Value"; Text[250])
        {
            Caption = 'Default Value';
            DataClassification = CustomerContent;
        }

        field(7; "Description"; Text[500])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        field(8; "Is System"; Boolean)
        {
            Caption = 'Is System Setting';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        field(9; "Is Editable"; Boolean)
        {
            Caption = 'Is Editable';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(10; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = CustomerContent;
        }

        field(11; "Modified Date"; DateTime)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
        }

        field(12; "Valid From Date"; Date)
        {
            Caption = 'Valid From Date';
            DataClassification = CustomerContent;
        }

        field(13; "Valid To Date"; Date)
        {
            Caption = 'Valid To Date';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Setting Key")
        {
            Clustered = true;
        }
        key(Category; "Setting Category")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Setting Key", "Setting Name", "Setting Value")
        {
        }
    }

    trigger OnInsert()
    begin
        "Modified Date" := CurrentDateTime;
    end;

    trigger OnModify()
    begin
        "Modified Date" := CurrentDateTime;
    end;
}
