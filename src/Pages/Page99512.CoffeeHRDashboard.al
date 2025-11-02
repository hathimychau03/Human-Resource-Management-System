page 99512 "Coffee HR Dashboard"
{
    ApplicationArea = All;
    Caption = 'Coffee HR Management Dashboard';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            // Dashboard content will be implemented with parts later
        }
    }

    actions
    {
        area(sections)
        {
            group("Store Management")
            {
                Caption = 'Store Management';
                Image = Setup;

                action("Stores")
                {
                    ApplicationArea = All;
                    Caption = 'Coffee Stores';
                    RunObject = page "Coffee Store List";
                    ToolTip = 'Manage coffee store locations and settings.';
                }

                action("Work Shifts")
                {
                    ApplicationArea = All;
                    Caption = 'Work Shifts';
                    RunObject = page "Coffee Work Shift List";
                    ToolTip = 'Manage work shift templates and schedules.';
                }
            }

            group("Employee Management")
            {
                Caption = 'Employee Management';
                Image = HumanResources;

                action("Employees")
                {
                    ApplicationArea = All;
                    Caption = 'Employees';
                    RunObject = page "Coffee Employee List";
                    ToolTip = 'Manage employee information and profiles.';
                }

                action("Shift Assignments")
                {
                    ApplicationArea = All;
                    Caption = 'Shift Assignments';
                    RunObject = page "Coffee Employee Shift List";
                    ToolTip = 'Manage employee shift assignments.';
                }

                // User Accounts page will be implemented later
                // action("User Accounts")
                // {
                //     ApplicationArea = All;
                //     Caption = 'User Accounts';
                //     RunObject = page "Coffee User Account List";
                //     ToolTip = 'Manage user accounts and permissions.';
                // }
            }

            group("Attendance Management")
            {
                Caption = 'Attendance Management';
                Image = ResourcePlanning;

                // action("Attendance Records")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Attendance Records';
                //     RunObject = page "Coffee Attendance Day List"; // TODO: Create this page
                //     ToolTip = 'View and manage attendance records.';
                // }

                action("Leave Requests")
                {
                    ApplicationArea = All;
                    Caption = 'Leave Requests';
                    RunObject = page "Coffee Leave Request List";
                    ToolTip = 'Manage employee leave requests.';
                }
            }

            group("Payroll Management")
            {
                Caption = 'Payroll Management';
                Image = ResourcePlanning;

                // action("Payroll")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Payroll Records';
                //     RunObject = page "Coffee Payroll Header List"; // TODO: Create this page
                //     ToolTip = 'Manage employee payroll and compensation.';
                // }
            }

            group("Performance Management")
            {
                Caption = 'Performance Management';
                Image = Statistics;

                // action("Performance Metrics")
                // {
                //     ApplicationArea = All;
                //     Caption = 'Performance Metrics';
                //     // RunObject = page "Coffee Performance List"; // Table deleted, moved to Employee JSON
                //     ToolTip = 'Manage employee performance evaluations.';
                // }
            }

            group("System Management")
            {
                Caption = 'System Management';
                Image = Setup;

                // Audit Logs page will be implemented later
                // action("Audit Logs")
                // {
                //     ApplicationArea = All;
                //     Caption = 'System Audit Logs';
                //     RunObject = page "Coffee Audit Log List";
                //     ToolTip = 'View system audit logs and security events.';
                // }

                action("System Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Coffee HR Setup';
                    ToolTip = 'Configure system settings and parameters.';
                }
            }
        }

        area(processing)
        {
            group("Quick Actions")
            {
                Caption = 'Quick Actions';

                action("New Employee")
                {
                    ApplicationArea = All;
                    Caption = 'New Employee';
                    RunObject = page "Coffee Employee Card";
                    RunPageMode = Create;
                    ToolTip = 'Create a new employee record.';
                }

                action("New Store")
                {
                    ApplicationArea = All;
                    Caption = 'New Store';
                    RunObject = page "Coffee Store Card";
                    RunPageMode = Create;
                    ToolTip = 'Create a new store location.';
                }

                action("New Shift")
                {
                    ApplicationArea = All;
                    Caption = 'New Work Shift';
                    Image = NewTimesheet;
                    RunObject = page "Coffee Work Shift Card";
                    RunPageMode = Create;
                    ToolTip = 'Create a new work shift template.';
                }
            }

            group("Reports")
            {
                Caption = 'Reports';

                action("Daily Attendance")
                {
                    ApplicationArea = All;
                    Caption = 'Daily Attendance Report';
                    Image = Report;
                    ToolTip = 'Generate daily attendance report.';
                }

                action("Monthly Payroll")
                {
                    ApplicationArea = All;
                    Caption = 'Monthly Payroll Report';
                    Image = Report;
                    ToolTip = 'Generate monthly payroll report.';
                }

                action("Performance Summary")
                {
                    ApplicationArea = All;
                    Caption = 'Performance Summary';
                    Image = Report;
                    ToolTip = 'Generate performance summary report.';
                }
            }
        }

        area(creation)
        {
            action("Employee Onboarding")
            {
                ApplicationArea = All;
                Caption = 'Employee Onboarding';
                ToolTip = 'Start employee onboarding process.';
            }
        }

        area(reporting)
        {
            action("HR Analytics")
            {
                ApplicationArea = All;
                Caption = 'HR Analytics Dashboard';
                ToolTip = 'View HR analytics and insights.';
            }
        }
    }
}