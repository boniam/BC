#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532538 "Related Product Application"
{

    fields
    {
        field(1;"Product Code";Code[10])
        {
            TableRelation = "Product Factory"."Product ID";
        }
        field(2;"Related Product Code";Code[10])
        {
            TableRelation = "Product Factory"."Product ID";

            trigger OnValidate()
            begin
                if Product.Get("Related Product Code") then
                  "Related Product Desc":=Product."Product Description";
            end;
        }
        field(3;"Related Product Desc";Text[100])
        {
        }
        field(4;"Document No.";Code[20])
        {
        }
        field(5;"Entry No.";Integer)
        {
        }
    }

    keys
    {
        key(Key1;"Document No.","Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Product: Record "Product Factory";
}
