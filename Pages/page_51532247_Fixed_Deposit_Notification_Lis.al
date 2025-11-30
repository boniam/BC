#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532247 "Fixed Deposit Notification Lis"
{
    PageType = List;
    SourceTable = "Fixed Deposit Notification Lis";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("User Type"; Rec."User Type")
                {
                    ApplicationArea = All;
                }
                field("User Id"; Rec."User Id")
                {
                    ApplicationArea = All;
                }
                field("Fixed Deposit Type"; Rec."Fixed Deposit Type")
                {
                    ApplicationArea = All;
                }
                field("Notification Type"; Rec."Notification Type")
                {
                    ApplicationArea = All;
                }
                field("Notification Period"; Rec."Notification Period")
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

