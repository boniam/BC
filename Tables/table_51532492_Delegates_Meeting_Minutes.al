#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532492 "Delegates Meeting Minutes"
{

    fields
    {
        field(1;"Meeting No.";Code[10])
        {
        }
        field(2;Category;Text[30])
        {
        }
        field(3;Subject;Text[30])
        {
        }
        field(4;Details;Text[250])
        {
        }
        field(5;Feedback;Text[250])
        {
        }
        field(6;"Feedback By";Code[50])
        {
        }
        field(7;"Feedback Date";Date)
        {
        }
    }

    keys
    {
        key(Key1;"Meeting No.",Category,Subject)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
