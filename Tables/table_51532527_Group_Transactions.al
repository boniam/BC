#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532527 "Group Transactions"
{
    DrillDownPageID = "Banking User Setup";
    LookupPageID = "HR General Manager Role Centre";

    fields
    {
        field(1;"Transactions number";Code[30])
        {
        }
        field(2;"Loan Type";Code[60])
        {
        }
        field(3;"Loan Number";Code[50])
        {
            Editable = false;
            TableRelation = Loans;
        }
        field(4;"Interest Amount";Decimal)
        {
        }
        field(5;Principal;Decimal)
        {
        }
        field(6;"Penalty Amount";Decimal)
        {
        }
        field(7;"Member Number";Code[60])
        {
        }
    }

    keys
    {
        key(Key1;"Transactions number","Loan Number")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
