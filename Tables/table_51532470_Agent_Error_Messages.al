#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532470 "Agent Error Messages"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
            AutoIncrement = true;
            InitValue = 0;
        }
        field(2;"Agent Code";Code[20])
        {
        }
        field(3;"Document No";Code[20])
        {
        }
        field(4;"Transaction Description";Text[50])
        {
        }
        field(5;DateTime;DateTime)
        {
        }
        field(6;"Error Message";Text[250])
        {
        }
        field(7;Source;Option)
        {
            OptionCaption = 'API,Loan Appraisal';
            OptionMembers = API,"Loan Appraisal";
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
