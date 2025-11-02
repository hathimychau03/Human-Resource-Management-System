table 99523 "Coffee Salary Grade"
{
    Caption = 'Coffee Salary Grade';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Grade Code';
            DataClassification = CustomerContent;
        }

        field(2; "Name"; Text[100])
        {
            Caption = 'Grade Name';
            DataClassification = CustomerContent;
        }

        field(3; "Position Code"; Code[20])
        {
            Caption = 'Position Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Position".Code;
        }

        field(4; "Level"; Integer)
        {
            Caption = 'Level';
            DataClassification = CustomerContent;
        }

        field(5; "Base Salary"; Decimal)
        {
            Caption = 'Base Salary';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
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

        field(8; "Hourly Rate"; Decimal)
        {
            Caption = 'Hourly Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(9; "Overtime Rate Multiplier"; Decimal)
        {
            Caption = 'Overtime Rate Multiplier';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            InitValue = 1.5;
        }

        field(10; "Holiday Rate Multiplier"; Decimal)
        {
            Caption = 'Holiday Rate Multiplier';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            InitValue = 2.0;
        }

        field(11; "Night Shift Multiplier"; Decimal)
        {
            Caption = 'Night Shift Multiplier';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            InitValue = 1.3;
        }

        field(12; "Effective Date"; Date)
        {
            Caption = 'Effective Date';
            DataClassification = CustomerContent;
        }

        field(13; "End Date"; Date)
        {
            Caption = 'End Date';
            DataClassification = CustomerContent;
        }

        field(14; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            DataClassification = CustomerContent;
            InitValue = true;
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
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(Position; "Position Code", "Level")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", "Name", "Base Salary")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
    end;
}
