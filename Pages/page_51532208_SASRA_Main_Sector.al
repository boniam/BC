#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532208 "SASRA Main Sector"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "SASRA Main Sector";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Main Code"; Rec."Main Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Sub Sector Level I")
            {
                ApplicationArea = All;
                Image = SuggestGrid;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "SASRA Sub Sector I";
                RunPageLink = "Main Code" = field("Main Code");
            }
        }
    }
}

