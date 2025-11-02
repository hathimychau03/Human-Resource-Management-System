table 99560 "Coffee Payroll Period"
{
    Caption = 'Coffee Payroll Period';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Period Code"; Code[20])
        {
            Caption = 'Period Code';
            DataClassification = CustomerContent;
        }

        field(2; "Period Name"; Text[100])
        {
            Caption = 'Period Name';
            DataClassification = CustomerContent;
        }

        field(3; "Year"; Integer)
        {
            Caption = 'Year';
            DataClassification = CustomerContent;
        }

        field(4; "Month"; Integer)
        {
            Caption = 'Month';
            DataClassification = CustomerContent;
        }

        field(5; "Period Start Date"; Date)
        {
            Caption = 'Period Start Date';
            DataClassification = CustomerContent;
        }

        field(6; "Period End Date"; Date)
        {
            Caption = 'Period End Date';
            DataClassification = CustomerContent;
        }

        field(7; "Payment Date"; Date)
        {
            Caption = 'Payment Date';
            DataClassification = CustomerContent;
        }

        field(8; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Open,Calculating,Review,Approved,Paid,Closed;
            OptionCaption = 'Open,Calculating,Review,Approved,Paid,Closed';
        }

        field(9; "Total Employees"; Integer)
        {
            Caption = 'Total Employees';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(10; "Total Gross Pay"; Decimal)
        {
            Caption = 'Total Gross Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(11; "Total Deductions"; Decimal)
        {
            Caption = 'Total Deductions';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(12; "Total Net Pay"; Decimal)
        {
            Caption = 'Total Net Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(13; "Calculation Date"; DateTime)
        {
            Caption = 'Calculation Date';
            DataClassification = CustomerContent;
        }

        field(14; "Calculated By"; Code[50])
        {
            Caption = 'Calculated By';
            DataClassification = CustomerContent;
        }

        field(15; "Approved Date"; DateTime)
        {
            Caption = 'Approved Date';
            DataClassification = CustomerContent;
        }

        field(16; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(17; "Closed Date"; DateTime)
        {
            Caption = 'Closed Date';
            DataClassification = CustomerContent;
        }

        field(18; "Closed By"; Code[50])
        {
            Caption = 'Closed By';
            DataClassification = CustomerContent;
        }

        field(19; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(20; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(21; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Period Code")
        {
            Clustered = true;
        }
        key(YearMonth; "Year", "Month")
        {
        }
        key(Date; "Period Start Date", "Period End Date")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
    end;
}
