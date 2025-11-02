page 99505 "Coffee Work Shift List"
{
    ApplicationArea = All;
    Caption = 'Coffee Work Shift List';
    PageType = List;
    SourceTable = "Coffee Work Shift";
    UsageCategory = Lists;
    CardPageId = "Coffee Work Shift Card";

    layout
    {
        area(content)
        {
            repeater(General)
            {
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

                field("Net Work Hours"; Rec."Net Work Hours")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the net working hours of the shift.';
                }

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

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status of the work shift.';
                }
            }
        }

        area(factboxes)
        {
            // Shift Statistics factbox will be implemented later
            // part("Shift Statistics"; "Coffee Shift Statistics")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Shift Statistics';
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

                action("Employee Assignments")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Assignments';
                    Image = Employee;
                    ToolTip = 'View employee assignments for this shift.';

                    trigger OnAction()
                    begin
                        Message('Employee assignments will be implemented');
                    end;
                }

                action("Copy Shift")
                {
                    ApplicationArea = All;
                    Caption = 'Copy Shift';
                    Image = Copy;
                    ToolTip = 'Copy this shift to create a new one.';

                    trigger OnAction()
                    var
                        NewShift: Record "Coffee Work Shift";
                        NextShiftCode: Code[20];
                    begin
                        NextShiftCode := GetNextShiftCode();

                        NewShift.Init();
                        NewShift.TransferFields(Rec);
                        NewShift."Shift Code" := NextShiftCode;
                        NewShift."Shift Name" := Rec."Shift Name" + ' (Copy)';
                        NewShift.Insert(true);

                        Message('Shift %1 has been copied to %2', Rec."Shift Code", NextShiftCode);
                    end;
                }
            }

            group("Reports")
            {
                Caption = 'Reports';

                action("Shift Schedule Report")
                {
                    ApplicationArea = All;
                    Caption = 'Schedule Report';
                    Image = Report;
                    ToolTip = 'Generate shift schedule report.';

                    trigger OnAction()
                    begin
                        Message('Shift schedule report will be implemented');
                    end;
                }
            }
        }
    }

    local procedure GetNextShiftCode(): Code[20]
    var
        WorkShift: Record "Coffee Work Shift";
        NextNo: Integer;
    begin
        WorkShift.SetCurrentKey("Shift Code");
        if WorkShift.FindLast() then begin
            NextNo := 1;
            if Evaluate(NextNo, CopyStr(WorkShift."Shift Code", 3)) then
                NextNo += 1;
        end else
            NextNo := 1;

        exit('SH' + Format(NextNo, 6, '<Integer,6><Filler Character,0>'));
    end;
}