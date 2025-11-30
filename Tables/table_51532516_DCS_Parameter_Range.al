#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532516 "DCS Parameter Range"
{

    fields
    {
        field(1;RangeID;Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Parameter Code";Code[20])
        {
            TableRelation = "DCS Parameter".Code;
        }
        field(3;"Range MIN";Decimal)
        {
        }
        field(4;"Range MAX";Decimal)
        {
        }
        field(5;"Evaluation Method";Option)
        {
            OptionCaption = 'Flat Rate,Percentage,Perc. Inc.,Perc. Decs.,Average,Summation,Multiplication,Division,Subtraction,Range,Graduated Range,Exponential';
            OptionMembers = "Flat Rate",Percentage,"Perc. Inc.","Perc. Decs.","Average",Summation,Multiplication,Division,Subtraction,Range,"Graduated Range",Exponential;
        }
        field(6;"Evaluation Factor";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;RangeID)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
