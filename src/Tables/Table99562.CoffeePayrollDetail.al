table 99562 "Coffee Payroll Detail"
{
    Caption = 'Coffee Payroll Detail';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }

        field(2; "Payroll Header Entry"; Integer)
        {
            Caption = 'Payroll Header Entry';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Payroll Header"."Entry No.";
        }

        field(3; "Period Code"; Code[20])
        {
            Caption = 'Period Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Payroll Period"."Period Code";
        }

        field(4; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(5; "Line Type"; Option)
        {
            Caption = 'Line Type';
            DataClassification = CustomerContent;
            OptionMembers = "Regular Pay","Overtime Pay","Holiday Pay","Night Shift Pay",Allowance,Benefit,Bonus,Penalty,Deduction,Insurance,Tax;
            OptionCaption = 'Regular Pay,Overtime Pay,Holiday Pay,Night Shift Pay,Allowance,Benefit,Bonus,Penalty,Deduction,Insurance,Tax';
        }

        field(6; "Component Code"; Code[20])
        {
            Caption = 'Component Code';
            DataClassification = CustomerContent;
        }

        field(7; "Component Name"; Text[100])
        {
            Caption = 'Component Name';
            DataClassification = CustomerContent;
        }

        field(8; "Description"; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }

        field(9; "Calculation Base"; Decimal)
        {
            Caption = 'Calculation Base';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(10; "Rate/Percentage"; Decimal)
        {
            Caption = 'Rate/Percentage';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 4;
        }

        field(11; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(12; "Unit"; Text[20])
        {
            Caption = 'Unit';
            DataClassification = CustomerContent;
        }

        field(13; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(14; "Is Taxable"; Boolean)
        {
            Caption = 'Is Taxable';
            DataClassification = CustomerContent;
        }

        field(15; "Is Subject to Insurance"; Boolean)
        {
            Caption = 'Subject to Insurance';
            DataClassification = CustomerContent;
        }

        field(16; "Is Manual Entry"; Boolean)
        {
            Caption = 'Is Manual Entry';
            DataClassification = CustomerContent;
        }

        field(17; "Source Document Type"; Option)
        {
            Caption = 'Source Document Type';
            DataClassification = CustomerContent;
            OptionMembers = None,Attendance,Overtime,Allowance,Benefit,Penalty,Bonus;
            OptionCaption = 'None,Attendance,Overtime,Allowance,Benefit,Penalty,Bonus';
        }

        field(18; "Source Entry No."; Integer)
        {
            Caption = 'Source Entry No.';
            DataClassification = CustomerContent;
        }

        field(19; "Notes"; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        // ===== PENALTY/BONUS FIELDS (MERGED) =====
        field(50; "Penalty Category"; Option)
        {
            Caption = 'Penalty Category';
            DataClassification = CustomerContent;
            OptionMembers = " ",Attendance,Performance,Discipline,Safety,"Customer Service",Sales,Quality;
            OptionCaption = ' ,Attendance,Performance,Discipline,Safety,Customer Service,Sales,Quality';
        }

        field(51; "Severity Level"; Option)
        {
            Caption = 'Severity Level';
            DataClassification = CustomerContent;
            OptionMembers = " ",Low,Medium,High,Critical;
            OptionCaption = ' ,Low,Medium,High,Critical';
        }

        field(52; "Is Recurring"; Boolean)
        {
            Caption = 'Is Recurring';
            DataClassification = CustomerContent;
            InitValue = false;
            
            // True for monthly allowances/benefits
        }

        field(53; "Compensation Type Code"; Code[20])
        {
            Caption = 'Compensation Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Compensation Type"."Type Code";
            
            // Link to new merged Compensation Type table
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
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Header; "Payroll Header Entry", "Line Type")
        {
        }
        key(Employee; "Employee Code", "Period Code", "Line Type")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
    end;
}
