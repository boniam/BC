#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532108 "HR Committees"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "HR Committees";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Roles; Rec.Roles)
                {
                    ApplicationArea = All;
                }
                field("Monetary Benefit?"; Rec."Monetary Benefit?")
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
            group(Committee)
            {
                Caption = 'Committee';
                action(Members)
                {
                    ApplicationArea = All;
                    Caption = 'Members';
                    RunObject = Page "HR Commitee Members";
                    RunPageLink = Committee = field(Code);
                }
            }
        }
    }
}

