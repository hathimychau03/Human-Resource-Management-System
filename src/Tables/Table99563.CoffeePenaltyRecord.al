table 99563 "Coffee Penalty Record"
{
    Caption = 'Coffee Penalty/Bonus Record';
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

        field(3; "Record Type"; Option)
        {
            Caption = 'Record Type';
            DataClassification = CustomerContent;
            OptionMembers = Penalty,Bonus;
            OptionCaption = 'Penalty,Bonus';
        }

        field(4; "Record Date"; Date)
        {
            Caption = 'Record Date';
            DataClassification = CustomerContent;
        }

        field(5; "Category"; Option)
        {
            Caption = 'Category';
            DataClassification = CustomerContent;
            OptionMembers = Attendance,Performance,Discipline,Safety,CustomerService,Sales,Quality,Other;
            OptionCaption = 'Attendance,Performance,Discipline,Safety,Customer Service,Sales,Quality,Other';
        }

        field(6; "Reason Code"; Code[20])
        {
            Caption = 'Reason Code';
            DataClassification = CustomerContent;
        }

        field(7; "Reason"; Text[250])
        {
            Caption = 'Reason';
            DataClassification = CustomerContent;
        }

        field(8; "Amount"; Decimal)
        {
            Caption = 'Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(9; "Severity Level"; Option)
        {
            Caption = 'Severity Level';
            DataClassification = CustomerContent;
            OptionMembers = Low,Medium,High,Critical;
            OptionCaption = 'Low,Medium,High,Critical';
        }

        field(10; "Occurrence Date"; Date)
        {
            Caption = 'Occurrence Date';
            DataClassification = CustomerContent;
        }

        field(11; "Branch Code"; Code[20])
        {
            Caption = 'Branch Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(12; "Issued By"; Code[50])
        {
            Caption = 'Issued By';
            DataClassification = CustomerContent;
        }

        field(13; "Issue Date"; Date)
        {
            Caption = 'Issue Date';
            DataClassification = CustomerContent;
        }

        field(14; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Draft,Submitted,Approved,Rejected,Applied,Cancelled;
            OptionCaption = 'Draft,Submitted,Approved,Rejected,Applied,Cancelled';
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

        field(17; "Apply to Payroll Period"; Code[20])
        {
            Caption = 'Apply to Payroll Period';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Payroll Period"."Period Code";
        }

        field(18; "Applied to Payroll"; Boolean)
        {
            Caption = 'Applied to Payroll';
            DataClassification = CustomerContent;
        }

        field(19; "Payroll Entry No."; Integer)
        {
            Caption = 'Payroll Detail Entry No.';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Payroll Detail"."Entry No.";
        }

        field(20; "Employee Acknowledgement"; Boolean)
        {
            Caption = 'Employee Acknowledgement';
            DataClassification = CustomerContent;
        }

        field(21; "Acknowledgement Date"; Date)
        {
            Caption = 'Acknowledgement Date';
            DataClassification = CustomerContent;
        }

        field(22; "Employee Comment"; Text[500])
        {
            Caption = 'Employee Comment';
            DataClassification = CustomerContent;
        }

        field(23; "Attachment Path"; Text[250])
        {
            Caption = 'Attachment Path';
            DataClassification = CustomerContent;
        }

        field(24; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(25; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(26; "Created By"; Code[50])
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
        key(Employee; "Employee Code", "Record Date")
        {
        }
        key(Payroll; "Employee Code", "Apply to Payroll Period", "Applied to Payroll")
        {
        }
        key(Status; "Status", "Record Type")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
        "Issue Date" := Today;
    end;
}
