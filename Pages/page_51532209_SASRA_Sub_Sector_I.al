#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532209 "SASRA Sub Sector I"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "SASRA Sub Sector I";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Sub Code"; Rec."Sub Code")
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
            action("Sub Sector Level II")
            {
                ApplicationArea = All;
                Image = SuggestField;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "SASRA Sub Sector II";
                RunPageLink = "Main Code" = field("Main Code"),
                              "Sub Code" = field("Sub Code");
            }
        }
    }
}

