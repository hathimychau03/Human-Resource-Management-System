table 99524 "Coffee Leave Type"
{
    Caption = 'Coffee Leave Type';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Leave Type Code';
            DataClassification = CustomerContent;
        }

        field(2; "Name"; Text[100])
        {
            Caption = 'Leave Type Name';
            DataClassification = CustomerContent;
        }

        field(3; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        field(4; "Is Paid"; Boolean)
        {
            Caption = 'Is Paid Leave';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(5; "Annual Entitlement"; Decimal)
        {
            Caption = 'Annual Entitlement (Days)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
        }

        field(6; "Accrual Method"; Option)
        {
            Caption = 'Accrual Method';
            DataClassification = CustomerContent;
            OptionMembers = None,Annually,Monthly,PerWorkingDay;
            OptionCaption = 'None,Annually,Monthly,Per Working Day';
        }

        field(7; "Accrual Rate"; Decimal)
        {
            Caption = 'Accrual Rate';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 4;
        }

        field(8; "Max Carry Forward"; Decimal)
        {
            Caption = 'Max Carry Forward (Days)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
        }

        field(9; "Carry Forward Expiry Months"; Integer)
        {
            Caption = 'Carry Forward Expiry (Months)';
            DataClassification = CustomerContent;
        }

        field(10; "Require Certificate"; Boolean)
        {
            Caption = 'Require Medical Certificate';
            DataClassification = CustomerContent;
        }

        field(11; "Certificate Required Days"; Integer)
        {
            Caption = 'Certificate Required After (Days)';
            DataClassification = CustomerContent;
        }

        field(12; "Min Notice Days"; Integer)
        {
            Caption = 'Minimum Notice Days';
            DataClassification = CustomerContent;
        }

        field(13; "Allow Half Day"; Boolean)
        {
            Caption = 'Allow Half Day';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(14; "Max Consecutive Days"; Integer)
        {
            Caption = 'Max Consecutive Days';
            DataClassification = CustomerContent;
        }

        field(15; "Deduct from Salary"; Boolean)
        {
            Caption = 'Deduct from Salary if Exceeded';
            DataClassification = CustomerContent;
        }

        field(16; "Color Code"; Code[10])
        {
            Caption = 'Color Code (UI)';
            DataClassification = CustomerContent;
        }

        field(17; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(18; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(19; "Created By"; Code[50])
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
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", "Name", "Annual Entitlement")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
    end;
}
