#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532118 "HR Perspectives Setup"
{

    fields
    {
        field(1;"Perspective No";Integer)
        {
            AutoIncrement = true;
            MaxValue = 4;
        }
        field(2;Description;Text[250])
        {
        }
        field(3;"Perspective type";Option)
        {
            OptionCaption = ' ,Internal Service Delivery,Financial Stewardship,Training and Development,Customer Sales';
            OptionMembers = " ","Internal Service Delivery","Financial Stewardship","Training and Development","Customer Sales";
        }
        field(4;myCount;Integer)
        {
            CalcFormula = count("HR Perspectives Setup");
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"Perspective type","Perspective No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
         CalcFields(myCount);
         if myCount >=4 then Error('You can only have 4 perspectives');
    end;
}
