#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532245 "Fixed Deposit Type"
{
    DeleteAllowed = false;
    SourceTable = "Fixed Deposit Type";

    layout
    {
        area(content)
        {
            field("Code"; Rec.Code)
            {
                ApplicationArea = All;
            }
            field(Description; Rec.Description)
            {
                ApplicationArea = All;
            }
            field(Duration; Rec.Duration)
            {
                ApplicationArea = All;
            }
            field("Call Deposit"; Rec."Call Deposit")
            {
                ApplicationArea = All;
            }
            field(Blocked; Rec.Blocked)
            {
                ApplicationArea = All;
            }
            part(Control1102755004; "FD Interest Calculation")
            {
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("User Notification")
            {
                ApplicationArea = All;
                Caption = 'User Notification';
                Image = UserSetup;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Member List";
                RunPageLink = "Search Name" = field(Code);
            }
        }
    }
}

