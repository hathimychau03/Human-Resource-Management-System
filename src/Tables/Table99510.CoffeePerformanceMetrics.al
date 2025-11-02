table 99510 "Coffee Performance Metrics"
{
    Caption = 'Coffee Performance Metrics';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }

        field(2; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(3; "Store Code"; Code[20])
        {
            Caption = 'Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(4; "Evaluation Period"; Date)
        {
            Caption = 'Evaluation Period';
            DataClassification = CustomerContent;
        }

        field(5; "Period Type"; Option)
        {
            Caption = 'Period Type';
            DataClassification = CustomerContent;
            OptionMembers = Daily,Weekly,Monthly,Quarterly,Yearly;
            OptionCaption = 'Daily,Weekly,Monthly,Quarterly,Yearly';
        }

        field(6; "Attendance Rate"; Decimal)
        {
            Caption = 'Attendance Rate (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(7; "Punctuality Rate"; Decimal)
        {
            Caption = 'Punctuality Rate (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(8; "Total Work Hours"; Decimal)
        {
            Caption = 'Total Work Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(9; "Overtime Hours"; Decimal)
        {
            Caption = 'Overtime Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(10; "Late Count"; Integer)
        {
            Caption = 'Late Count';
            DataClassification = CustomerContent;
        }

        field(11; "Absent Count"; Integer)
        {
            Caption = 'Absent Count';
            DataClassification = CustomerContent;
        }

        field(12; "Early Leave Count"; Integer)
        {
            Caption = 'Early Leave Count';
            DataClassification = CustomerContent;
        }

        field(13; "Sales Performance"; Decimal)
        {
            Caption = 'Sales Performance';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(14; "Customer Service Rating"; Decimal)
        {
            Caption = 'Customer Service Rating';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(15; "Productivity Score"; Decimal)
        {
            Caption = 'Productivity Score';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(16; "Quality Score"; Decimal)
        {
            Caption = 'Quality Score';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(17; "Teamwork Score"; Decimal)
        {
            Caption = 'Teamwork Score';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(18; "Initiative Score"; Decimal)
        {
            Caption = 'Initiative Score';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(19; "Overall Rating"; Decimal)
        {
            Caption = 'Overall Rating';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(20; "Performance Grade"; Option)
        {
            Caption = 'Performance Grade';
            DataClassification = CustomerContent;
            OptionMembers = Excellent,Good,Satisfactory,NeedsImprovement,Unsatisfactory;
            OptionCaption = 'Excellent,Good,Satisfactory,Needs Improvement,Unsatisfactory';
            Editable = false;
        }

        field(21; "Goals Achieved"; Integer)
        {
            Caption = 'Goals Achieved';
            DataClassification = CustomerContent;
        }

        field(22; "Total Goals"; Integer)
        {
            Caption = 'Total Goals';
            DataClassification = CustomerContent;
        }

        field(23; "Goal Achievement Rate"; Decimal)
        {
            Caption = 'Goal Achievement Rate (%)';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(24; "Training Hours"; Decimal)
        {
            Caption = 'Training Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(25; "Certifications Earned"; Integer)
        {
            Caption = 'Certifications Earned';
            DataClassification = CustomerContent;
        }

        field(26; "Customer Complaints"; Integer)
        {
            Caption = 'Customer Complaints';
            DataClassification = CustomerContent;
        }

        field(27; "Customer Compliments"; Integer)
        {
            Caption = 'Customer Compliments';
            DataClassification = CustomerContent;
        }

        field(28; "Revenue Generated"; Decimal)
        {
            Caption = 'Revenue Generated';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(29; "Cost per Hour"; Decimal)
        {
            Caption = 'Cost per Hour';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
        }

        field(30; "Efficiency Ratio"; Decimal)
        {
            Caption = 'Efficiency Ratio';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(31; "Improvement Areas"; Text[500])
        {
            Caption = 'Improvement Areas';
            DataClassification = CustomerContent;
        }

        field(32; "Strengths"; Text[500])
        {
            Caption = 'Strengths';
            DataClassification = CustomerContent;
        }

        field(33; "Manager Comments"; Text[500])
        {
            Caption = 'Manager Comments';
            DataClassification = CustomerContent;
        }

        field(34; "Employee Comments"; Text[500])
        {
            Caption = 'Employee Comments';
            DataClassification = CustomerContent;
        }

        field(35; "Action Plan"; Text[500])
        {
            Caption = 'Action Plan';
            DataClassification = CustomerContent;
        }

        field(36; "Next Review Date"; Date)
        {
            Caption = 'Next Review Date';
            DataClassification = CustomerContent;
        }

        field(37; "Reviewed By"; Code[50])
        {
            Caption = 'Reviewed By';
            DataClassification = CustomerContent;
        }

        field(38; "Review Date"; Date)
        {
            Caption = 'Review Date';
            DataClassification = CustomerContent;
        }

        field(39; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Draft,InReview,Completed,Approved;
            OptionCaption = 'Draft,In Review,Completed,Approved';
        }

        field(40; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(41; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }

        field(42; "Modified Date"; Date)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
        }

        field(43; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        key(Employee; "Employee Code", "Evaluation Period")
        {
        }

        key(Store; "Store Code", "Evaluation Period")
        {
        }

        key(Period; "Evaluation Period", "Period Type")
        {
        }

        key(Rating; "Overall Rating", "Performance Grade")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
        "Created By" := UserId;
        Status := Status::Draft;
    end;

    trigger OnModify()
    begin
        "Modified Date" := Today;
        "Modified By" := UserId;
        CalculateOverallRating();
        CalculateGoalAchievementRate();
        CalculateEfficiencyRatio();
        DeterminePerformanceGrade();
    end;

    local procedure CalculateOverallRating()
    var
        TotalScore: Decimal;
        ScoreCount: Integer;
    begin
        TotalScore := 0;
        ScoreCount := 0;

        if "Attendance Rate" > 0 then begin
            TotalScore += "Attendance Rate";
            ScoreCount += 1;
        end;

        if "Punctuality Rate" > 0 then begin
            TotalScore += "Punctuality Rate";
            ScoreCount += 1;
        end;

        if "Customer Service Rating" > 0 then begin
            TotalScore += "Customer Service Rating";
            ScoreCount += 1;
        end;

        if "Productivity Score" > 0 then begin
            TotalScore += "Productivity Score";
            ScoreCount += 1;
        end;

        if "Quality Score" > 0 then begin
            TotalScore += "Quality Score";
            ScoreCount += 1;
        end;

        if "Teamwork Score" > 0 then begin
            TotalScore += "Teamwork Score";
            ScoreCount += 1;
        end;

        if "Initiative Score" > 0 then begin
            TotalScore += "Initiative Score";
            ScoreCount += 1;
        end;

        if ScoreCount > 0 then
            "Overall Rating" := Round(TotalScore / ScoreCount, 0.01);
    end;

    local procedure CalculateGoalAchievementRate()
    begin
        if "Total Goals" > 0 then
            "Goal Achievement Rate" := Round(("Goals Achieved" / "Total Goals") * 100, 0.01);
    end;

    local procedure CalculateEfficiencyRatio()
    begin
        if ("Cost per Hour" > 0) and ("Revenue Generated" > 0) and ("Total Work Hours" > 0) then
            "Efficiency Ratio" := Round("Revenue Generated" / ("Cost per Hour" * "Total Work Hours"), 0.01);
    end;

    local procedure DeterminePerformanceGrade()
    begin
        case true of
            "Overall Rating" >= 90:
                "Performance Grade" := "Performance Grade"::Excellent;
            "Overall Rating" >= 80:
                "Performance Grade" := "Performance Grade"::Good;
            "Overall Rating" >= 70:
                "Performance Grade" := "Performance Grade"::Satisfactory;
            "Overall Rating" >= 60:
                "Performance Grade" := "Performance Grade"::NeedsImprovement;
            else
                "Performance Grade" := "Performance Grade"::Unsatisfactory;
        end;
    end;
}