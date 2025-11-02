table 99514 "Coffee Profile Change Request"
{
    Caption = 'Coffee Profile Change Request';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }

        field(2; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = CustomerContent;
            TableRelation = "Coffee User Account"."User ID";
        }

        field(3; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(4; "Change Type"; Option)
        {
            Caption = 'Change Type';
            DataClassification = CustomerContent;
            OptionMembers = "Personal Info","Contact Info","Bank Info","Emergency Contact","Profile Photo","Password","Email","Phone";
            OptionCaption = 'Personal Info,Contact Info,Bank Info,Emergency Contact,Profile Photo,Password,Email,Phone';
        }

        field(5; "Field Name"; Text[50])
        {
            Caption = 'Field Name';
            DataClassification = CustomerContent;
        }

        field(6; "Old Value"; Text[250])
        {
            Caption = 'Old Value';
            DataClassification = CustomerContent;
        }

        field(7; "New Value"; Text[250])
        {
            Caption = 'New Value';
            DataClassification = CustomerContent;
        }

        field(8; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Pending,Approved,Rejected,Cancelled;
            OptionCaption = 'Pending,Approved,Rejected,Cancelled';
            InitValue = Pending;
        }

        field(9; "Request Date"; DateTime)
        {
            Caption = 'Request Date';
            DataClassification = CustomerContent;
        }

        field(10; "Requested By"; Code[50])
        {
            Caption = 'Requested By';
            DataClassification = CustomerContent;
        }

        field(11; "Request Reason"; Text[500])
        {
            Caption = 'Request Reason';
            DataClassification = CustomerContent;
        }

        field(12; "Reviewed By"; Code[50])
        {
            Caption = 'Reviewed By';
            DataClassification = CustomerContent;
        }

        field(13; "Review Date"; DateTime)
        {
            Caption = 'Review Date';
            DataClassification = CustomerContent;
        }

        field(14; "Review Comments"; Text[500])
        {
            Caption = 'Review Comments';
            DataClassification = CustomerContent;
        }

        field(15; "Applied to Record"; Boolean)
        {
            Caption = 'Applied to Record';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        field(16; "Applied Date"; DateTime)
        {
            Caption = 'Applied Date';
            DataClassification = CustomerContent;
        }

        field(17; "Applied By"; Code[50])
        {
            Caption = 'Applied By';
            DataClassification = CustomerContent;
        }

        field(18; "Attachment Path"; Text[250])
        {
            Caption = 'Attachment Path';
            DataClassification = CustomerContent;
        }

        field(19; "Priority"; Option)
        {
            Caption = 'Priority';
            DataClassification = CustomerContent;
            OptionMembers = Low,Normal,High,Urgent;
            OptionCaption = 'Low,Normal,High,Urgent';
            InitValue = Normal;
        }

        field(20; "Store Code"; Code[20])
        {
            Caption = 'Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";
        }

        field(21; "Requires Manager Approval"; Boolean)
        {
            Caption = 'Requires Manager Approval';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(22; "Auto Apply After Approval"; Boolean)
        {
            Caption = 'Auto Apply After Approval';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        field(23; "Notification Sent"; Boolean)
        {
            Caption = 'Notification Sent';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        field(24; "Expiry Date"; Date)
        {
            Caption = 'Expiry Date';
            DataClassification = CustomerContent;
        }

        field(25; "Created Date"; DateTime)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(26; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }

        field(27; "Modified Date"; DateTime)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
        }

        field(28; "Modified By"; Code[50])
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

        key(UserStatus; "User ID", Status)
        {
        }

        key(EmployeeStatus; "Employee Code", Status)
        {
        }

        key(StoreStatus; "Store Code", Status)
        {
        }

        key(RequestDate; "Request Date")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
        "Created By" := UserId;
        "Request Date" := CurrentDateTime;
        "Requested By" := UserId;
        
        // Set expiry date to 30 days from now
        "Expiry Date" := CalcDate('<+30D>', Today);
    end;

    trigger OnModify()
    begin
        "Modified Date" := CurrentDateTime;
        "Modified By" := UserId;
    end;

    procedure Approve(ReviewerID: Code[50]; Comments: Text[500])
    var
        UserAccount: Record "Coffee User Account";
    begin
        TestField(Status, Status::Pending);
        
        Status := Status::Approved;
        "Reviewed By" := ReviewerID;
        "Review Date" := CurrentDateTime;
        "Review Comments" := Comments;
        
        // Check if reviewer has approval rights
        if UserAccount.Get(ReviewerID) then begin
            if not UserAccount."Can Approve Changes" then
                Error('User %1 does not have approval rights', ReviewerID);
        end else
            Error('Reviewer %1 not found', ReviewerID);
        
        Modify();
        
        // Auto apply if configured
        if "Auto Apply After Approval" then
            ApplyChange();
    end;

    procedure Reject(ReviewerID: Code[50]; Comments: Text[500])
    var
        UserAccount: Record "Coffee User Account";
    begin
        TestField(Status, Status::Pending);
        
        Status := Status::Rejected;
        "Reviewed By" := ReviewerID;
        "Review Date" := CurrentDateTime;
        "Review Comments" := Comments;
        
        // Check if reviewer has approval rights
        if UserAccount.Get(ReviewerID) then begin
            if not UserAccount."Can Approve Changes" then
                Error('User %1 does not have approval rights', ReviewerID);
        end else
            Error('Reviewer %1 not found', ReviewerID);
        
        Modify();
    end;

    procedure ApplyChange()
    var
        Employee: Record "Coffee Employee";
        UserAccount: Record "Coffee User Account";
    begin
        TestField(Status, Status::Approved);
        
        if "Applied to Record" then
            Error('Change has already been applied');
        
        // Apply change based on type
        case "Change Type" of
            "Change Type"::"Personal Info",
            "Change Type"::"Contact Info",
            "Change Type"::"Bank Info",
            "Change Type"::"Emergency Contact":
                begin
                    if Employee.Get("Employee Code") then begin
                        // Update employee record
                        // This would need specific field mapping logic
                        UpdateEmployeeField(Employee);
                        Employee.Modify();
                    end;
                end;
            "Change Type"::"Profile Photo",
            "Change Type"::Email,
            "Change Type"::Phone:
                begin
                    if UserAccount.Get("User ID") then begin
                        // Update user account
                        UpdateUserAccountField(UserAccount);
                        UserAccount.Modify();
                    end;
                end;
        end;
        
        "Applied to Record" := true;
        "Applied Date" := CurrentDateTime;
        "Applied By" := UserId;
        Modify();
    end;

    local procedure UpdateEmployeeField(var Employee: Record "Coffee Employee")
    begin
        // Map field name to actual field
        case "Field Name" of
            'Phone Number':
                Employee."Phone Number" := "New Value";
            'Email':
                Employee.Email := "New Value";
            'Address':
                Employee.Address := "New Value";
            'Emergency Contact':
                Employee."Emergency Contact" := "New Value";
            'Bank Account':
                Employee."Bank Account" := "New Value";
            'Bank Name':
                Employee."Bank Name" := "New Value";
            'Bank Account Holder':
                Employee."Bank Account Holder" := "New Value";
            // Add more field mappings as needed
        end;
    end;

    local procedure UpdateUserAccountField(var UserAccount: Record "Coffee User Account")
    begin
        // Map field name to actual field
        case "Field Name" of
            'Email':
                UserAccount.Email := "New Value";
            'Profile Photo Path':
                UserAccount."Profile Photo Path" := "New Value";
            // Add more field mappings as needed
        end;
    end;

    procedure Cancel()
    begin
        TestField(Status, Status::Pending);
        Status := Status::Cancelled;
        Modify();
    end;

    procedure IsExpired(): Boolean
    begin
        if "Expiry Date" <> 0D then
            exit(Today > "Expiry Date");
        exit(false);
    end;
}
