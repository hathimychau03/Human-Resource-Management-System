table 99508 "Coffee User Account"
{
    Caption = 'Coffee User Account';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = CustomerContent;
        }

        field(2; "Employee Code"; Code[20])
        {
            Caption = 'Employee Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(3; "Username"; Text[50])
        {
            Caption = 'Username';
            DataClassification = CustomerContent;
        }

        field(4; "Email"; Text[100])
        {
            Caption = 'Email';
            DataClassification = CustomerContent;
        }

        field(5; "Password Hash"; Text[250])
        {
            Caption = 'Password Hash';
            DataClassification = CustomerContent;
        }

        field(6; "Salt"; Text[100])
        {
            Caption = 'Salt';
            DataClassification = CustomerContent;
        }

        field(7; "Role"; Option)
        {
            Caption = 'Role';
            DataClassification = CustomerContent;
            OptionMembers = STAFF,MANAGER,ADMIN;
            OptionCaption = 'Staff,Manager,Admin';
        }

        field(8; "Is Active"; Boolean)
        {
            Caption = 'Is Active';
            DataClassification = CustomerContent;
            InitValue = true;
        }

        field(9; "Last Login Date"; DateTime)
        {
            Caption = 'Last Login Date';
            DataClassification = CustomerContent;
        }

        field(10; "Last Login IP"; Text[50])
        {
            Caption = 'Last Login IP';
            DataClassification = CustomerContent;
        }

        field(11; "Failed Login Attempts"; Integer)
        {
            Caption = 'Failed Login Attempts';
            DataClassification = CustomerContent;
        }

        field(12; "Account Locked"; Boolean)
        {
            Caption = 'Account Locked';
            DataClassification = CustomerContent;
        }

        field(13; "Lock Date"; DateTime)
        {
            Caption = 'Lock Date';
            DataClassification = CustomerContent;
        }

        field(14; "Password Changed Date"; DateTime)
        {
            Caption = 'Password Changed Date';
            DataClassification = CustomerContent;
        }

        field(15; "Force Password Change"; Boolean)
        {
            Caption = 'Force Password Change';
            DataClassification = CustomerContent;
        }

        field(16; "Two Factor Enabled"; Boolean)
        {
            Caption = 'Two Factor Authentication Enabled';
            DataClassification = CustomerContent;
        }

        field(17; "Two Factor Secret"; Text[100])
        {
            Caption = 'Two Factor Secret';
            DataClassification = CustomerContent;
        }

        field(18; "Mobile Device Token"; Text[250])
        {
            Caption = 'Mobile Device Token';
            DataClassification = CustomerContent;
        }

        field(19; "Device ID"; Text[100])
        {
            Caption = 'Device ID';
            DataClassification = CustomerContent;
        }

        field(20; "App Version"; Text[20])
        {
            Caption = 'App Version';
            DataClassification = CustomerContent;
        }

        field(21; "Platform"; Option)
        {
            Caption = 'Platform';
            DataClassification = CustomerContent;
            OptionMembers = Web,iOS,Android,Windows;
            OptionCaption = 'Web,iOS,Android,Windows';
        }

        field(22; "Language Code"; Code[10])
        {
            Caption = 'Language Code';
            DataClassification = CustomerContent;
            InitValue = 'VI-VN';
        }

        field(23; "Time Zone"; Text[50])
        {
            Caption = 'Time Zone';
            DataClassification = CustomerContent;
            InitValue = 'SE Asia Standard Time';
        }

        field(24; "Notification Settings"; Text[500])
        {
            Caption = 'Notification Settings';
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

        // ===== PROFILE MANAGEMENT FIELDS =====
        field(29; "Profile Photo Path"; Text[250])
        {
            Caption = 'Profile Photo Path';
            DataClassification = CustomerContent;
        }

        field(30; "Can Manage Users"; Boolean)
        {
            Caption = 'Can Manage Users';
            DataClassification = CustomerContent;
            InitValue = false;

            trigger OnValidate()
            begin
                // Only ADMIN and MANAGER can manage users
                if "Can Manage Users" and not (Role in [Role::ADMIN, Role::MANAGER]) then
                    Error('Only Admin and Manager can manage users');
            end;
        }

        field(31; "Can Approve Changes"; Boolean)
        {
            Caption = 'Can Approve Profile Changes';
            DataClassification = CustomerContent;
            InitValue = false;

            trigger OnValidate()
            begin
                // Only ADMIN and MANAGER can approve changes
                if "Can Approve Changes" and not (Role in [Role::ADMIN, Role::MANAGER]) then
                    Error('Only Admin and Manager can approve changes');
            end;
        }

        field(32; "Managed Store Code"; Code[20])
        {
            Caption = 'Managed Store Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Store"."Store Code";

            trigger OnValidate()
            begin
                // Only MANAGER role should have a managed store
                if ("Managed Store Code" <> '') and (Role <> Role::MANAGER) then
                    Error('Only Manager role can be assigned to a store');
            end;
        }

        field(33; "Approval Required"; Boolean)
        {
            Caption = 'Changes Require Approval';
            DataClassification = CustomerContent;
            InitValue = true;

            trigger OnValidate()
            begin
                // STAFF always requires approval
                if (Role = Role::STAFF) and not "Approval Required" then
                    Error('Staff accounts always require approval for changes');
            end;
        }

        field(34; "Last Profile Update Date"; DateTime)
        {
            Caption = 'Last Profile Update Date';
            DataClassification = CustomerContent;
        }

        field(35; "Last Profile Updated By"; Code[50])
        {
            Caption = 'Last Profile Updated By';
            DataClassification = CustomerContent;
        }

        field(36; "Pending Changes Count"; Integer)
        {
            Caption = 'Pending Changes Count';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Coffee Profile Change Request" where("User ID" = field("User ID"), Status = const(Pending)));
        }

        field(37; "Account Status"; Option)
        {
            Caption = 'Account Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Inactive,Suspended,PendingApproval,Locked;
            OptionCaption = 'Active,Inactive,Suspended,Pending Approval,Locked';
            InitValue = Active;
        }

        field(38; "Account Created By Role"; Option)
        {
            Caption = 'Created By Role';
            DataClassification = CustomerContent;
            OptionMembers = STAFF,MANAGER,ADMIN;
            OptionCaption = 'Staff,Manager,Admin';
            Editable = false;
        }

        field(39; "Account Approved By"; Code[50])
        {
            Caption = 'Account Approved By';
            DataClassification = CustomerContent;
        }

        field(40; "Account Approval Date"; DateTime)
        {
            Caption = 'Account Approval Date';
            DataClassification = CustomerContent;
        }

        field(41; "Deletion Requested"; Boolean)
        {
            Caption = 'Deletion Requested';
            DataClassification = CustomerContent;
            InitValue = false;
        }

        field(42; "Deletion Requested By"; Code[50])
        {
            Caption = 'Deletion Requested By';
            DataClassification = CustomerContent;
        }

        field(43; "Deletion Request Date"; DateTime)
        {
            Caption = 'Deletion Request Date';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "User ID")
        {
            Clustered = true;
        }

        key(Username; Username)
        {
            Unique = true;
        }

        key(Email; Email)
        {
            Unique = true;
        }

        key(Employee; "Employee Code")
        {
        }

        key(Role; Role, "Is Active")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := CurrentDateTime;
        "Created By" := UserId;
        "Password Changed Date" := CurrentDateTime;
        ValidateUserData();
    end;

    trigger OnModify()
    begin
        "Modified Date" := CurrentDateTime;
        "Modified By" := UserId;
        ValidateUserData();
    end;

    local procedure ValidateUserData()
    begin
        if Username = '' then
            Error('Username cannot be empty');

        if Email = '' then
            Error('Email cannot be empty');

        if not IsValidEmail(Email) then
            Error('Invalid email format');

        if "Password Hash" = '' then
            Error('Password cannot be empty');
    end;

    local procedure IsValidEmail(EmailText: Text): Boolean
    begin
        exit((StrPos(EmailText, '@') > 0) and (StrPos(EmailText, '.') > 0));
    end;

    procedure LockAccount()
    begin
        "Account Locked" := true;
        "Lock Date" := CurrentDateTime;
        Modify();
    end;

    procedure UnlockAccount()
    begin
        "Account Locked" := false;
        "Failed Login Attempts" := 0;
        Clear("Lock Date");
        Modify();
    end;

    procedure RecordFailedLogin()
    begin
        "Failed Login Attempts" += 1;
        if "Failed Login Attempts" >= 5 then
            LockAccount();
        Modify();
    end;

    procedure RecordSuccessfulLogin(IPAddress: Text[50])
    begin
        "Last Login Date" := CurrentDateTime;
        "Last Login IP" := IPAddress;
        "Failed Login Attempts" := 0;
        Modify();
    end;
}