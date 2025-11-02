table 99506 "Coffee Leave Request"
{
    Caption = 'Coffee Leave Request';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Request No."; Code[20])
        {
            Caption = 'Request No.';
            DataClassification = CustomerContent;
        }

        field(2; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(3; "Leave Type"; Option)
        {
            Caption = 'Leave Type';
            DataClassification = CustomerContent;
            OptionMembers = AnnualLeave,SickLeave,PersonalLeave,MaternityLeave,PaternityLeave,EmergencyLeave,UnpaidLeave;
            OptionCaption = 'Annual Leave,Sick Leave,Personal Leave,Maternity Leave,Paternity Leave,Emergency Leave,Unpaid Leave';
        }

        field(301; "Leave Type Code"; Code[20])
        {
            Caption = 'Leave Type Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Leave Type".Code;
        }

        field(4; "Start Date"; Date)
        {
            Caption = 'Start Date';
            DataClassification = CustomerContent;
        }

        field(5; "End Date"; Date)
        {
            Caption = 'End Date';
            DataClassification = CustomerContent;
        }

        field(6; "Start Time"; Time)
        {
            Caption = 'Start Time';
            DataClassification = CustomerContent;
        }

        field(7; "End Time"; Time)
        {
            Caption = 'End Time';
            DataClassification = CustomerContent;
        }

        field(8; "Total Days"; Decimal)
        {
            Caption = 'Total Days';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(9; "Total Hours"; Decimal)
        {
            Caption = 'Total Hours';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(10; "Is Half Day"; Boolean)
        {
            Caption = 'Is Half Day';
            DataClassification = CustomerContent;
        }

        field(11; "Half Day Period"; Option)
        {
            Caption = 'Half Day Period';
            DataClassification = CustomerContent;
            OptionMembers = Morning,Afternoon;
            OptionCaption = 'Morning,Afternoon';
        }

        field(12; "Reason"; Text[250])
        {
            Caption = 'Reason';
            DataClassification = CustomerContent;
        }

        field(13; "Comments"; Text[500])
        {
            Caption = 'Comments';
            DataClassification = CustomerContent;
        }

        field(14; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Draft,Submitted,Approved,Rejected,Cancelled;
            OptionCaption = 'Draft,Submitted,Approved,Rejected,Cancelled';
        }

        field(15; "Submitted Date"; Date)
        {
            Caption = 'Submitted Date';
            DataClassification = CustomerContent;
        }

        field(16; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = CustomerContent;
        }

        field(17; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            DataClassification = CustomerContent;
        }

        field(18; "Rejection Reason"; Text[250])
        {
            Caption = 'Rejection Reason';
            DataClassification = CustomerContent;
        }

        field(19; "Substitute Employee"; Code[20])
        {
            Caption = 'Substitute Employee';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(20; "Substitute Confirmed"; Boolean)
        {
            Caption = 'Substitute Confirmed';
            DataClassification = CustomerContent;
        }

        field(21; "Medical Certificate"; Boolean)
        {
            Caption = 'Medical Certificate Required';
            DataClassification = CustomerContent;
        }

        field(22; "Certificate Provided"; Boolean)
        {
            Caption = 'Certificate Provided';
            DataClassification = CustomerContent;
        }

        field(23; "Emergency Contact"; Text[100])
        {
            Caption = 'Emergency Contact';
            DataClassification = CustomerContent;
        }

        field(24; "Emergency Phone"; Text[30])
        {
            Caption = 'Emergency Phone';
            DataClassification = CustomerContent;
        }

        field(25; "Return Date"; Date)
        {
            Caption = 'Expected Return Date';
            DataClassification = CustomerContent;
        }

        field(26; "Actual Return Date"; Date)
        {
            Caption = 'Actual Return Date';
            DataClassification = CustomerContent;
        }

        field(27; "Is Paid Leave"; Boolean)
        {
            Caption = 'Is Paid Leave';
            DataClassification = CustomerContent;
        }

        field(28; "Deduct from Salary"; Boolean)
        {
            Caption = 'Deduct from Salary';
            DataClassification = CustomerContent;
        }

        field(29; "Annual Leave Balance"; Decimal)
        {
            Caption = 'Annual Leave Balance';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            Editable = false;
        }

        field(30; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(31; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }

        field(32; "Modified Date"; Date)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
        }

        field(33; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Request No.")
        {
            Clustered = true;
        }

        key(Employee; "Employee Code", "Start Date")
        {
        }

        key(Status; Status, "Submitted Date")
        {
        }

        key(Date; "Start Date", "End Date")
        {
        }

        key(Type; "Leave Type", Status)
        {
        }
    }

    trigger OnInsert()
    begin
        if "Request No." = '' then
            "Request No." := GetNextRequestNo();

        "Created Date" := Today;
        "Created By" := UserId;
        Status := Status::Draft;
        CalculateLeaveDays();
    end;

    trigger OnModify()
    begin
        "Modified Date" := Today;
        "Modified By" := UserId;
        CalculateLeaveDays();
    end;

    local procedure GetNextRequestNo(): Code[20]
    var
        LeaveRequest: Record "Coffee Leave Request";
        NextNo: Integer;
    begin
        LeaveRequest.SetCurrentKey("Request No.");
        if LeaveRequest.FindLast() then begin
            NextNo := 1;
            if Evaluate(NextNo, CopyStr(LeaveRequest."Request No.", 3)) then
                NextNo += 1;
        end else
            NextNo := 1;

        exit('LR' + Format(NextNo, 6, '<Integer,6><Filler Character,0>'));
    end;

    local procedure CalculateLeaveDays()
    var
        StartDateTime: DateTime;
        EndDateTime: DateTime;
        TotalTime: Duration;
    begin
        if ("Start Date" <> 0D) and ("End Date" <> 0D) then begin
            if "Is Half Day" then begin
                "Total Days" := 0.5;
                "Total Hours" := 4;
            end else begin
                "Total Days" := "End Date" - "Start Date" + 1;

                if ("Start Time" <> 0T) and ("End Time" <> 0T) then begin
                    StartDateTime := CreateDateTime("Start Date", "Start Time");
                    EndDateTime := CreateDateTime("End Date", "End Time");
                    TotalTime := EndDateTime - StartDateTime;
                    "Total Hours" := Round(TotalTime / 3600000, 0.01);
                end else begin
                    "Total Hours" := "Total Days" * 8; // Assume 8 hours per day
                end;
            end;
        end;

        SetReturnDate();
    end;

    local procedure SetReturnDate()
    begin
        if "End Date" <> 0D then
            "Return Date" := CalcDate('+1D', "End Date");
    end;
}