#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532247 Collateral
{

    fields
    {
        field(1;"No.";Code[20])
        {
        }
        field(2;"Member No";Code[20])
        {
        }
        field(3;"Member Name";Text[70])
        {
        }
        field(4;"Date Collateralised";Date)
        {
        }
        field(5;"Collateral Value";Decimal)
        {
        }
        field(6;"Collateral Type";Option)
        {
            OptionCaption = ' ,Land,Motor Vehicles,Buildings,Chattels,Bonds and Stocks,Insurance Policies,Lien';
            OptionMembers = " ",Land,"Motor Vehicles",Buildings,Chattels,"Bonds and Stocks","Insurance Policies",Lien;
        }
        field(7;"Registration/Certificate No.";Code[20])
        {
        }
        field(8;"Internal Account(Lien)";Code[20])
        {
            TableRelation = "Savings Accounts"."No." where ("No."=field("No."));
        }
        field(9;Serial;Integer)
        {
        }
    }

    keys
    {
        key(Key1;"Member No",Serial)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
