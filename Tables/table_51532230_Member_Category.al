#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532230 "Member Category"
{
    LookupPageID = "Member Category";

    fields
    {
        field(1;"No.";Code[10])
        {
        }
        field(5;"Registration Fee";Decimal)
        {
        }
        field(6;"Share Capital";Decimal)
        {
        }
        field(7;"Max. Installment";Integer)
        {
        }
        field(8;"Default Share Capital";Decimal)
        {
        }
        field(9;"Default Share Deposit";Decimal)
        {
        }
        field(10;Checkoff;Boolean)
        {
        }
        field(11;"Can Take Loan";Boolean)
        {
        }
        field(12;"Auto Generate Staff No";Boolean)
        {
        }
        field(13;Acronym;Code[10])
        {
        }
        field(14;Remarks;Text[100])
        {
        }
        field(15;"Premier Club Min.Deposits";Decimal)
        {
        }
        field(16;"Member No. Series";Code[20])
        {
        }
        field(17;"Member Nos.";Code[20])
        {
            TableRelation = "No. Series";
        }
    }

    keys
    {
        key(Key1;"No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
