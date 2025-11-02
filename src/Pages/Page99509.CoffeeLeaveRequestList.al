page 99509 "Coffee Leave Request List"
{
    ApplicationArea = All;
    Caption = 'Coffee Leave Request List';
    PageType = List;
    SourceTable = "Coffee Leave Request";
    UsageCategory = Lists;
    // CardPageId = "Coffee Leave Request Card"; // Will be implemented later

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the leave request number.';
                }

                field("Employee Code"; Rec."Employee Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the employee code.';
                }

                field("Leave Type"; Rec."Leave Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of leave.';
                }

                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date of leave.';
                }

                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date of leave.';
                }

                field("Total Days"; Rec."Total Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total days of leave.';
                }

                field("Is Half Day"; Rec."Is Half Day")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this is a half day leave.';
                }

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the leave request.';
                }

                field("Submitted Date"; Rec."Submitted Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the request was submitted.';
                }

                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who approved the request.';
                }

                field("Approval Date"; Rec."Approval Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the request was approved.';
                }

                field("Substitute Employee"; Rec."Substitute Employee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the substitute employee.';
                }

                field("Is Paid Leave"; Rec."Is Paid Leave")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if this is paid leave.';
                }
            }
        }

        area(factboxes)
        {
            // Leave Summary factbox will be implemented later
            // part("Leave Summary"; "Coffee Leave Summary")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Leave Summary';
            // }
        }
    }

    actions
    {
        area(processing)
        {
            group("Request Management")
            {
                Caption = 'Request Management';

                action("Submit Request")
                {
                    ApplicationArea = All;
                    Caption = 'Submit Request';
                    Image = SendMail;
                    ToolTip = 'Submit this leave request for approval.';

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::Draft then
                            Error('Only draft requests can be submitted.');

                        Rec.Status := Rec.Status::Submitted;
                        Rec."Submitted Date" := Today;
                        Rec.Modify(true);

                        Message('Leave request submitted successfully.');
                    end;
                }

                action("Approve Request")
                {
                    ApplicationArea = All;
                    Caption = 'Approve Request';
                    Image = Approve;
                    ToolTip = 'Approve this leave request.';

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::Submitted then
                            Error('Only submitted requests can be approved.');

                        Rec.Status := Rec.Status::Approved;
                        Rec."Approved By" := UserId;
                        Rec."Approval Date" := Today;
                        Rec.Modify(true);

                        Message('Leave request approved successfully.');
                    end;
                }

                action("Reject Request")
                {
                    ApplicationArea = All;
                    Caption = 'Reject Request';
                    Image = Reject;
                    ToolTip = 'Reject this leave request.';

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::Submitted then
                            Error('Only submitted requests can be rejected.');

                        Rec.Status := Rec.Status::Rejected;
                        Rec."Approved By" := UserId;
                        Rec."Approval Date" := Today;
                        // TODO: Add rejection reason dialog
                        Rec.Modify(true);

                        Message('Leave request rejected.');
                    end;
                }

                action("Cancel Request")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Request';
                    Image = Cancel;
                    ToolTip = 'Cancel this leave request.';

                    trigger OnAction()
                    begin
                        if Rec.Status in [Rec.Status::Approved, Rec.Status::Rejected] then
                            Error('Cannot cancel an approved or rejected request.');

                        Rec.Status := Rec.Status::Cancelled;
                        Rec.Modify(true);

                        Message('Leave request cancelled.');
                    end;
                }
            }

            group("Substitute Management")
            {
                Caption = 'Substitute Management';

                action("Assign Substitute")
                {
                    ApplicationArea = All;
                    Caption = 'Assign Substitute';
                    Image = Employee;
                    ToolTip = 'Assign a substitute employee for this leave.';

                    trigger OnAction()
                    begin
                        Message('Substitute assignment will be implemented');
                    end;
                }

                action("Confirm Substitute")
                {
                    ApplicationArea = All;
                    Caption = 'Confirm Substitute';
                    Image = Completed;
                    ToolTip = 'Confirm substitute employee availability.';

                    trigger OnAction()
                    begin
                        if Rec."Substitute Employee" = '' then
                            Error('No substitute employee assigned.');

                        Rec."Substitute Confirmed" := true;
                        Rec.Modify(true);

                        Message('Substitute confirmed.');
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

                action("Leave Balance")
                {
                    ApplicationArea = All;
                    Caption = 'Leave Balance';
                    Image = Balance;
                    ToolTip = 'View employee leave balance.';

                    trigger OnAction()
                    begin
                        Message('Annual Leave Balance: %1 days', Rec."Annual Leave Balance");
                    end;
                }
            }

            group("Reports")
            {
                Caption = 'Reports';

                action("Leave Report")
                {
                    ApplicationArea = All;
                    Caption = 'Leave Report';
                    Image = Report;
                    ToolTip = 'Generate leave report.';

                    trigger OnAction()
                    begin
                        Message('Leave report will be implemented');
                    end;
                }
            }
        }
    }
}