#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532220 "Dividend Progression"
{
    LookupPageID = "Dividend Progression";

    fields
    {
        field(1;"Entry No.";Integer)
        {
        }
        field(2;"Account No";Code[20])
        {
            TableRelation = "Savings Accounts";
        }
        field(3;"Processing Date";Date)
        {
        }
        field(4;"Dividend Calc. Method";Option)
        {
            OptionCaption = ' ,Flat Rate,Prorated';
            OptionMembers = " ","Flat Rate",Prorated;
        }
        field(5;"Product Type";Code[10])
        {
        }
        field(6;"Product Name";Text[30])
        {
        }
        field(7;"Member No";Code[20])
        {
            TableRelation = Members;
        }
        field(8;"Qualifying Shares";Decimal)
        {
        }
        field(9;Shares;Decimal)
        {
        }
        field(10;"Gross Dividends";Decimal)
        {
        }
        field(11;"Witholding Tax";Decimal)
        {
        }
        field(12;"Net Dividends";Decimal)
        {
        }
        field(13;"Start Date";Date)
        {
        }
        field(14;"End Date";Date)
        {
        }
        field(15;"Payment Mode";Code[20])
        {
        }
        field(16;posted;Boolean)
        {
        }
        field(17;Blocked;Option)
        {
            OptionCaption = ' ,Credit,Debit,All';
            OptionMembers = " ",Credit,Debit,All;
        }
    }

    keys
    {
        key(Key1;"Account No","Product Type","Entry No.")
        {
            Clustered = true;
        }
        key(Key2;"Member No")
        {
        }
    }

    fieldgroups
    {
    }
}
