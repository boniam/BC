#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532256 "Collateral Types Ratings"
{

    fields
    {
        field(1;"Collateral Type";Option)
        {
            OptionCaption = ' ,Land,Motor Vehicles,Buildings,Chattels,Bonds and Stocks,Insurance Policies,Lien';
            OptionMembers = " ",Land,"Motor Vehicles",Buildings,Chattels,"Bonds and Stocks","Insurance Policies",Lien;
        }
        field(2;"Collateral % Applicable";Decimal)
        {
            MaxValue = 100;
            MinValue = 1;
        }
    }

    keys
    {
        key(Key1;"Collateral Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
