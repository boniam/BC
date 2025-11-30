#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532521 "Loan Products to Bridge"
{

    fields
    {
        field(1;"Product Code";Code[20])
        {
        }
        field(2;"Product To Bridge";Code[20])
        {
            TableRelation = "Product Factory"."Product ID" where ("Product Class Type"=const(Loan));

            trigger OnValidate()
            begin
                if ProdFac.Get("Product To Bridge") then
                  "Product Name":=ProdFac."Product Description";
            end;
        }
        field(3;"Product Name";Text[100])
        {
        }
    }

    keys
    {
        key(Key1;"Product Code","Product To Bridge")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        ProdFac: Record "Product Factory";
}
