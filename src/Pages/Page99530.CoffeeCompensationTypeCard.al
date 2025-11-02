page 99530 "Coffee Compensation Type Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Coffee Compensation Type";
    Caption = 'Compensation Type Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Type Category"; Rec."Type Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this is an Allowance or Deduction.';

                    trigger OnValidate()
                    begin
                        UpdateFieldVisibility();
                    end;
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

                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this compensation type.';
                    MultiLine = true;
                }

                field("Is Active"; Rec."Is Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this compensation type is active.';
                }
            }

            group("Calculation Settings")
            {
                Caption = 'Calculation Settings';

                field("Calculation Method"; Rec."Calculation Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how the amount is calculated.';

                    trigger OnValidate()
                    begin
                        UpdateFieldVisibility();
                    end;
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

                field("Min Amount"; Rec."Min Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum amount allowed.';
                }

                field("Max Amount"; Rec."Max Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum amount allowed.';
                }
            }

            group("Tax and Insurance")
            {
                Caption = 'Tax and Insurance';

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
            }

            group("Deduction Details")
            {
                Caption = 'Deduction Details';
                Visible = ShowDeductionFields;

                field("Deduction Sub-Type"; Rec."Deduction Sub-Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sub-type of deduction.';
                }

                field("Employer Rate"; Rec."Employer Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the employer contribution rate (for insurance).';
                }

                field("Employee Rate"; Rec."Employee Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the employee contribution rate (for insurance).';
                }
            }

            group("Allowance Details")
            {
                Caption = 'Allowance Details';
                Visible = ShowAllowanceFields;

                field("Allowance Sub-Type"; Rec."Allowance Sub-Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sub-type of allowance.';
                }

                field("Auto Apply to Payroll"; Rec."Auto Apply to Payroll")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this should be automatically applied to payroll.';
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
        area(Processing)
        {
            action("Test Calculation")
            {
                ApplicationArea = All;
                Caption = 'Test Calculation';
                Image = Calculate;
                ToolTip = 'Test the calculation with sample values.';

                trigger OnAction()
                var
                    BaseAmount: Decimal;
                    Quantity: Decimal;
                    CalculatedAmount: Decimal;
                begin
                    BaseAmount := 10000000; // 10M VND
                    Quantity := 1;

                    CalculatedAmount := Rec.CalculateAmount(BaseAmount, Quantity);
                    
                    Message('Base Amount: %1\nQuantity: %2\nCalculated Amount: %3\nMethod: %4',
                        BaseAmount, Quantity, CalculatedAmount, Rec."Calculation Method");
                end;
            }

            // action("Test Progressive Tax")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Test Progressive Tax';
            //     Image = Calculate;
            //     ToolTip = 'Test progressive tax calculation for Vietnam tax brackets.';
            //     Enabled = ShowProgressiveTax;

            //     trigger OnAction()
            //     var
            //         TaxableIncome: Decimal;
            //         CalculatedTax: Decimal;
            //     begin
            //         TaxableIncome := 50000000; // 50M VND
            //         // CalculatedTax := Rec.CalculateProgressiveTax(TaxableIncome);
            //         
            //         Message('Taxable Income: %1\nCalculated Tax: %2\n\nVietnam Tax Brackets:\n' +
            //             '0-5M: 5%%\n5-10M: 10%%\n10-18M: 15%%\n18-32M: 20%%\n32-52M: 25%%\n' +
            //             '52-80M: 30%%\n>80M: 35%%',
            //             TaxableIncome, CalculatedTax);
            //     end;
            // }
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
        ShowAllowanceFields := (Rec."Type Category" = Rec."Type Category"::Allowance);
        ShowDeductionFields := (Rec."Type Category" = Rec."Type Category"::Deduction);
        ShowFixedAmount := (Rec."Calculation Method" = Rec."Calculation Method"::"Fixed Amount");
        ShowPercentage := (Rec."Calculation Method" in [Rec."Calculation Method"::"Percent of Salary", Rec."Calculation Method"::"Progressive Tax"]);
        ShowProgressiveTax := (Rec."Calculation Method" = Rec."Calculation Method"::"Progressive Tax");
    end;

    var
        ShowAllowanceFields: Boolean;
        ShowDeductionFields: Boolean;
        ShowFixedAmount: Boolean;
        ShowPercentage: Boolean;
        ShowProgressiveTax: Boolean;
}
