#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532509 "STO Recovery Modes"
{
    DrillDownPageID = "Credit Product Categories";
    LookupPageID = "Credit Product Categories";

    fields
    {
        field(1;"Code";Code[10])
        {
            TableRelation = "Credit Product Categories".Code;

            trigger OnValidate()
            begin
                CreditProductCategories.Get(Code);
                Description:=CreditProductCategories.Description;
            end;
        }
        field(2;Description;Text[100])
        {
        }
        field(5;"STO No.";Code[10])
        {
            TableRelation = "Standing Order Header"."No.";
        }
    }

    keys
    {
        key(Key1;"Code","STO No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        CreditProductCategories: Record "Credit Product Categories";
}
