page 99502 "Coffee Store Card"
{
    ApplicationArea = All;
    Caption = 'Coffee Store Card';
    PageType = Card;
    SourceTable = "Coffee Store";

    layout
    {
        area(content)
        {
            group("General")
            {
                Caption = 'General Information';

                field("Store Code"; Rec."Store Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the store.';
                }

                field("Store Name"; Rec."Store Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the store.';
                }

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the store.';
                }

                field("Manager Code"; Rec."Manager Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the manager assigned to this store.';
                }
            }

            group("Contact Information")
            {
                Caption = 'Contact Information';

                field("Address"; Rec."Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the address of the store.';
                }

                field("Ward"; Rec."Ward")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ward where the store is located.';
                }
                field("City"; Rec."City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the City where the store is located.';
                }

                field("Phone Number"; Rec."Phone Number")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the phone number of the store.';
                }

                field("Email"; Rec."Email")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the email address of the store.';
                }
            }

            group("Operating Hours")
            {
                Caption = 'Operating Hours';

                field("Opening Time"; Rec."Opening Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the opening time of the store.';
                }

                field("Closing Time"; Rec."Closing Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the closing time of the store.';
                }
            }

            group("Location Settings")
            {
                Caption = 'GPS Location & Check-in Settings';

                field("GPS Latitude"; Rec."GPS Latitude")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the GPS latitude coordinate of the store.';
                }

                field("GPS Longitude"; Rec."GPS Longitude")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the GPS longitude coordinate of the store.';
                }

                field("Check-in Radius (m)"; Rec."Check-in Radius (m)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the allowed radius in meters for mobile check-in.';
                }
            }

            group("Audit Information")
            {
                Caption = 'Audit Information';

                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies when the store record was created.';
                }

                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies who created the store record.';
                }
            }
        }

        area(factboxes)
        {
            // Employee Summary factbox will be implemented later
            // part("Employee Summary"; "Coffee Employee Summary")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Employee Summary';
            // }
        }
    }

    actions
    {
        area(processing)
        {
            group("Store Management")
            {
                Caption = 'Store Management';

                action("Employees")
                {
                    ApplicationArea = All;
                    Caption = 'Employees';
                    Image = Employee;
                    ToolTip = 'View and manage employees assigned to this store.';

                    trigger OnAction()
                    begin
                        // TODO: Open employee list filtered by store
                        Message('Employee management will be implemented');
                    end;
                }

                action("Work Shifts")
                {
                    ApplicationArea = All;
                    Caption = 'Work Shifts';
                    Image = Timeline;
                    ToolTip = 'View and manage work shifts for this store.';

                    trigger OnAction()
                    begin
                        // TODO: Open work shift list filtered by store
                        Message('Work shift management will be implemented');
                    end;
                }

                action("Attendance Overview")
                {
                    ApplicationArea = All;
                    Caption = 'Attendance Overview';
                    Image = CalendarMachine;
                    ToolTip = 'View attendance overview for this store.';

                    trigger OnAction()
                    begin
                        // TODO: Open attendance overview
                        Message('Attendance overview will be implemented');
                    end;
                }
            }

            group("Reports")
            {
                Caption = 'Reports';

                action("Store Performance Report")
                {
                    ApplicationArea = All;
                    Caption = 'Performance Report';
                    Image = Report;
                    ToolTip = 'Generate performance report for this store.';

                    trigger OnAction()
                    begin
                        // TODO: Generate store performance report
                        Message('Store performance report will be implemented');
                    end;
                }

                action("Employee Statistics")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Statistics';
                    Image = Statistics;
                    ToolTip = 'View employee statistics for this store.';

                    trigger OnAction()
                    begin
                        // TODO: Show employee statistics
                        Message('Employee statistics will be implemented');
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
        Rec."Check-in Radius (m)" := 50; // Default radius
    end;
}