#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532536 "Electrol Zones/Area Svr Center"
{
    Caption = 'Electrol Zones/Area Svr Center/Buying Centre';
    DrillDownPageID = "Buying Centres";
    LookupPageID = "Buying Centres";

    fields
    {
        field(1;Type;Option)
        {
            OptionCaption = ' ,Electral Zone,Area Service Centers,Buying Centre,Factory,Location,Sub-Location,Village';
            OptionMembers = " ","Electral Zone","Area Service Centers","Buying Centre",Factory,Location,"Sub-Location",Village;
        }
        field(2;"Code";Code[20])
        {
        }
        field(3;Description;Text[150])
        {
        }
        field(4;"Mileage (KMs)";Decimal)
        {
            Description = '//To gather for delegates transport allowance computations';
        }
    }

    keys
    {
        key(Key1;Type,"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
