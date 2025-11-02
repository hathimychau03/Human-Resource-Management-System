table 99531 "Coffee Employee Dependent"
{
    Caption = 'Coffee Employee Dependent';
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

        field(3; "Dependent Name"; Text[100])
        {
            Caption = 'Dependent Name';
            DataClassification = CustomerContent;
        }

        field(4; "Relationship"; Option)
        {
            Caption = 'Relationship';
            DataClassification = CustomerContent;
            OptionMembers = Spouse,Child,Parent,Sibling,Other;
            OptionCaption = 'Spouse,Child,Parent,Sibling,Other';
        }

        field(5; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
            DataClassification = CustomerContent;
        }

        field(6; "Gender"; Option)
        {
            Caption = 'Gender';
            DataClassification = CustomerContent;
            OptionMembers = Male,Female,Other;
            OptionCaption = 'Male,Female,Other';
        }

        field(7; "ID Number"; Text[20])
        {
            Caption = 'ID Number';
            DataClassification = CustomerContent;
        }

        field(8; "Tax Dependent"; Boolean)
        {
            Caption = 'Tax Dependent';
            DataClassification = CustomerContent;
        }

        field(9; "Insurance Dependent"; Boolean)
        {
            Caption = 'Insurance Dependent';
            DataClassification = CustomerContent;
        }

        field(10; "Effective From"; Date)
        {
            Caption = 'Effective From';
            DataClassification = CustomerContent;
        }

        field(11; "Effective To"; Date)
        {
            Caption = 'Effective To';
            DataClassification = CustomerContent;
        }

        field(12; "Phone Number"; Text[30])
        {
            Caption = 'Phone Number';
            DataClassification = CustomerContent;
        }

        field(13; "Address"; Text[250])
        {
            Caption = 'Address';
            DataClassification = CustomerContent;
        }

        field(14; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(15; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(16; "Created By"; Code[50])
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
        key(Employee; "Employee Code")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
    end;
}
