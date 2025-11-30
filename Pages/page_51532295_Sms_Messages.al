#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532295 "Sms Messages"
{
    ApplicationArea = All;
    Editable = false;
    PageType = List;
    SourceTable = "M-SACCO SMS Messages";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Source; Rec.Source)
                {
                    ApplicationArea = All;
                }
                field("Telephone No"; Rec."Telephone No")
                {
                    ApplicationArea = All;
                }
                field("Date Entered"; Rec."Date Entered")
                {
                    ApplicationArea = All;
                }
                field("Time Entered"; Rec."Time Entered")
                {
                    ApplicationArea = All;
                }
                field("Entered By"; Rec."Entered By")
                {
                    ApplicationArea = All;
                }
                field("SMS Message"; Rec."SMS Message")
                {
                    ApplicationArea = All;
                }
                field("Sent To Server"; Rec."Sent To Server")
                {
                    ApplicationArea = All;
                }
                field("Date Sent to Server"; Rec."Date Sent to Server")
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                }
                field("Document No"; Rec."Document No")
                {
                    ApplicationArea = All;
                }
                field("System Created Entry"; Rec."System Created Entry")
                {
                    ApplicationArea = All;
                }
                field("Bulk SMS Balance"; Rec."Bulk SMS Balance")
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

