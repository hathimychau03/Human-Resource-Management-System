page 99531 "Coffee Employee History List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Coffee Employee History";
    Caption = 'Employee History List';
    Editable = false;
    SourceTableView = sorting("Entry No.") order(descending);

    layout
    {
        area(Content)
        {
            repeater(Group)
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

                // field("Employee Name"; Rec."Employee Name")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the employee name.';
                // }

                field("History Type"; Rec."History Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of history record.';
                    StyleExpr = HistoryTypeStyleExpr;
                }

                field("Change Date"; Rec."Change Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the change.';
                }

                field("Effective From"; Rec."Effective From")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this change becomes effective.';
                }

                field("Effective To"; Rec."Effective To")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this change ends.';
                }

                // Assignment fields
                field("From Store Code"; Rec."From Store Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the source store code.';
                    Visible = ShowAssignmentFields;
                }

                field("To Store Code"; Rec."To Store Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination store code.';
                    Visible = ShowAssignmentFields;
                }

                field("Assignment Type"; Rec."Assignment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of assignment.';
                    Visible = ShowAssignmentFields;
                }

                // Contract fields
                field("Contract Type"; Rec."Contract Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract type.';
                    Visible = ShowContractFields;
                }

                field("Contract Number"; Rec."Contract Number")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract number.';
                    Visible = ShowContractFields;
                }

                // Salary fields
                field("Old Salary"; Rec."Old Salary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the old salary amount.';
                    Visible = ShowSalaryFields;
                }

                field("New Salary"; Rec."New Salary")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the new salary amount.';
                    Visible = ShowSalaryFields;
                }

                field("Salary Difference"; Rec."Salary Difference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the salary difference.';
                    Visible = ShowSalaryFields;
                    StyleExpr = SalaryDiffStyleExpr;
                }

                field("Percentage Change"; Rec."Percentage Change")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the percentage change.';
                    Visible = ShowSalaryFields;
                }

                // Position/Department fields
                field("Old Position Code"; Rec."Old Position Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the old position code.';
                    Visible = ShowPositionFields;
                }

                field("New Position Code"; Rec."New Position Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the new position code.';
                    Visible = ShowPositionFields;
                }

                field("Old Department Code"; Rec."Old Department Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the old department code.';
                    Visible = ShowDepartmentFields;
                }

                field("New Department Code"; Rec."New Department Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the new department code.';
                    Visible = ShowDepartmentFields;
                }

                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the approval status.';
                }

                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who approved this change.';
                }

                field("Change Reason"; Rec."Change Reason")
                {
                    ApplicationArea = All;
                    Caption = 'Reason';
                    ToolTip = 'Specifies the reason for this change.';
                }

                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who created this entry.';
                }

                field("Created Date"; Rec."Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this entry was created.';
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
                ToolTip = 'Show all history records.';

                trigger OnAction()
                begin
                    Rec.SetRange("History Type");
                    Rec.SetRange("Employee Code");
                    UpdateFieldVisibility();
                end;
            }

            group("Filter by Type")
            {
                Caption = 'Filter by Type';

                action("Assignments")
                {
                    ApplicationArea = All;
                    Caption = 'Assignments';
                    Image = EntriesList;
                    ToolTip = 'Show only assignment history.';

                    trigger OnAction()
                    begin
                        Rec.SetRange("History Type", Rec."History Type"::Assignment);
                        UpdateFieldVisibility();
                    end;
                }

                action("Contracts")
                {
                    ApplicationArea = All;
                    Caption = 'Contracts';
                    Image = Document;
                    ToolTip = 'Show only contract history.';

                    trigger OnAction()
                    begin
                        Rec.SetRange("History Type", Rec."History Type"::Contract);
                        UpdateFieldVisibility();
                    end;
                }

                action("Salary Changes")
                {
                    ApplicationArea = All;
                    Caption = 'Salary Changes';
                    Image = PaymentJournal;
                    ToolTip = 'Show only salary history.';

                    trigger OnAction()
                    begin
                        Rec.SetRange("History Type", Rec."History Type"::Salary);
                        UpdateFieldVisibility();
                    end;
                }

                action("Position Changes")
                {
                    ApplicationArea = All;
                    Caption = 'Position Changes';
                    Image = Job;
                    ToolTip = 'Show only position history.';

                    trigger OnAction()
                    begin
                        Rec.SetRange("History Type", Rec."History Type"::Position);
                        UpdateFieldVisibility();
                    end;
                }

                action("Department Changes")
                {
                    ApplicationArea = All;
                    Caption = 'Department Changes';
                    Image = Job;
                    ToolTip = 'Show only department history.';

                    trigger OnAction()
                    begin
                        Rec.SetRange("History Type", Rec."History Type"::Department);
                        UpdateFieldVisibility();
                    end;
                }
            }

            action("Employee Card")
            {
                ApplicationArea = All;
                Caption = 'View Employee';
                Image = Employee;
                ToolTip = 'Open the employee card.';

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
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateFieldVisibility();
        UpdateStyleExpr();
    end;

    trigger OnOpenPage()
    begin
        UpdateFieldVisibility();
    end;

    local procedure UpdateFieldVisibility()
    begin
        ShowAssignmentFields := (Rec."History Type" = Rec."History Type"::Assignment);
        ShowContractFields := (Rec."History Type" = Rec."History Type"::Contract);
        ShowSalaryFields := (Rec."History Type" = Rec."History Type"::Salary);
        ShowPositionFields := (Rec."History Type" = Rec."History Type"::Position);
        ShowDepartmentFields := (Rec."History Type" = Rec."History Type"::Department);
    end;

    local procedure UpdateStyleExpr()
    begin
        // Style for History Type
        case Rec."History Type" of
            Rec."History Type"::Assignment:
                HistoryTypeStyleExpr := 'Attention';
            Rec."History Type"::Contract:
                HistoryTypeStyleExpr := 'Strong';
            Rec."History Type"::Salary:
                HistoryTypeStyleExpr := 'Favorable';
            Rec."History Type"::Position, Rec."History Type"::Department:
                HistoryTypeStyleExpr := 'AttentionAccent';
            Rec."History Type"::Termination:
                HistoryTypeStyleExpr := 'Unfavorable';
        end;

        // Style for Salary Difference
        if Rec."Salary Difference" > 0 then
            SalaryDiffStyleExpr := 'Favorable'
        else if Rec."Salary Difference" < 0 then
            SalaryDiffStyleExpr := 'Unfavorable'
        else
            SalaryDiffStyleExpr := 'Standard';
    end;

    var
        ShowAssignmentFields: Boolean;
        ShowContractFields: Boolean;
        ShowSalaryFields: Boolean;
        ShowPositionFields: Boolean;
        ShowDepartmentFields: Boolean;
        HistoryTypeStyleExpr: Text;
        SalaryDiffStyleExpr: Text;
}
