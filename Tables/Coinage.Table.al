#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532286 Coinage
{
    DrillDownPageID = Coinage;
    LookupPageID = Coinage;

    fields
    {
        field(1;No;Code[20])
        {
            TableRelation = "Treasury Cashier Transactions".No;
        }
        field(2;"Code";Code[20])
        {
            NotBlank = true;
            TableRelation = Denominations;
        }
        field(3;Description;Text[50])
        {
        }
        field(4;Type;Option)
        {
            OptionMembers = Note,Coin;
        }
        field(5;Value;Decimal)
        {
        }
        field(6;Quantity;Integer)
        {

            trigger OnValidate()
            begin

                if Quantity <> 0 then
                 "Total Amount":=Quantity*Value
                else
                 "Total Amount":=0;
            end;
        }
        field(7;"Total Amount";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;No,"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
