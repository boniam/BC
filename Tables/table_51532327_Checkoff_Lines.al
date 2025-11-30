#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532327 "Checkoff Lines"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
        }
        field(2;"Checkoff Header";Code[20])
        {
        }
        field(3;"Member No.";Code[20])
        {
        }
        field(4;"Account No.";Code[20])
        {
        }
        field(5;"Payroll No.";Code[20])
        {
        }
        field(6;Amount;Decimal)
        {
        }
        field(7;"Loan No.";Code[20])
        {
        }
        field(8;Multiple;Boolean)
        {
        }
        field(9;"Credit Account";Boolean)
        {
        }
        field(10;Name;Text[50])
        {
        }
        field(11;"Savings Account";Boolean)
        {
        }
        field(12;"ID Number";Code[11])
        {
        }
        field(13;Posted;Boolean)
        {
        }
        field(14;Type;Option)
        {
            OptionCaption = ' ,sInterest,sLoan,sShare,wCont';
            OptionMembers = " ",sInterest,sLoan,sShare,wCont;
        }
    }

    keys
    {
        key(Key1;"Entry No","Checkoff Header")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
