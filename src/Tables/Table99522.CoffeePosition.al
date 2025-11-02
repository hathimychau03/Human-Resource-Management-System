table 99522 "Coffee Position"
{
    Caption = 'Coffee Position';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Position Code';
            DataClassification = CustomerContent;
        }

        field(2; "Name"; Text[100])
        {
            Caption = 'Position Name';
            DataClassification = CustomerContent;
        }

        field(3; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        field(4; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Department".Code;
        }

        field(5; "Job Level"; Integer)
        {
            Caption = 'Job Level';
            DataClassification = CustomerContent;
        }

        field(6; "Min Salary"; Decimal)
        {
            Caption = 'Minimum Salary';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(7; "Max Salary"; Decimal)
        {
            Caption = 'Maximum Salary';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(8; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(9; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(10; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(Dept; "Department Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", "Name", "Department Code")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
    end;
}
