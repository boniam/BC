#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532053 "HR Leave Family Groups"
{
// TODO: Replace or verify missing page reference → DrillDownPageID = UnknownPage39005661;
// TODO: Replace or verify missing page reference → LookupPageID = UnknownPage39005661;

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(2;Description;Text[100])
        {
        }
        field(3;Remarks;Text[200])
        {
        }
        field(4;"Max Employees On Leave";Integer)
        {
            Description = 'Maximum nmber of employees allowed to be on leave at once';
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
