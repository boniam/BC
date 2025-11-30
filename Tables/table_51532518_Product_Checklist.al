#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532518 "Product Checklist"
{

    fields
    {
        field(1;"Product Code";Code[20])
        {
        }
        field(2;"Mandatory Requirement";Option)
        {
            OptionCaption = ' ,Salary,Business Income,Member Deposits,Collateral or Guarantors';
            OptionMembers = " ",Salary,"Business Income","Member Deposits","Collateral or Guarantors";
        }
    }

    keys
    {
        key(Key1;"Product Code","Mandatory Requirement")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
