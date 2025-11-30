#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532358 "BBF Entitlement"
{

    fields
    {
        field(1;"Code";Code[10])
        {
        }
        field(2;Description;Text[30])
        {
            Editable = false;
        }
        field(3;Amount;Decimal)
        {
        }
        field(4;"Max No.";Integer)
        {
        }
        field(5;Minor;Boolean)
        {
        }
        field(6;Self;Boolean)
        {
        }
        field(7;Entitlement;Text[80])
        {
            TableRelation = "Relationship Types";

            trigger OnValidate()
            begin
                if Relations.Get(Entitlement) then
                  Description:=Relations.Description;
            end;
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

    var
        Relations: Record "Relationship Types";
}
