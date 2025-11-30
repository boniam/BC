#pragma warning disable AA0001, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51533000 "HR Applicant Hobbies"
{

    fields
    {
        field(3; "Job Application No"; Code[20])
        {
            TableRelation = "HR Job Applications"."Job Application No.";
        }
        field(4; Hobby; Text[200])
        {
        }
    }

    keys
    {
        key(Key5; "Job Application No", Hobby)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
