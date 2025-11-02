page 99508 "Coffee Attendance List"
{
    ApplicationArea = All;
    Caption = 'Coffee Attendance List';
    PageType = List;
    SourceTable = "Coffee Attendance";
    UsageCategory = Lists;
    // CardPageId = "Coffee Attendance Card"; // Will be implemented later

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

                field("Attendance Date"; Rec."Attendance Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attendance date.';
                }

                field("Attendance Time"; Rec."Attendance Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attendance time.';
                }

                field("Attendance Type"; Rec."Attendance Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of attendance record.';
                }

                field("Check Method"; Rec."Check Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the method used for check-in/out.';
                }

                field("Verification Status"; Rec."Verification Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the verification status.';
                }

                field("Is Valid Location"; Rec."Is Valid Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the location is valid.';
                }

                field("Distance from Store (m)"; Rec."Distance from Store (m)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the distance from store in meters.';
                }

                field("Exception Type"; Rec."Exception Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of exception if any.';
                }

                field("Sync Status"; Rec."Sync Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the synchronization status.';
                }
            }
        }

        area(factboxes)
        {
            // Attendance Details factbox will be implemented later
            // part("Attendance Details"; "Coffee Attendance Details")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Attendance Details';
            // }
        }
    }

    actions
    {
        area(processing)
        {
            group("Attendance Management")
            {
                Caption = 'Attendance Management';

                action("Verify Attendance")
                {
                    ApplicationArea = All;
                    Caption = 'Verify Attendance';
                    Image = Approve;
                    ToolTip = 'Verify this attendance record.';

                    trigger OnAction()
                    begin
                        if Rec."Verification Status" = Rec."Verification Status"::Verified then
                            Error('Attendance record is already verified.');

                        Rec."Verification Status" := Rec."Verification Status"::Verified;
                        Rec.Modify(true);

                        Message('Attendance record verified successfully.');
                    end;
                }

                action("Manual Override")
                {
                    ApplicationArea = All;
                    Caption = 'Manual Override';
                    Image = ChangeStatus;
                    ToolTip = 'Manually override this attendance record.';

                    trigger OnAction()
                    begin
                        Rec."Verification Status" := Rec."Verification Status"::ManualOverride;
                        Rec."Approved By" := UserId;
                        Rec."Approval Date" := Today;
                        Rec.Modify(true);

                        Message('Attendance record manually overridden.');
                    end;
                }

                action("Add Manager Note")
                {
                    ApplicationArea = All;
                    Caption = 'Add Manager Note';
                    Image = Note;
                    ToolTip = 'Add a manager note to this attendance record.';

                    trigger OnAction()
                    begin
                        // TODO: Implement manager note dialog
                        Message('Manager note functionality will be implemented');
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

                action("Shift Assignment")
                {
                    ApplicationArea = All;
                    Caption = 'Shift Assignment';
                    Image = Timeline;
                    ToolTip = 'View related shift assignment.';

                    trigger OnAction()
                    var
                        EmployeeShift: Record "Coffee Employee Shift";
                    begin
                        if Rec."Shift Assignment Entry" <> 0 then begin
                            if EmployeeShift.Get(Rec."Shift Assignment Entry") then begin
                                // TODO: Open shift assignment card
                                Message('Shift assignment: Entry %1', EmployeeShift."Entry No.");
                            end;
                        end else
                            Message('No shift assignment linked to this attendance record.');
                    end;
                }
            }

            group("Reports")
            {
                Caption = 'Reports';

                action("Attendance Summary")
                {
                    ApplicationArea = All;
                    Caption = 'Attendance Summary';
                    Image = Report;
                    ToolTip = 'Generate attendance summary report.';

                    trigger OnAction()
                    begin
                        Message('Attendance summary report will be implemented');
                    end;
                }

                action("Exception Report")
                {
                    ApplicationArea = All;
                    Caption = 'Exception Report';
                    Image = ErrorLog;
                    ToolTip = 'Generate exception report.';

                    trigger OnAction()
                    begin
                        Message('Exception report will be implemented');
                    end;
                }
            }
        }

        area(navigation)
        {
            action("View on Map")
            {
                ApplicationArea = All;
                Caption = 'View on Map';
                Image = Map;
                ToolTip = 'View attendance location on map.';

                trigger OnAction()
                begin
                    if (Rec."GPS Latitude" <> 0) and (Rec."GPS Longitude" <> 0) then
                        Message('GPS Location: Lat %1, Lng %2', Rec."GPS Latitude", Rec."GPS Longitude")
                    else
                        Message('No GPS location recorded for this attendance.');
                end;
            }
        }
    }
}