#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532139 "prJournal Details"
{

    fields
    {
        field(1;"Journal Line";Code[10])
        {
        }
        field(2;"Account Code";Code[10])
        {
        }
        field(3;Narrative;Text[100])
        {
        }
        field(4;"Transaction Amount";Decimal)
        {
        }
        field(5;Analysis0;Text[50])
        {
        }
        field(6;Analysis1;Text[50])
        {
        }
        field(7;Analysis2;Text[50])
        {
        }
        field(8;Analysis3;Text[50])
        {
        }
        field(9;Analysis4;Text[50])
        {
        }
        field(10;Analysis5;Text[50])
        {
        }
        field(11;"Period Month";Integer)
        {
        }
        field(12;"Period Year";Integer)
        {
        }
    }

    keys
    {
        key(Key1;"Journal Line")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
