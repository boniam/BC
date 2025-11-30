#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532029 "HR Appraisal Period"
{
    DrillDownPageID = "HR Appraisal Period Setup";
    LookupPageID = "HR Appraisal Period Setup";

    fields
    {
        field(1;"Appraisal Period";Date)
        {
        }
        field(2;"Appraisal Period Description";Text[100])
        {
        }
        field(3;"Appraisal Type";Option)
        {
            OptionCaption = 'Appraisal Review,Target Setting,End Year Appraisal';
            OptionMembers = "Appraisal Review","Target Setting","End Year Appraisal";
        }
        field(4;Closed;Boolean)
        {
        }
        field(5;"Date opened";Date)
        {
        }
        field(6;"Date closed";Date)
        {
        }
        field(7;"Appraisal Month";Integer)
        {
        }
        field(8;"Appraisal Year";Text[30])
        {
        }
    }

    keys
    {
        key(Key1;"Appraisal Period")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
