#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532121 "PR Bank Branches"
{
    DrillDownPageID = "PR Bank Branches";
    LookupPageID = "PR Bank Branches";

    fields
    {
        field(1;"Branch Code";Code[10])
        {
        }
        field(2;"Branch Name";Text[250])
        {
        }
        field(3;"Bank Code";Code[10])
        {
            TableRelation = "PR Bank Accounts"."Bank Code";
        }
        field(4;"Bank Name";Text[250])
        {
            CalcFormula = lookup("PR Bank Accounts"."Bank Name" where ("Bank Code"=field("Bank Code")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"Branch Code","Bank Code")
        {
            Clustered = true;
        }
        key(Key2;"Branch Name")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Branch Code","Branch Name")
        {
        }
    }
}
