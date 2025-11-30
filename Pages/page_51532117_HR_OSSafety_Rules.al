#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532117 "HR OSSafety Rules"
{
    ApplicationArea = All;
    CardPageID = "HR OSSafety Rules Card";
    PageType = List;
    SourceTable = "HR OSSafety Rules";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Safety No"; Rec."Safety No")
                {
                    ApplicationArea = All;
                }
                field("Safety Rules"; Rec."Safety Rules")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

