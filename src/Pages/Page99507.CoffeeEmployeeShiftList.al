page 99507 "Coffee Employee Shift List"
{
    ApplicationArea = All;
    Caption = 'Coffee Employee Shift List';
    PageType = List;
    SourceTable = "Coffee Employee Shift";
    UsageCategory = Lists;
    // CardPageId = "Coffee Employee Shift Card"; // Will be implemented later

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

                field("Shift Code"; Rec."Shift Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the shift code.';
                }

                field("Work Date"; Rec."Work Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the work date.';
                }

                field("Store Code"; Rec."Store Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the store code.';
                }

                field("Planned Start Time"; Rec."Planned Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the planned start time.';
                }

                field("Planned End Time"; Rec."Planned End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the planned end time.';
                }

                field("Actual Start Time"; Rec."Actual Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual start time.';
                }

                field("Actual End Time"; Rec."Actual End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual end time.';
                }

                field("Planned Hours"; Rec."Planned Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the planned hours.';
                }

                field("Actual Hours"; Rec."Actual Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual hours worked.';
                }

                field("Overtime Hours"; Rec."Overtime Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overtime hours.';
                }

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the shift assignment.';
                }

                field("Assignment Type"; Rec."Assignment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of assignment.';
                }
            }
        }

        area(factboxes)
        {
            // Employee Information factbox will be implemented later
            // part("Employee Information"; "Coffee Employee Info")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Employee Information';
            // }
        }
    }

    actions
    {
        area(processing)
        {
            group("Assignment Management")
            {
                Caption = 'Assignment Management';

                action("Mark as Completed")
                {
                    ApplicationArea = All;
                    Caption = 'Mark as Completed';
                    Image = Completed;
                    ToolTip = 'Mark this shift assignment as completed.';

                    trigger OnAction()
                    begin
                        if Rec.Status = Rec.Status::Completed then
                            Error('Shift assignment is already completed.');

                        Rec.Status := Rec.Status::Completed;
                        Rec.Modify(true);

                        Message('Shift assignment marked as completed.');
                    end;
                }

                action("Find Substitute")
                {
                    ApplicationArea = All;
                    Caption = 'Find Substitute';
                    Image = Employee;
                    ToolTip = 'Find a substitute employee for this shift.';

                    trigger OnAction()
                    begin
                        Message('Find substitute functionality will be implemented');
                    end;
                }

                action("Approve Assignment")
                {
                    ApplicationArea = All;
                    Caption = 'Approve Assignment';
                    Image = Approve;
                    ToolTip = 'Approve this shift assignment.';

                    trigger OnAction()
                    begin
                        Rec."Approved By" := UserId;
                        Rec."Approval Date" := Today;
                        Rec.Modify(true);

                        Message('Shift assignment approved.');
                    end;
                }
            }

            group("View Related")
            {
                Caption = 'View Related';

                action("Attendance Records")
                {
                    ApplicationArea = All;
                    Caption = 'Attendance Records';
                    Image = CalendarMachine;
                    ToolTip = 'View attendance records for this shift assignment.';

                    trigger OnAction()
                    begin
                        Message('Attendance records view will be implemented');
                    end;
                }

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
            }

            group("Reports")
            {
                Caption = 'Reports';

                action("Shift Performance")
                {
                    ApplicationArea = All;
                    Caption = 'Shift Performance';
                    Image = Report;
                    ToolTip = 'Generate shift performance report.';

                    trigger OnAction()
                    begin
                        Message('Shift performance report will be implemented');
                    end;
                }
            }
        }
    }
}