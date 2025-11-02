table 99550 "Coffee Employee Leave Balance"
{
    Caption = 'Coffee Employee Leave Balance';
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

        field(3; "Leave Type Code"; Code[20])
        {
            Caption = 'Leave Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Leave Type".Code;
        }

        field(4; "Year"; Integer)
        {
            Caption = 'Year';
            DataClassification = CustomerContent;
        }

        field(5; "Opening Balance"; Decimal)
        {
            Caption = 'Opening Balance (Days)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
        }

        field(6; "Annual Entitlement"; Decimal)
        {
            Caption = 'Annual Entitlement (Days)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
        }

        field(7; "Carried Forward"; Decimal)
        {
            Caption = 'Carried Forward from Previous Year';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
        }

        field(8; "Accrued to Date"; Decimal)
        {
            Caption = 'Accrued to Date';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
        }

        field(9; "Taken"; Decimal)
        {
            Caption = 'Taken (Days)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
            Editable = false;
        }

        field(10; "Pending Approval"; Decimal)
        {
            Caption = 'Pending Approval (Days)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
            Editable = false;
        }

        field(11; "Available Balance"; Decimal)
        {
            Caption = 'Available Balance (Days)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
            Editable = false;
        }

        field(12; "Adjustment"; Decimal)
        {
            Caption = 'Manual Adjustment';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
        }

        field(13; "Adjustment Reason"; Text[250])
        {
            Caption = 'Adjustment Reason';
            DataClassification = CustomerContent;
        }

        field(14; "Expiry Date"; Date)
        {
            Caption = 'Expiry Date';
            DataClassification = CustomerContent;
        }

        field(15; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(16; "Last Calculated Date"; Date)
        {
            Caption = 'Last Calculated Date';
            DataClassification = CustomerContent;
        }

        field(17; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(18; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }

        field(19; "Modified Date"; DateTime)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
        }

        field(20; "Modified By"; Code[50])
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
        key(Employee; "Employee Code", "Leave Type Code", "Year")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
        CalculateAvailableBalance();
    end;

    trigger OnModify()
    begin
        "Modified Date" := CurrentDateTime;
        CalculateAvailableBalance();
    end;

    local procedure CalculateAvailableBalance()
    begin
        "Available Balance" := "Opening Balance" + "Annual Entitlement" + "Carried Forward" + 
                               "Accrued to Date" + "Adjustment" - "Taken" - "Pending Approval";
    end;
}
