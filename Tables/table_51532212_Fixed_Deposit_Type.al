#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532212 "Fixed Deposit Type"
{
    LookupPageID = "Fixed Deposit Type";

    fields
    {
        field(1;"Code";Code[10])
        {
            NotBlank = true;
        }
        field(2;Duration;DateFormula)
        {
        }
        field(3;Description;Text[50])
        {
        }
        field(4;"No. of Months";Integer)
        {
        }
        field(5;"Interest Method";Option)
        {
            OptionCaption = ' ,Compound,Simple';
            OptionMembers = " ",Compound,Simple;
        }
        field(6;"Call Deposit";Boolean)
        {
        }
        field(7;Notification;Option)
        {
            Description = 'Blank,Email,Notification,SMS';
            OptionCaption = ' ,Email,Notification,SMS';
            OptionMembers = " ",Email,Notification,SMS;
        }
        field(8;"Notification Period";Integer)
        {
            Caption = 'Notification Period(Days)';
            Description = 'How many days before maturing';
        }
        field(9;Blocked;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
