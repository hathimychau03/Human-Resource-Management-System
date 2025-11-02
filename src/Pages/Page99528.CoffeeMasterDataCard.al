page 99528 "Coffee Master Data Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Coffee Master Data";
    Caption = 'Master Data Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of master data entry.';

                    trigger OnValidate()
                    begin
                        UpdateFieldVisibility();
                    end;
                }

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this entry.';
                }

                field("Name"; Rec."Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of this entry.';
                }

                field("Parent Code"; Rec."Parent Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the parent entry code (for hierarchical structure).';
                    Visible = ShowDepartmentFields or ShowPositionFields;
                }

                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this entry.';
                    MultiLine = true;
                }

                field("Is Active"; Rec."Is Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this entry is active.';
                }
            }

            group("Department Details")
            {
                Caption = 'Department Details';
                Visible = ShowDepartmentFields;

                field("Manager Code"; Rec."Manager Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the manager for this department.';
                }

                field("Department Head Count"; Rec."Department Head Count")
                {
                    ApplicationArea = All;
                    Caption = 'Head Count';
                    ToolTip = 'Shows the number of employees in this department.';
                    Editable = false;
                }
            }

            group("Position Details")
            {
                Caption = 'Position Details';
                Visible = ShowPositionFields;

                field("Job Level"; Rec."Job Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the job level for this position.';
                }

                field("Min Salary"; Rec."Min Salary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum salary for this position.';
                }

                field("Max Salary"; Rec."Max Salary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum salary for this position.';
                }

                field("Position Employee Count"; Rec."Position Employee Count")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Count';
                    ToolTip = 'Shows the number of employees in this position.';
                    Editable = false;
                }
            }

            group("Salary Grade Details")
            {
                Caption = 'Salary Grade Details';
                Visible = ShowSalaryGradeFields;

                field("Base Salary"; Rec."Base Salary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base salary for this grade.';
                }

                group("Multipliers")
                {
                    Caption = 'Rate Multipliers';

                    field("Overtime Multiplier"; Rec."Overtime Multiplier")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the overtime rate multiplier (default 1.5x).';
                    }

                    field("Holiday Multiplier"; Rec."Holiday Multiplier")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the holiday rate multiplier (default 2.0x).';
                    }

                    field("Night Shift Multiplier"; Rec."Night Shift Multiplier")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the night shift rate multiplier (default 1.3x).';
                    }
                }

                field("Grade Employee Count"; Rec."Grade Employee Count")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Count';
                    ToolTip = 'Shows the number of employees in this salary grade.';
                    Editable = false;
                }
            }

            group("System Information")
            {
                Caption = 'System Information';

                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who created this entry.';
                    Editable = false;
                }

                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this entry was created.';
                    Editable = false;
                }

                // field("Last Modified By"; Rec."Last Modified By")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies who last modified this entry.';
                //     Editable = false;
                // }

                // field("Last Modified Date"; Rec."Last Modified Date")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies when this entry was last modified.';
                //     Editable = false;
                // }
            }
        }

        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Employees")
            {
                ApplicationArea = All;
                Caption = 'View Employees';
                Image = Employee;
                ToolTip = 'View employees related to this entry.';

                trigger OnAction()
                var
                    Employee: Record "Coffee Employee";
                    EmployeeList: Page "Coffee Employee List";
                begin
                    case Rec."Entry Type" of
                        Rec."Entry Type"::Department:
                            begin
                                Employee.SetRange("Department Code", Rec.Code);
                                EmployeeList.SetTableView(Employee);
                                EmployeeList.Run();
                            end;
                        Rec."Entry Type"::Position:
                            begin
                                Employee.SetRange("Position Code", Rec.Code);
                                EmployeeList.SetTableView(Employee);
                                EmployeeList.Run();
                            end;
                        Rec."Entry Type"::"Salary Grade":
                            begin
                                Employee.SetRange("Salary Grade Code", Rec.Code);
                                EmployeeList.SetTableView(Employee);
                                EmployeeList.Run();
                            end;
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateFieldVisibility();
    end;

    trigger OnOpenPage()
    begin
        UpdateFieldVisibility();
    end;

    local procedure UpdateFieldVisibility()
    begin
        ShowDepartmentFields := (Rec."Entry Type" = Rec."Entry Type"::Department);
        ShowPositionFields := (Rec."Entry Type" = Rec."Entry Type"::Position);
        ShowSalaryGradeFields := (Rec."Entry Type" = Rec."Entry Type"::"Salary Grade");
    end;

    var
        ShowDepartmentFields: Boolean;
        ShowPositionFields: Boolean;
        ShowSalaryGradeFields: Boolean;
}
