#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532133 "prMembership Groups"
{
    PageType = List;
    SourceTable = "prMembership Groups";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                field("Group No"; Rec."Group No")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Member Details")
            {
                Caption = 'Member Details';
                action("Institutional Listing")
                {
                    ApplicationArea = All;
                    Caption = 'Institutional Listing';
                    Image = IndustryGroups;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "prInstitutional Membership";
                    RunPageLink = "Group No" = field("Group No");
                }
            }
        }
    }
}

