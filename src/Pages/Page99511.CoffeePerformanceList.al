page 99511 "Coffee Performance List"
{
    ApplicationArea = All;
    Caption = 'Coffee Performance List';
    PageType = List;
    SourceTable = "Coffee Performance Metrics";
    UsageCategory = Lists;
    // CardPageId = "Coffee Performance Card"; // Will be implemented later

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

                field("Store Code"; Rec."Store Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the store code.';
                }

                field("Evaluation Period"; Rec."Evaluation Period")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the evaluation period.';
                }

                field("Period Type"; Rec."Period Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the period type.';
                }

                field("Attendance Rate"; Rec."Attendance Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attendance rate percentage.';
                }

                field("Punctuality Rate"; Rec."Punctuality Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the punctuality rate percentage.';
                }

                field("Overall Rating"; Rec."Overall Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overall rating.';
                }

                field("Performance Grade"; Rec."Performance Grade")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the performance grade.';
                }

                field("Goal Achievement Rate"; Rec."Goal Achievement Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the goal achievement rate.';
                }

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the performance review.';
                }

                field("Review Date"; Rec."Review Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the review date.';
                }

                field("Reviewed By"; Rec."Reviewed By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who reviewed the performance.';
                }
            }
        }

        area(factboxes)
        {
            // Performance Details factbox will be implemented later
            // part("Performance Details"; "Coffee Performance Details")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Performance Details';
            // }
        }
    }

    actions
    {
        area(processing)
        {
            group("Performance Management")
            {
                Caption = 'Performance Management';

                action("Start Review")
                {
                    ApplicationArea = All;
                    Caption = 'Start Review';
                    Image = Start;
                    ToolTip = 'Start performance review process.';

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::Draft then
                            Error('Only draft performance records can be started for review.');

                        Rec.Status := Rec.Status::InReview;
                        Rec.Modify(true);

                        Message('Performance review started.');
                    end;
                }

                action("Complete Review")
                {
                    ApplicationArea = All;
                    Caption = 'Complete Review';
                    Image = Completed;
                    ToolTip = 'Complete performance review.';

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::InReview then
                            Error('Only reviews in progress can be completed.');

                        Rec.Status := Rec.Status::Completed;
                        Rec."Review Date" := Today;
                        Rec."Reviewed By" := UserId;
                        Rec.Modify(true);

                        Message('Performance review completed.');
                    end;
                }

                action("Approve Review")
                {
                    ApplicationArea = All;
                    Caption = 'Approve Review';
                    Image = Approve;
                    ToolTip = 'Approve performance review.';

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::Completed then
                            Error('Only completed reviews can be approved.');

                        Rec.Status := Rec.Status::Approved;
                        Rec.Modify(true);

                        Message('Performance review approved.');
                    end;
                }

                action("Set Next Review")
                {
                    ApplicationArea = All;
                    Caption = 'Set Next Review Date';
                    Image = Calendar;
                    ToolTip = 'Set next review date.';

                    trigger OnAction()
                    begin
                        case Rec."Period Type" of
                            Rec."Period Type"::Monthly:
                                Rec."Next Review Date" := CalcDate('+1M', Rec."Evaluation Period");
                            Rec."Period Type"::Quarterly:
                                Rec."Next Review Date" := CalcDate('+3M', Rec."Evaluation Period");
                            Rec."Period Type"::Yearly:
                                Rec."Next Review Date" := CalcDate('+1Y', Rec."Evaluation Period");
                        end;

                        Rec.Modify(true);
                        Message('Next review date set to %1', Rec."Next Review Date");
                    end;
                }
            }

            group("Goal Management")
            {
                Caption = 'Goal Management';

                action("Set Goals")
                {
                    ApplicationArea = All;
                    Caption = 'Set Goals';
                    Image = SetupList;
                    ToolTip = 'Set performance goals for this employee.';

                    trigger OnAction()
                    begin
                        Message('Goal setting functionality will be implemented');
                    end;
                }

                action("Update Progress")
                {
                    ApplicationArea = All;
                    Caption = 'Update Progress';
                    Image = UpdateDescription;
                    ToolTip = 'Update goal progress.';

                    trigger OnAction()
                    begin
                        Message('Goal progress update will be implemented');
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

                action("Attendance History")
                {
                    ApplicationArea = All;
                    Caption = 'Attendance History';
                    Image = CalendarMachine;
                    ToolTip = 'View attendance history for this period.';

                    trigger OnAction()
                    begin
                        Message('Attendance history view will be implemented');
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
                    ToolTip = 'Generate performance report.';

                    trigger OnAction()
                    begin
                        Message('Performance report will be implemented');
                    end;
                }

                action("Trend Analysis")
                {
                    ApplicationArea = All;
                    Caption = 'Trend Analysis';
                    Image = Statistics;
                    ToolTip = 'View performance trend analysis.';

                    trigger OnAction()
                    begin
                        Message('Trend analysis will be implemented');
                    end;
                }
            }
        }
    }
}