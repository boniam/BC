#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532756 "VB Payment Option List"
{
    PageType = List;
    SourceTable = "VB Payment Option";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Repayment Code"; Rec."Repayment Code")
                {
                    ApplicationArea = All;
                }
                field("Repayment Option"; Rec."Repayment Option")
                {
                    ApplicationArea = All;
                }
                field("Interest Computation"; Rec."Interest Computation")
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

