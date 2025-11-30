#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532201 "Segment/County/Dividend/Signat"
{
    LookupPageID = "Segment/County/Dividend/Signat";

    fields
    {
        field(1;Type;Option)
        {
            OptionCaption = ' ,Segment,County,Dividend Payment Type,Signatory Type,Sub-County,Province';
            OptionMembers = " ",Segment,County,"Dividend Payment Type","Signatory Type","Sub-County",Province;
        }
        field(2;"Code";Code[30])
        {
        }
        field(3;Description;Text[50])
        {
        }
        field(4;"Market Ninch Details";Text[80])
        {
        }
        field(5;County;Code[30])
        {
            TableRelation = "Segment/County/Dividend/Signat".Code where (Type=const(County));
        }
    }

    keys
    {
        key(Key1;Type,"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Code",Description)
        {
        }
    }
}
