#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532474 AdminDetails
{

    fields
    {
        field(1;"No.";Code[20])
        {
            Caption = 'No.';
        }
        field(2;Name;Text[50])
        {
            Caption = 'Name';

            trigger OnValidate()
            begin
                //Prevent Changing once entries exist
                //TestNoEntriesExist(FIELDCAPTION(Name));
            end;
        }
        field(3;"Search Name";Code[50])
        {
            Caption = 'Search Name';
        }
        field(4;"Name 2";Text[50])
        {
            Caption = 'Name 2';
        }
        field(5;"Phone No.";Text[30])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;

            trigger OnValidate()
            begin

                "Phone No." := DelChr("Phone No.",'=', 'abcdefghijklmnopqrstuvwxyz');
            end;
        }
        field(6;"Telex No.";Text[20])
        {
            Caption = 'Telex No.';
        }
        field(7;"Last Date Modified";Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
    }

    keys
    {
        key(Key1;"No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        "Phone No.": Code[10];
}
