#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532530 "Online Loan Guarantors New"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Loan Application No";Integer)
        {
        }
        field(3;"Guarantor No.";Text[100])
        {
        }
        field(4;"Guarantor Names";Text[100])
        {
        }
        field(5;"Guarantor Email";Text[100])
        {
        }
        field(6;"Guarantor ID No";Text[100])
        {
        }
        field(7;"Guarantor Amount";Decimal)
        {
        }
        field(8;"Guarantor Phone";Text[50])
        {
        }
        field(9;Approved;Boolean)
        {
        }
        field(10;"Approval Status";Boolean)
        {
        }
        field(11;"Applicant No";Text[50])
        {
        }
        field(12;"Applicant Name";Text[150])
        {
        }
        field(13;"Applicant Mobile";Text[100])
        {
        }
        field(14;"Loan Type";Text[30])
        {
        }
        field(15;"Loan Description";Text[100])
        {
        }
    }

    keys
    {
        key(Key1;"Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
