page 99503 "Coffee Employee List"
{
    ApplicationArea = All;
    Caption = 'Coffee Employee List';
    PageType = List;
    SourceTable = "Coffee Employee";
    UsageCategory = Lists;
    CardPageId = "Coffee Employee Card";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Employee Code"; Rec."Employee Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the employee.';
                }

                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the full name of the employee.';
                }

                field("Position"; Rec."Position")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the position of the employee.';
                }

                field("Department"; Rec."Department")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the department of the employee.';
                }

                field("Store Code"; Rec."Store Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the store where the employee works.';
                }

                field("Phone Number"; Rec."Phone Number")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the phone number of the employee.';
                }

                field("Email"; Rec."Email")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the email address of the employee.';
                }

                field("Contract Type"; Rec."Contract Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract type of the employee.';
                }

                field("Hire Date"; Rec."Hire Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hire date of the employee.';
                }

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the employee.';
                }
            }
        }

        area(factboxes)
        {
            // Employee Details factbox will be implemented later
            // part("Employee Details"; "Coffee Employee Details")
            // {
            //     ApplicationArea = All;
            // }
        }
    }

    actions
    {
        area(processing)
        {
            group("Employee Management")
            {
                Caption = 'Employee Management';

                action("Attendance Records")
                {
                    ApplicationArea = All;
                    Caption = 'Attendance Records';
                    Image = CalendarMachine;
                    ToolTip = 'View attendance records for this employee.';

                    trigger OnAction()
                    begin
                        // TODO: Open attendance list filtered by employee
                        Message('Attendance records will be implemented');
                    end;
                }

                action("Shift Assignments")
                {
                    ApplicationArea = All;
                    Caption = 'Shift Assignments';
                    Image = Timeline;
                    ToolTip = 'View shift assignments for this employee.';

                    trigger OnAction()
                    begin
                        // TODO: Open shift assignment list
                        Message('Shift assignments will be implemented');
                    end;
                }

                action("Leave Requests")
                {
                    ApplicationArea = All;
                    Caption = 'Leave Requests';
                    Image = Absence;
                    ToolTip = 'View leave requests for this employee.';

                    trigger OnAction()
                    begin
                        // TODO: Open leave request list
                        Message('Leave requests will be implemented');
                    end;
                }

                action("Payroll History")
                {
                    ApplicationArea = All;
                    Caption = 'Payroll History';
                    Image = Payment;
                    ToolTip = 'View payroll history for this employee.';

                    trigger OnAction()
                    begin
                        // TODO: Open payroll list
                        Message('Payroll history will be implemented');
                    end;
                }
            }

            group("Reports")
            {
                Caption = 'Reports';

                action("Performance Report")
                {
                    ApplicationArea = All;
                    Caption = 'Performance Report';
                    Image = Report;
                    ToolTip = 'Generate performance report for this employee.';

                    trigger OnAction()
                    begin
                        // TODO: Generate employee performance report
                        Message('Performance report will be implemented');
                    end;
                }

                action("Attendance Summary")
                {
                    ApplicationArea = All;
                    Caption = 'Attendance Summary';
                    Image = Statistics;
                    ToolTip = 'View attendance summary for this employee.';

                    trigger OnAction()
                    begin
                        // TODO: Show attendance summary
                        Message('Attendance summary will be implemented');
                    end;
                }
            }
        }

        area(creation)
        {
            action("Create User Account")
            {
                ApplicationArea = All;
                Caption = 'Create User Account';
                Image = User;
                ToolTip = 'Create a user account for this employee.';

                trigger OnAction()
                begin
                    // TODO: Create user account
                    Message('User account creation will be implemented');
                end;
            }
        }
    }
}