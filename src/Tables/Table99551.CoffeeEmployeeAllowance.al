table 99551 "Coffee Employee Allowance"
{
    Caption = 'Coffee Employee Allowance';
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

        field(3; "Allowance Type Code"; Code[20])
        {
            Caption = 'Allowance Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Allowance Type".Code;
        }

        field(4; "Allowance Name"; Text[100])
        {
            Caption = 'Allowance Name';
            DataClassification = CustomerContent;
        }

        field(5; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(6; "Percentage"; Decimal)
        {
            Caption = 'Percentage (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(7; "Calculation Method"; Option)
        {
            Caption = 'Calculation Method';
            DataClassification = CustomerContent;
            OptionMembers = FixedAmount,PercentOfSalary,PerWorkingDay,PerAttendance;
            OptionCaption = 'Fixed Amount,Percent of Salary,Per Working Day,Per Attendance';
        }

        field(8; "Effective From"; Date)
        {
            Caption = 'Effective From';
            DataClassification = CustomerContent;
        }

        field(9; "Effective To"; Date)
        {
            Caption = 'Effective To';
            DataClassification = CustomerContent;
        }

        field(10; "Is Taxable"; Boolean)
        {
            Caption = 'Is Taxable';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(11; "Is Subject to Insurance"; Boolean)
        {
            Caption = 'Subject to Insurance Calculation';
            DataClassification = CustomerContent;
        }

        field(12; "Auto Apply to Payroll"; Boolean)
        {
            Caption = 'Auto Apply to Payroll';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(13; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Draft,Active,Suspended,Expired;
            OptionCaption = 'Draft,Active,Suspended,Expired';
        }

        field(14; "Approval Required"; Boolean)
        {
            Caption = 'Approval Required';
            DataClassification = CustomerContent;
        }

        field(15; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(16; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }

        field(17; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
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
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Employee; "Employee Code", "Allowance Type Code")
        {
        }
        key(EffectiveDate; "Employee Code", "Effective From", "Status")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
    end;
}
