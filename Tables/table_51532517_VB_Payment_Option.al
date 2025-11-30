#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532517 "VB Payment Option"
{

    fields
    {
        field(1;"Repayment Code";Code[20])
        {
        }
        field(2;"Repayment Option";Option)
        {
            OptionCaption = 'Normal Monthly,Lump Sum,Full';
            OptionMembers = "Normal Monthly","Lump Sum",Full;
        }
        field(3;"Interest Computation";Option)
        {
            OptionCaption = 'Current,Scheduled';
            OptionMembers = Current,Scheduled;

            trigger OnValidate()
            begin
                if ("Interest Computation"="interest computation"::Scheduled) and ("Repayment Option"="repayment option"::"Normal Monthly") then
                Error('This Computation option cannot be selected for %1 Option',"repayment option"::"Normal Monthly");
            end;
        }
    }

    keys
    {
        key(Key1;"Repayment Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
