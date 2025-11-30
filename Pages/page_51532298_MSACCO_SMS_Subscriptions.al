#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532298 "MSACCO SMS Subscriptions"
{
    PageType = List;
    SourceTable = "Notification Subscription";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field(AccountNo; Rec.AccountNo)
                {
                    ApplicationArea = All;
                }
                field(Source; Rec.Source)
                {
                    ApplicationArea = All;
                }
                field("SMS Subscription"; Rec."SMS Subscription")
                {
                    ApplicationArea = All;
                }
                field("Email Subscription"; Rec."Email Subscription")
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

