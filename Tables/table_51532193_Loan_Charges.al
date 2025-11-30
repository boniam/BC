#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532193 "Loan Charges"
{
    DrillDownPageID = "Loan Charges";
    LookupPageID = "Loan Charges";

    fields
    {
        field(1;"Charge Code";Code[20])
        {
        }
        field(2;"Charge Description";Text[70])
        {
        }
        field(3;"Charge Amount";Decimal)
        {
        }
        field(4;"Use Percentage";Boolean)
        {
        }
        field(5;Percentage;Decimal)
        {
        }
        field(6;"Charge Type";Option)
        {
            OptionCaption = 'General,Top up,External Loan,Boosting';
            OptionMembers = General,"Top up","External Loan",Boosting;
        }
        field(7;"Charging Option";Option)
        {
            OptionMembers = ,"On Approved Amount","On Net Amount";
        }
        field(8;"Effect Excise Duty";Option)
        {
            OptionCaption = 'No,Yes';
            OptionMembers = No,Yes;
        }
        field(9;"Charge Method";Option)
        {
            OptionCaption = 'Flat Amount,% of Amount,Staggered';
            OptionMembers = "Flat Amount","% of Amount",Staggered;
        }
        field(10;"Staggered Charge Code";Code[20])
        {
            TableRelation = "Tiered Charges Header";
        }
        field(11;"Charges Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
    }

    keys
    {
        key(Key1;"Charge Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
