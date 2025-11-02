table 99507 "Coffee Payroll"
{
    Caption = 'Coffee Payroll';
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

        field(3; "Payroll Period"; Date)
        {
            Caption = 'Payroll Period';
            DataClassification = CustomerContent;
        }

        field(4; "Pay From Date"; Date)
        {
            Caption = 'Pay From Date';
            DataClassification = CustomerContent;
        }

        field(5; "Pay To Date"; Date)
        {
            Caption = 'Pay To Date';
            DataClassification = CustomerContent;
        }

        field(6; "Basic Salary"; Decimal)
        {
            Caption = 'Basic Salary';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(7; "Regular Hours"; Decimal)
        {
            Caption = 'Regular Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(8; "Overtime Hours"; Decimal)
        {
            Caption = 'Overtime Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(9; "Holiday Hours"; Decimal)
        {
            Caption = 'Holiday Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(10; "Regular Pay"; Decimal)
        {
            Caption = 'Regular Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(11; "Overtime Pay"; Decimal)
        {
            Caption = 'Overtime Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(12; "Holiday Pay"; Decimal)
        {
            Caption = 'Holiday Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(13; "Performance Bonus"; Decimal)
        {
            Caption = 'Performance Bonus';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(14; "Sales Commission"; Decimal)
        {
            Caption = 'Sales Commission';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(15; "Allowances"; Decimal)
        {
            Caption = 'Allowances';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(16; "Total Earnings"; Decimal)
        {
            Caption = 'Total Earnings';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(17; "Income Tax"; Decimal)
        {
            Caption = 'Income Tax';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(18; "Social Insurance"; Decimal)
        {
            Caption = 'Social Insurance';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(19; "Health Insurance"; Decimal)
        {
            Caption = 'Health Insurance';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(20; "Unemployment Insurance"; Decimal)
        {
            Caption = 'Unemployment Insurance';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(21; "Late Penalty"; Decimal)
        {
            Caption = 'Late Penalty';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(22; "Absent Deduction"; Decimal)
        {
            Caption = 'Absent Deduction';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(23; "Other Deductions"; Decimal)
        {
            Caption = 'Other Deductions';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(24; "Total Deductions"; Decimal)
        {
            Caption = 'Total Deductions';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(25; "Net Pay"; Decimal)
        {
            Caption = 'Net Pay';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(26; "Days Worked"; Integer)
        {
            Caption = 'Days Worked';
            DataClassification = CustomerContent;
        }

        field(27; "Days Absent"; Integer)
        {
            Caption = 'Days Absent';
            DataClassification = CustomerContent;
        }

        field(28; "Late Count"; Integer)
        {
            Caption = 'Late Count';
            DataClassification = CustomerContent;
        }

        field(29; "Early Leave Count"; Integer)
        {
            Caption = 'Early Leave Count';
            DataClassification = CustomerContent;
        }

        field(30; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Draft,Calculated,Approved,Paid;
            OptionCaption = 'Draft,Calculated,Approved,Paid';
        }

        field(31; "Pay Date"; Date)
        {
            Caption = 'Pay Date';
            DataClassification = CustomerContent;
        }

        field(32; "Payment Method"; Option)
        {
            Caption = 'Payment Method';
            DataClassification = CustomerContent;
            OptionMembers = BankTransfer,Cash,Check;
            OptionCaption = 'Bank Transfer,Cash,Check';
        }

        field(33; "Bank Account"; Text[50])
        {
            Caption = 'Bank Account';
            DataClassification = CustomerContent;
        }

        field(34; "Notes"; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(35; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(36; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }

        field(37; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(38; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }

        field(39; "Modified Date"; Date)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
        }

        field(40; "Modified By"; Code[50])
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

        key(Employee; "Employee Code", "Payroll Period")
        {
        }

        key(Period; "Payroll Period", Status)
        {
        }

        key(PayDate; "Pay Date", Status)
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
        "Created By" := UserId;
        Status := Status::Draft;
    end;

    trigger OnModify()
    begin
        "Modified Date" := Today;
        "Modified By" := UserId;
        CalculatePayroll();
    end;

    local procedure CalculatePayroll()
    var
        Employee: Record "Coffee Employee";
    begin
        if Employee.Get("Employee Code") then begin
            // Calculate Regular Pay
            if Employee."Contract Type" = Employee."Contract Type"::"Full-time" then
                "Regular Pay" := "Basic Salary"
            else
                "Regular Pay" := "Regular Hours" * Employee."Hourly Rate";

            // Calculate Overtime Pay
            "Overtime Pay" := "Overtime Hours" * Employee."Hourly Rate" * 1.5;

            // Calculate Holiday Pay
            "Holiday Pay" := "Holiday Hours" * Employee."Hourly Rate" * 2.0;

            // Calculate Total Earnings
            "Total Earnings" := "Regular Pay" + "Overtime Pay" + "Holiday Pay" +
                               "Performance Bonus" + "Sales Commission" + "Allowances";

            // Calculate Deductions
            CalculateDeductions();

            // Calculate Total Deductions
            "Total Deductions" := "Income Tax" + "Social Insurance" + "Health Insurance" +
                                 "Unemployment Insurance" + "Late Penalty" + "Absent Deduction" +
                                 "Other Deductions";

            // Calculate Net Pay
            "Net Pay" := "Total Earnings" - "Total Deductions";
        end;
    end;

    local procedure CalculateDeductions()
    begin
        // Calculate Income Tax (simplified - should be based on tax brackets)
        if "Total Earnings" > 11000000 then
            "Income Tax" := ("Total Earnings" - 11000000) * 0.1;

        // Calculate Social Insurance (8% of basic salary, max 2,784,000)
        "Social Insurance" := "Basic Salary" * 0.08;
        if "Social Insurance" > 2784000 then
            "Social Insurance" := 2784000;

        // Calculate Health Insurance (1.5% of basic salary, max 522,000)
        "Health Insurance" := "Basic Salary" * 0.015;
        if "Health Insurance" > 522000 then
            "Health Insurance" := 522000;

        // Calculate Unemployment Insurance (1% of basic salary, max 884,000)
        "Unemployment Insurance" := "Basic Salary" * 0.01;
        if "Unemployment Insurance" > 884000 then
            "Unemployment Insurance" := 884000;

        // Calculate Late Penalty (50,000 VND per late occurrence)
        "Late Penalty" := "Late Count" * 50000;

        // Calculate Absent Deduction (daily salary per absent day)
        if "Basic Salary" > 0 then
            "Absent Deduction" := ("Basic Salary" / 26) * "Days Absent"; // Assume 26 working days per month
    end;
}