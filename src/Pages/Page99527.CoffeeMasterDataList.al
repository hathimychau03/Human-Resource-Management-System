page 99527 "Coffee Master Data List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Coffee Master Data";
    Caption = 'Master Data List';
    // CardPageId = "Coffee Master Data Card";
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of master data entry.';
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
                }

                // Department specific fields
                field("Manager Code"; Rec."Manager Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the manager for this department.';
                    Visible = ShowDepartmentFields;
                }

                field("Department Head Count"; Rec."Department Head Count")
                {
                    ApplicationArea = All;
                    Caption = 'Head Count';
                    ToolTip = 'Shows the number of employees in this department.';
                    Visible = ShowDepartmentFields;
                }

                // Position specific fields
                field("Job Level"; Rec."Job Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the job level for this position.';
                    Visible = ShowPositionFields;
                }

                field("Min Salary"; Rec."Min Salary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum salary for this position.';
                    Visible = ShowPositionFields;
                }

                field("Max Salary"; Rec."Max Salary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum salary for this position.';
                    Visible = ShowPositionFields;
                }

                field("Position Employee Count"; Rec."Position Employee Count")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Count';
                    ToolTip = 'Shows the number of employees in this position.';
                    Visible = ShowPositionFields;
                }

                // Salary Grade specific fields
                field("Base Salary"; Rec."Base Salary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base salary for this grade.';
                    Visible = ShowSalaryGradeFields;
                }

                field("Overtime Multiplier"; Rec."Overtime Multiplier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the overtime rate multiplier.';
                    Visible = ShowSalaryGradeFields;
                }

                field("Holiday Multiplier"; Rec."Holiday Multiplier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the holiday rate multiplier.';
                    Visible = ShowSalaryGradeFields;
                }

                field("Night Shift Multiplier"; Rec."Night Shift Multiplier")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the night shift rate multiplier.';
                    Visible = ShowSalaryGradeFields;
                }

                field("Is Active"; Rec."Is Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this entry is active.';
                }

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
        area(Processing)
        {
            action("Show All")
            {
                ApplicationArea = All;
                Caption = 'Show All';
                Image = ShowList;
                ToolTip = 'Show all master data entries.';

                trigger OnAction()
                begin
                    Rec.SetRange("Entry Type");
                    UpdateFieldVisibility();
                end;
            }

            action("Show Departments")
            {
                ApplicationArea = All;
                Caption = 'Departments';
                Image = Job;
                ToolTip = 'Show only department entries.';

                trigger OnAction()
                begin
                    Rec.SetRange("Entry Type", Rec."Entry Type"::Department);
                    UpdateFieldVisibility();
                end;
            }

            action("Show Positions")
            {
                ApplicationArea = All;
                Caption = 'Positions';
                Image = Job;
                ToolTip = 'Show only position entries.';

                trigger OnAction()
                begin
                    Rec.SetRange("Entry Type", Rec."Entry Type"::Position);
                    UpdateFieldVisibility();
                end;
            }

            action("Show Salary Grades")
            {
                ApplicationArea = All;
                Caption = 'Salary Grades';
                Image = PaymentJournal;
                ToolTip = 'Show only salary grade entries.';

                trigger OnAction()
                begin
                    Rec.SetRange("Entry Type", Rec."Entry Type"::"Salary Grade");
                    UpdateFieldVisibility();
                end;
            }
        }

        area(Navigation)
        {
            action("Employees")
            {
                ApplicationArea = All;
                Caption = 'Employees';
                Image = Employee;
                ToolTip = 'View employees related to this entry.';
                RunObject = page "Coffee Employee List";
                RunPageLink = "Department Code" = field("Code");
                Enabled = ShowDepartmentFields;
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
