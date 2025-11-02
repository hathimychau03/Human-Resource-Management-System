page 99510 "Coffee Payroll List"
{
    ApplicationArea = All;
    Caption = 'Coffee Payroll List';
    PageType = List;
    SourceTable = "Coffee Payroll";
    UsageCategory = Lists;
    // CardPageId = "Coffee Payroll Card"; // Will be implemented later

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }

                field("Employee Code"; Rec."Employee Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the employee code.';
                }

                field("Payroll Period"; Rec."Payroll Period")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payroll period.';
                }

                field("Pay From Date"; Rec."Pay From Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pay from date.';
                }

                field("Pay To Date"; Rec."Pay To Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pay to date.';
                }

                field("Regular Hours"; Rec."Regular Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the regular hours worked.';
                }

                field("Overtime Hours"; Rec."Overtime Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overtime hours worked.';
                }

                field("Total Earnings"; Rec."Total Earnings")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total earnings.';
                }

                field("Total Deductions"; Rec."Total Deductions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total deductions.';
                }

                field("Net Pay"; Rec."Net Pay")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the net pay amount.';
                }

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payroll status.';
                }

                field("Pay Date"; Rec."Pay Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pay date.';
                }

                field("Payment Method"; Rec."Payment Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the payment method.';
                }
            }
        }

        area(factboxes)
        {
            // Payroll Summary factbox will be implemented later
            // part("Payroll Summary"; "Coffee Payroll Summary")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Payroll Summary';
            // }
        }
    }

    actions
    {
        area(processing)
        {
            group("Payroll Management")
            {
                Caption = 'Payroll Management';

                action("Calculate Payroll")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Payroll';
                    Image = Calculate;
                    ToolTip = 'Calculate payroll for this employee.';

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::Draft then
                            Error('Only draft payroll records can be calculated.');

                        // Trigger payroll calculation
                        Rec.Modify(true);
                        Rec.Status := Rec.Status::Calculated;
                        Rec.Modify(true);

                        Message('Payroll calculated successfully.');
                    end;
                }

                action("Approve Payroll")
                {
                    ApplicationArea = All;
                    Caption = 'Approve Payroll';
                    Image = Approve;
                    ToolTip = 'Approve this payroll record.';

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::Calculated then
                            Error('Only calculated payroll records can be approved.');

                        Rec.Status := Rec.Status::Approved;
                        Rec."Approved By" := UserId;
                        Rec."Approval Date" := Today;
                        Rec.Modify(true);

                        Message('Payroll approved successfully.');
                    end;
                }

                action("Mark as Paid")
                {
                    ApplicationArea = All;
                    Caption = 'Mark as Paid';
                    Image = Payment;
                    ToolTip = 'Mark this payroll as paid.';

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::Approved then
                            Error('Only approved payroll records can be marked as paid.');

                        Rec.Status := Rec.Status::Paid;
                        Rec."Pay Date" := Today;
                        Rec.Modify(true);

                        Message('Payroll marked as paid.');
                    end;
                }

                action("Generate Payslip")
                {
                    ApplicationArea = All;
                    Caption = 'Generate Payslip';
                    Image = PrintReport;
                    ToolTip = 'Generate payslip for this employee.';

                    trigger OnAction()
                    begin
                        Message('Payslip generation will be implemented');
                    end;
                }
            }

            group("Bulk Operations")
            {
                Caption = 'Bulk Operations';

                action("Calculate All")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate All Payroll';
                    Image = Calculate;
                    ToolTip = 'Calculate payroll for all employees in this period.';

                    trigger OnAction()
                    begin
                        Message('Bulk payroll calculation will be implemented');
                    end;
                }

                action("Approve All")
                {
                    ApplicationArea = All;
                    Caption = 'Approve All';
                    Image = ApprovalSetup;
                    ToolTip = 'Approve all calculated payroll records.';

                    trigger OnAction()
                    begin
                        Message('Bulk payroll approval will be implemented');
                    end;
                }
            }

            group("View Related")
            {
                Caption = 'View Related';

                action("Employee Details")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Details';
                    Image = Employee;
                    ToolTip = 'View employee details.';

                    trigger OnAction()
                    var
                        Employee: Record "Coffee Employee";
                        EmployeeCard: Page "Coffee Employee Card";
                    begin
                        if Employee.Get(Rec."Employee Code") then begin
                            EmployeeCard.SetRecord(Employee);
                            EmployeeCard.Run();
                        end;
                    end;
                }

                action("Attendance Records")
                {
                    ApplicationArea = All;
                    Caption = 'Attendance Records';
                    Image = CalendarMachine;
                    ToolTip = 'View attendance records for this payroll period.';

                    trigger OnAction()
                    begin
                        Message('Attendance records view will be implemented');
                    end;
                }
            }

            group("Reports")
            {
                Caption = 'Reports';

                action("Payroll Summary Report")
                {
                    ApplicationArea = All;
                    Caption = 'Payroll Summary';
                    Image = Report;
                    ToolTip = 'Generate payroll summary report.';

                    trigger OnAction()
                    begin
                        Message('Payroll summary report will be implemented');
                    end;
                }

                action("Tax Report")
                {
                    ApplicationArea = All;
                    Caption = 'Tax Report';
                    Image = TaxDetail;
                    ToolTip = 'Generate tax report.';

                    trigger OnAction()
                    begin
                        Message('Tax report will be implemented');
                    end;
                }
            }
        }
    }
}