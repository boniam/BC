#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532301 "Bankers Cheques Register"
{

    fields
    {
        field(1;"Cheque No.";Code[6])
        {
        }
        field(2;Status;Option)
        {
            OptionCaption = 'Pending,Approved,Cancelled,stopped,Dishonoured';
            OptionMembers = Pending,Approved,Cancelled,stopped,Dishonoured;
        }
        field(3;"Approval Date";Date)
        {
        }
        field(4;"Application No.";Code[10])
        {
        }
        field(5;"Cancelled/Stopped By";Code[50])
        {
        }
        field(6;"Bank Account";Code[20])
        {
            TableRelation = "Bank Account";
        }
        field(7;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(8;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
        field(9;"Leaf Limit Amount";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Cheque No.","Bank Account")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
