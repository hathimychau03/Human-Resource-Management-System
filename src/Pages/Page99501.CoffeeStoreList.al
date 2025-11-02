page 99501 "Coffee Store List"
{
    ApplicationArea = All;
    Caption = 'Coffee Store List';
    PageType = List;
    SourceTable = "Coffee Store";
    UsageCategory = Lists;
    CardPageId = "Coffee Store Card";

    layout
    {
        area(content)
        {
            repeater(General)
            {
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

                field("Manager Code"; Rec."Manager Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the manager assigned to this store.';
                }

                field("Phone Number"; Rec."Phone Number")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the phone number of the store.';
                }

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the store.';
                }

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
        }

        area(factboxes)
        {
            // Store Statistics factbox will be implemented later
            // part("Store Statistics"; "Coffee Store Statistics")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "Store Code" = field("Store Code");
            // }
        }
    }

    actions
    {
        area(processing)
        {
            action("Employees")
            {
                ApplicationArea = All;
                Caption = 'Employees';
                Image = Employee;
                RunObject = page "Coffee Employee List";
                RunPageLink = "Store Code" = field("Store Code");
                ToolTip = 'View employees assigned to this store.';
            }

            action("Work Shifts")
            {
                ApplicationArea = All;
                Caption = 'Work Shifts';
                Image = Timeline;
                RunObject = page "Coffee Work Shift List";
                RunPageLink = "Store Code" = field("Store Code");
                ToolTip = 'View work shifts defined for this store.';
            }

            action("Attendance Report")
            {
                ApplicationArea = All;
                Caption = 'Attendance Report';
                Image = Report;
                ToolTip = 'View attendance report for this store.';

                trigger OnAction()
                begin
                    // TODO: Open attendance report
                    Message('Attendance report will be implemented');
                end;
            }
        }

        area(navigation)
        {
            // action("Store Performance")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Performance Metrics';
            //     Image = Statistics;
            //     // RunObject = page "Coffee Performance List"; // Table deleted, moved to Employee JSON
            //     // RunPageLink = "Store Code" = field("Store Code");
            //     ToolTip = 'View performance metrics for this store.';
            // }
        }
    }
}