table 99532 "Coffee Employee Certificate"
{
    Caption = 'Coffee Employee Certificate';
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

        field(3; "Certificate Type"; Option)
        {
            Caption = 'Certificate Type';
            DataClassification = CustomerContent;
            OptionMembers = Education,Professional,Language,Skill,Training,Safety,Other;
            OptionCaption = 'Education,Professional,Language,Skill,Training,Safety,Other';
        }

        field(4; "Certificate Name"; Text[100])
        {
            Caption = 'Certificate Name';
            DataClassification = CustomerContent;
        }

        field(5; "Certificate Number"; Code[50])
        {
            Caption = 'Certificate Number';
            DataClassification = CustomerContent;
        }

        field(6; "Issuing Authority"; Text[100])
        {
            Caption = 'Issuing Authority';
            DataClassification = CustomerContent;
        }

        field(7; "Issue Date"; Date)
        {
            Caption = 'Issue Date';
            DataClassification = CustomerContent;
        }

        field(8; "Expiry Date"; Date)
        {
            Caption = 'Expiry Date';
            DataClassification = CustomerContent;
        }

        field(9; "Is Expired"; Boolean)
        {
            Caption = 'Is Expired';
            DataClassification = CustomerContent;
            Editable = false;
        }

        field(10; "Grade/Score"; Text[20])
        {
            Caption = 'Grade/Score';
            DataClassification = CustomerContent;
        }

        field(11; "Verification Status"; Option)
        {
            Caption = 'Verification Status';
            DataClassification = CustomerContent;
            OptionMembers = Pending,Verified,Rejected;
            OptionCaption = 'Pending,Verified,Rejected';
        }

        field(12; "Verified By"; Code[50])
        {
            Caption = 'Verified By';
            DataClassification = CustomerContent;
        }

        field(13; "Verified Date"; Date)
        {
            Caption = 'Verified Date';
            DataClassification = CustomerContent;
        }

        field(14; "Document Attachment"; Text[250])
        {
            Caption = 'Document Attachment Path';
            DataClassification = CustomerContent;
        }

        field(15; "Notes"; Text[500])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
        }

        field(16; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(17; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Employee; "Employee Code")
        {
        }
        key(Expiry; "Expiry Date", "Is Expired")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
        UpdateExpiredStatus();
    end;

    trigger OnModify()
    begin
        UpdateExpiredStatus();
    end;

    local procedure UpdateExpiredStatus()
    begin
        if "Expiry Date" <> 0D then
            "Is Expired" := "Expiry Date" < Today
        else
            "Is Expired" := false;
    end;
}
