#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532581 "Company Vehicles"
{
    DrillDownPageID = "Company Vehicles list";
    LookupPageID = "Company Vehicles list";

    fields
    {
        field(1;"Registration No.";Code[20])
        {
        }
        field(2;Description;Text[100])
        {
        }
        field(3;Capacity;Decimal)
        {
        }
        field(4;"Asset No.";Code[20])
        {
            TableRelation = "Fixed Asset"."No.";

            trigger OnValidate()
            begin
                FA.Reset;
                if FA.Get("Asset No.") then
                Description:=FA.Description;
            end;
        }
    }

    keys
    {
        key(Key1;"Registration No.","Asset No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Registration No.",Description)
        {
        }
    }

    var
        FA: Record "Fixed Asset";
}
