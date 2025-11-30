#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532194 EDMS
{

    fields
    {
        field(1;"url path";Text[100])
        {
        }
        field(2;Description;Text[50])
        {
        }
        field(3;"Key";Option)
        {
            OptionMembers = " ","Member File",Invoice,"Delivery Note","Evaluation Report","Proc File","Employee File","Loan File","member App","Board Minutes","Interview Results","Award Letter",Contract,"Loan App","Online Loans";
        }
    }

    keys
    {
        key(Key1;"url path")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
