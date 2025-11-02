page 99504 "Coffee Employee Card"
{
    ApplicationArea = All;
    Caption = 'Coffee Employee Card';
    PageType = Card;
    SourceTable = "Coffee Employee";

    layout
    {
        area(content)
        {
            group("General")
            {
                Caption = 'General Information';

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

                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the first name of the employee.';
                }

                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last name of the employee.';
                }

                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of birth of the employee.';
                }

                field("Gender"; Rec."Gender")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the gender of the employee.';
                }

                field("ID Number"; Rec."ID Number")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ID number (CCCD/CMND) of the employee.';
                }

                field("Status"; Rec."Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the employee.';
                }
            }

            group("Contact Information")
            {
                Caption = 'Contact Information';

                field("Phone Number"; Rec."Phone Number")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the phone number of the employee.';
                }

                field("Mobile Phone"; Rec."Mobile Phone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mobile phone number of the employee.';
                }

                field("Email"; Rec."Email")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the email address of the employee.';
                }

                field("Address"; Rec."Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the address of the employee.';
                }

                field("City"; Rec."City")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city where the employee lives.';
                }

                field("Province"; Rec."Province")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the province where the employee lives.';
                }
            }

            group("Employment Details")
            {
                Caption = 'Employment Details';

                field("Store Code"; Rec."Store Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the store where the employee works.';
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

                field("Hire Date"; Rec."Hire Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hire date of the employee.';
                }

                field("Contract Type"; Rec."Contract Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract type of the employee.';
                }
            }

            group("Compensation")
            {
                Caption = 'Compensation';

                field("Basic Salary"; Rec."Basic Salary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the basic salary of the employee.';
                }

                field("Hourly Rate"; Rec."Hourly Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hourly rate of the employee.';
                }
            }

            group("Banking Information")
            {
                Caption = 'Banking & Tax Information';

                field("Bank Account"; Rec."Bank Account")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bank account number of the employee.';
                }

                field("Bank Name"; Rec."Bank Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bank name of the employee.';
                }

                field("Tax Code"; Rec."Tax Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tax code of the employee.';
                }

                field("Social Insurance"; Rec."Social Insurance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the social insurance number of the employee.';
                }
            }

            group("Emergency Information")
            {
                Caption = 'Emergency Contact Information';

                field("Emergency Contact Name"; Rec."Emergency Contact")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the emergency contact person.';
                }

                field("Emergency Phone Number"; Rec."Emergency Phone")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the emergency contact phone number.';
                }
            }

            group("Audit Information")
            {
                Caption = 'Audit Information';

                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies when the employee record was created.';
                }

                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies who created the employee record.';
                }

                field("Modified Date"; Rec."Modified Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies when the employee record was last modified.';
                }

                field("Modified By"; Rec."Modified By")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies who last modified the employee record.';
                }
            }
        }

        area(factboxes)
        {
            // Attendance Summary factbox will be implemented later
            // part("Attendance Summary"; "Coffee Attendance Summary")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Attendance Summary';
            // }

            // Performance Summary factbox will be implemented later
            // part("Performance Summary"; "Coffee Performance Summary")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Performance Summary';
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

                action("Create User Account")
                {
                    ApplicationArea = All;
                    Caption = 'Create User Account';
                    Image = User;
                    ToolTip = 'Create a user account for this employee.';

                    trigger OnAction()
                    var
                        UserAccount: Record "Coffee User Account";
                    begin
                        // Create user account logic
                        if UserAccount.Get(Rec."Employee Code") then
                            Error('User account already exists for this employee.');

                        UserAccount.Init();
                        UserAccount."User ID" := Rec."Employee Code";
                        UserAccount."Employee Code" := Rec."Employee Code";
                        UserAccount."Username" := LowerCase(Rec."Employee Code");
                        UserAccount."Email" := Rec."Email";
                        UserAccount."Role" := UserAccount."Role"::STAFF;
                        UserAccount.Insert(true);

                        Message('User account created successfully for employee %1', Rec."Employee Name");
                    end;
                }

                action("Biometric Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Biometric Setup';
                    Image = Setup;
                    ToolTip = 'Setup biometric data for this employee.';

                    trigger OnAction()
                    begin
                        Message('Biometric setup will be implemented');
                    end;
                }
            }

            group("View Records")
            {
                Caption = 'View Records';

                action("Attendance Records")
                {
                    ApplicationArea = All;
                    Caption = 'Attendance Records';
                    Image = CalendarMachine;
                    ToolTip = 'View attendance records for this employee.';

                    trigger OnAction()
                    begin
                        Message('Attendance records will be implemented');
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
                        Message('Payroll history will be implemented');
                    end;
                }

                action("Performance Reviews")
                {
                    ApplicationArea = All;
                    Caption = 'Performance Reviews';
                    Image = Statistics;
                    ToolTip = 'View performance reviews for this employee.';

                    trigger OnAction()
                    begin
                        Message('Performance reviews will be implemented');
                    end;
                }
            }
        }
    }
}