table 99501 "Coffee Store"
{
    Caption = 'Coffee Store';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Store Code"; Code[20])
        {
            Caption = 'Store Code';
            DataClassification = CustomerContent;
        }

        field(2; "Store Name"; Text[100])
        {
            Caption = 'Store Name';
            DataClassification = CustomerContent;
        }

        field(3; "Address"; Text[250])
        {
            Caption = 'Address';
            DataClassification = CustomerContent;
        }

        field(4; "Ward"; Text[50])
        {
            Caption = 'Ward';
            DataClassification = CustomerContent;
        }

        field(5; "City"; Text[50])
        {
            Caption = 'City';
            DataClassification = CustomerContent;
        }

        field(6; "Phone Number"; Text[30])
        {
            Caption = 'Phone Number';
            DataClassification = CustomerContent;
        }

        field(7; "Email"; Text[80])
        {
            Caption = 'Email';
            DataClassification = CustomerContent;
        }

        field(8; "Manager Code"; Code[20])
        {
            Caption = 'Manager Code';
            DataClassification = CustomerContent;
            TableRelation = "Coffee Employee"."Employee Code";
        }

        field(9; "Opening Time"; Time)
        {
            Caption = 'Opening Time';
            DataClassification = CustomerContent;
        }

        field(10; "Closing Time"; Time)
        {
            Caption = 'Closing Time';
            DataClassification = CustomerContent;
        }

        field(11; "GPS Latitude"; Decimal)
        {
            Caption = 'GPS Latitude';
            DataClassification = CustomerContent;
            DecimalPlaces = 6 : 6;
        }

        field(12; "GPS Longitude"; Decimal)
        {
            Caption = 'GPS Longitude';
            DataClassification = CustomerContent;
            DecimalPlaces = 6 : 6;
        }

        field(13; "Check-in Radius (m)"; Integer)
        {
            Caption = 'Check-in Radius (meters)';
            DataClassification = CustomerContent;
            InitValue = 50;
        }

        field(14; "Status"; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionMembers = Active,Inactive,Maintenance;
            OptionCaption = 'Active,Inactive,Maintenance';
        }

        field(15; "Created Date"; Date)
        {
            Caption = 'Created Date';
            DataClassification = CustomerContent;
        }

        field(16; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = CustomerContent;
        }

        field(17; "Modified Date"; Date)
        {
            Caption = 'Modified Date';
            DataClassification = CustomerContent;
        }

        field(18; "Modified By"; Code[50])
        {
            Caption = 'Modified By';
            DataClassification = CustomerContent;
        }

        field(19; "Employee Code Prefix"; Code[10])
        {
            Caption = 'Employee Code Prefix';
            DataClassification = CustomerContent;
        }

        field(20; "Last Employee Sequence"; Integer)
        {
            Caption = 'Last Employee Sequence Number';
            DataClassification = CustomerContent;
        }

        field(21; "Is Headquarters"; Boolean)
        {
            Caption = 'Is Headquarters';
            DataClassification = CustomerContent;
        }

        field(22; "Region"; Text[50])
        {
            Caption = 'Region';
            DataClassification = CustomerContent;
        }

        field(23; "Area Code"; Code[10])
        {
            Caption = 'Area Code';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Store Code")
        {
            Clustered = true;
        }

        key(Name; "Store Name")
        {
        }

        key(Ward; Ward, City)
        {
        }
    }

    trigger OnInsert()
    begin
        "Created Date" := Today;
        "Created By" := UserId;
    end;

    trigger OnModify()
    begin
        "Modified Date" := Today;
        "Modified By" := UserId;
    end;
}