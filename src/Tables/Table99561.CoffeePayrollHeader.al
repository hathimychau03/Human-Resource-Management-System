table 99561 "Coffee Payroll Header"
{
    Caption = 'Coffee Payroll Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }

        field(2; "Period Code"; Code[20])
        {
            Caption = 'Period Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Payroll Period"."Period Code";
        }

        field(3; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(4; "Employee Name"; Text[100])
        {
            Caption = 'Employee Name';
            DataClassification = CustomerContent;
        }

        field(5; "Branch Code"; Code[20])
        {
            Caption = 'Branch Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(6; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const(Department));
        }

        field(7; "Position Code"; Code[20])
        {
            Caption = 'Position Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const(Position));
        }

        field(8; "Salary Grade Code"; Code[20])
        {
            Caption = 'Salary Grade Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Master Data".Code where("Entry Type" = const("Salary Grade"));
        }

        field(9; "Basic Salary"; Decimal)
        {
            Caption = 'Basic Salary';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(10; "Working Days"; Decimal)
        {
            Caption = 'Working Days';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 1;
        }

        field(11; "Regular Hours"; Decimal)
        {
            Caption = 'Regular Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(12; "Overtime Hours"; Decimal)
        {
            Caption = 'Overtime Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(13; "Holiday Hours"; Decimal)
        {
            Caption = 'Holiday Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(14; "Night Shift Hours"; Decimal)
        {
            Caption = 'Night Shift Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(15; "Regular Pay"; Decimal)
        {
            Caption = 'Regular Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(16; "Overtime Pay"; Decimal)
        {
            Caption = 'Overtime Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(17; "Holiday Pay"; Decimal)
        {
            Caption = 'Holiday Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(18; "Night Shift Pay"; Decimal)
        {
            Caption = 'Night Shift Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(19; "Total Allowances"; Decimal)
        {
            Caption = 'Total Allowances';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(20; "Total Bonuses"; Decimal)
        {
            Caption = 'Total Bonuses';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(21; "Gross Pay"; Decimal)
        {
            Caption = 'Gross Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(22; "Income Tax"; Decimal)
        {
            Caption = 'Income Tax';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(23; "Social Insurance"; Decimal)
        {
            Caption = 'Social Insurance (Employee)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(24; "Health Insurance"; Decimal)
        {
            Caption = 'Health Insurance (Employee)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(25; "Unemployment Insurance"; Decimal)
        {
            Caption = 'Unemployment Insurance (Employee)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(26; "Total Insurance Employee"; Decimal)
        {
            Caption = 'Total Insurance (Employee)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(27; "Employer Social Insurance"; Decimal)
        {
            Caption = 'Social Insurance (Employer)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(28; "Employer Health Insurance"; Decimal)
        {
            Caption = 'Health Insurance (Employer)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(29; "Employer Unemployment Ins."; Decimal)
        {
            Caption = 'Unemployment Insurance (Employer)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(30; "Total Insurance Employer"; Decimal)
        {
            Caption = 'Total Insurance (Employer)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(31; "Other Deductions"; Decimal)
        {
            Caption = 'Other Deductions';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(32; "Total Deductions"; Decimal)
        {
            Caption = 'Total Deductions';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(33; "Net Pay"; Decimal)
        {
            Caption = 'Net Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(34; "Payment Method"; Option)
        {
            Caption = 'Payment Method';
            DataClassification = CustomerContent;
            OptionMembers = BankTransfer,Cash,Check;
            OptionCaption = 'Bank Transfer,Cash,Check';
        }

        field(35; "Bank Account No."; Text[50])
        {
            Caption = 'Bank Account No.';
            DataClassification = CustomerContent;
        }

        field(36; "Bank Name"; Text[100])
        {
            Caption = 'Bank Name';
            DataClassification = CustomerContent;
        }

        field(37; "Payment Status"; Option)
        {
            Caption = 'Payment Status';
            DataClassification = CustomerContent;
            OptionMembers = Pending,Approved,Paid,Failed;
            OptionCaption = 'Pending,Approved,Paid,Failed';
        }

        field(38; "Payment Date"; Date)
        {
            Caption = 'Payment Date';
            DataClassification = CustomerContent;
        }

        field(39; "Payment Reference"; Text[50])
        {
            Caption = 'Payment Reference';
            DataClassification = CustomerContent;
        }

        field(40; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(41; "Calculation Date"; DateTime)
        {
            Caption = 'Calculation Date';
            DataClassification = CustomerContent;
        }

        field(42; "Calculated By"; Code[50])
        {
            Caption = 'Calculated By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Period; "Period Code", "Employee Code")
        {
        }
        key(Employee; "Employee Code", "Period Code")
        {
        }
    }
}
