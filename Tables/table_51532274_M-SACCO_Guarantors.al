#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532274 "M-SACCO Guarantors"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
        }
        field(2;"Msacco Loans Entry No";Code[50])
        {
        }
        field(3;"Guarontor Telephone No";Code[50])
        {
        }
        field(4;"Guarontor Account No";Code[50])
        {
        }
        field(5;"Guarontor Name";Text[100])
        {
        }
        field(6;"Applicant Telephone No";Code[50])
        {
        }
        field(7;Posted;Boolean)
        {
        }
        field(8;"Date Received";DateTime)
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
