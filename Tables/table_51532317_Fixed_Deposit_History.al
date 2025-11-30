#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532317 "Fixed Deposit History"
{

    fields
    {
        field(1;No;Integer)
        {
        }
        field(2;"Account No.";Code[20])
        {
            TableRelation = "Savings Accounts"."No." where ("Product Category"=const("Fixed Deposit"));
        }
        field(3;"Registration Date";Date)
        {
        }
        field(4;"Fixed Deposit Type";Code[20])
        {
            TableRelation = "Fixed Deposit Type";
        }
        field(5;"FD Maturity Date";Date)
        {
        }
        field(6;"Neg. Interest Rate";Decimal)
        {
        }
        field(7;"FD Duration";DateFormula)
        {
        }
        field(8;"FD Maturity Instructions";Option)
        {
            OptionCaption = ' ,Transfer all to Savings,Renew Principal,Renew Principal & Interest';
            OptionMembers = " ","Transfer all to Savings","Renew Principal","Renew Principal & Interest";
        }
        field(9;"Interest Earned";Decimal)
        {
            Editable = false;
        }
        field(10;"Fixed Amount";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;No,"Account No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
