page 99529 "Coffee Compensation Type List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Coffee Compensation Type";
    Caption = 'Compensation Type List';
    // CardPageId = "Coffee Compensation Type Card";
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Type Category"; Rec."Type Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is an Allowance or Deduction.';
                    StyleExpr = CategoryStyleExpr;
                }

                field("Type Code"; Rec."Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this compensation type.';
                }

                field("Type Name"; Rec."Type Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of this compensation type.';
                }

                field("Calculation Method"; Rec."Calculation Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how the amount is calculated.';
                }

                field("Default Amount"; Rec."Default Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default fixed amount.';
                    Visible = ShowFixedAmount;
                }

                field("Default Percentage"; Rec."Default Percentage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default percentage rate.';
                    Visible = ShowPercentage;
                }

                field("Is Taxable"; Rec."Is Taxable")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this compensation is subject to income tax.';
                }

                field("Is Insurance Subject"; Rec."Is Insurance Subject")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this compensation is subject to insurance.';
                }

                field("Auto Apply to Payroll"; Rec."Auto Apply to Payroll")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this should be automatically applied to payroll.';
                    Visible = ShowAllowanceFields;
                }

                field("Is Active"; Rec."Is Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this compensation type is active.';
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
                ToolTip = 'Show all compensation types.';

                trigger OnAction()
                begin
                    Rec.SetRange("Type Category");
                    UpdateFieldVisibility();
                end;
            }

            action("Show Allowances")
            {
                ApplicationArea = All;
                Caption = 'Allowances';
                Image = PaymentJournal;
                ToolTip = 'Show only allowance types.';

                trigger OnAction()
                begin
                    Rec.SetRange("Type Category", Rec."Type Category"::Allowance);
                    UpdateFieldVisibility();
                end;
            }

            action("Show Deductions")
            {
                ApplicationArea = All;
                Caption = 'Deductions';
                Image = ReceivablesPayables;
                ToolTip = 'Show only deduction types.';

                trigger OnAction()
                begin
                    Rec.SetRange("Type Category", Rec."Type Category"::Deduction);
                    UpdateFieldVisibility();
                end;
            }

            // action("Test Tax Calculation")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Test Tax Calculation';
            //     Image = Calculate;
            //     ToolTip = 'Test progressive tax calculation for Vietnam tax brackets.';

            //     trigger OnAction()
            //     var
            //         TestIncome: Decimal;
            //         CalculatedTax: Decimal;
            //     begin
            //         if Rec."Calculation Method" <> Rec."Calculation Method"::"Progressive Tax" then
            //             Error('This function is only available for Progressive Tax calculation method.');

            //         TestIncome := 50000000; // 50M VND test
            //         // CalculatedTax := Rec.CalculateProgressiveTax(TestIncome);
            //         Message('Test Income: %1\nCalculated Tax: %2', TestIncome, CalculatedTax);
            //     end;
            // }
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
        ShowAllowanceFields := (Rec."Type Category" = Rec."Type Category"::Allowance);
        ShowDeductionFields := (Rec."Type Category" = Rec."Type Category"::Deduction);
        ShowFixedAmount := (Rec."Calculation Method" = Rec."Calculation Method"::"Fixed Amount");
        ShowPercentage := (Rec."Calculation Method" in [Rec."Calculation Method"::"Percent of Salary", Rec."Calculation Method"::"Progressive Tax"]);
    end;

    local procedure UpdateStyleExpr()
    begin
        if Rec."Type Category" = Rec."Type Category"::Allowance then
            CategoryStyleExpr := 'Favorable'
        else
            CategoryStyleExpr := 'Unfavorable';
    end;

    var
        ShowAllowanceFields: Boolean;
        ShowDeductionFields: Boolean;
        ShowFixedAmount: Boolean;
        ShowPercentage: Boolean;
        CategoryStyleExpr: Text;
}
