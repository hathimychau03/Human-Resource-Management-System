page 99506 "Coffee Work Shift Card"
{
    ApplicationArea = All;
    Caption = 'Coffee Work Shift Card';
    PageType = Card;
    SourceTable = "Coffee Work Shift";

    layout
    {
        area(content)
        {
            group("General")
            {
                Caption = 'General Information';

                field("Shift Code"; Rec."Shift Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the work shift.';
                }

                field("Shift Name"; Rec."Shift Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the work shift.';
                }

                field("Store Code"; Rec."Store Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the store for this work shift.';
                }

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the work shift.';
                }
            }

            group("Time Schedule")
            {
                Caption = 'Time Schedule';

                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start time of the work shift.';
                }

                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end time of the work shift.';
                }

                field("Break Start Time"; Rec."Break Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the break start time.';
                }

                field("Break End Time"; Rec."Break End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the break end time.';
                }

                field("Work Hours"; Rec."Work Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total work hours.';
                }

                field("Break Hours"; Rec."Break Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total break hours.';
                }

                field("Net Work Hours"; Rec."Net Work Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the net working hours.';
                }
            }

            group("Work Days")
            {
                Caption = 'Working Days';

                field("Monday"; Rec."Monday")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this shift applies to Monday.';
                }

                field("Tuesday"; Rec."Tuesday")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this shift applies to Tuesday.';
                }

                field("Wednesday"; Rec."Wednesday")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this shift applies to Wednesday.';
                }

                field("Thursday"; Rec."Thursday")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this shift applies to Thursday.';
                }

                field("Friday"; Rec."Friday")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this shift applies to Friday.';
                }

                field("Saturday"; Rec."Saturday")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this shift applies to Saturday.';
                }

                field("Sunday"; Rec."Sunday")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this shift applies to Sunday.';
                }
            }

            group("Employee Management")
            {
                Caption = 'Employee Management';

                field("Min Employees"; Rec."Min Employees")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum number of employees required.';
                }

                field("Max Employees"; Rec."Max Employees")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of employees allowed.';
                }
            }

            group("Pay Rates")
            {
                Caption = 'Pay Rates';

                field("Overtime Rate"; Rec."Overtime Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overtime rate multiplier.';
                }

                field("Holiday Rate"; Rec."Holiday Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the holiday rate multiplier.';
                }
            }

            group("Attendance Settings")
            {
                Caption = 'Attendance Settings';

                field("Allow Late Check-in (min)"; Rec."Allow Late Check-in (min)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the allowed late check-in time in minutes.';
                }

                field("Allow Early Check-out (min)"; Rec."Allow Early Check-out (min)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the allowed early check-out time in minutes.';
                }
            }

            group("Audit Information")
            {
                Caption = 'Audit Information';

                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies when the shift was created.';
                }

                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies who created the shift.';
                }
            }
        }

        area(factboxes)
        {
            // Employee Assignments factbox will be implemented later
            // part("Employee Assignments"; "Coffee Shift Assignment")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Current Assignments';
            // }
        }
    }

    actions
    {
        area(processing)
        {
            group("Shift Management")
            {
                Caption = 'Shift Management';

                action("Assign Employees")
                {
                    ApplicationArea = All;
                    Caption = 'Assign Employees';
                    Image = Employee;
                    ToolTip = 'Assign employees to this shift.';

                    trigger OnAction()
                    begin
                        Message('Employee assignment will be implemented');
                    end;
                }

                action("View Assignments")
                {
                    ApplicationArea = All;
                    Caption = 'View Assignments';
                    Image = ViewDetails;
                    ToolTip = 'View current employee assignments for this shift.';

                    trigger OnAction()
                    begin
                        Message('View assignments will be implemented');
                    end;
                }

                action("Copy to Other Stores")
                {
                    ApplicationArea = All;
                    Caption = 'Copy to Other Stores';
                    Image = Copy;
                    ToolTip = 'Copy this shift template to other stores.';

                    trigger OnAction()
                    begin
                        Message('Copy to other stores will be implemented');
                    end;
                }
            }

            group("Reports")
            {
                Caption = 'Reports';

                action("Shift Coverage Report")
                {
                    ApplicationArea = All;
                    Caption = 'Coverage Report';
                    Image = Report;
                    ToolTip = 'Generate shift coverage report.';

                    trigger OnAction()
                    begin
                        Message('Shift coverage report will be implemented');
                    end;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Created Date" := Today;
        Rec."Created By" := UserId;
        Rec."Status" := Rec."Status"::Active;
        Rec."Overtime Rate" := 1.5;
        Rec."Holiday Rate" := 2.0;
        Rec."Allow Late Check-in (min)" := 15;
        Rec."Allow Early Check-out (min)" := 15;
    end;
}