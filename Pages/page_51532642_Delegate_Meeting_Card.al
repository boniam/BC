#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532642 "Delegate Meeting Card"
{
    PageType = Card;
    SourceTable = "Delegates Minutes Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field("Delegate Group"; Rec."Delegate Group")
                {
                    ApplicationArea = All;
                    Caption = 'Delegate Group';
                }
                field("Electoral Zone"; Rec."Electoral Zone")
                {
                    ApplicationArea = All;
                }
                field(Month; Rec.Month)
                {
                    ApplicationArea = All;
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                }
                field(Venue; Rec.Venue)
                {
                    ApplicationArea = All;
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
            }
            group(Control11)
            {
                part(Control12; "Delegate Meeting Attendees")
                {
                    SubPageLink = Code = field(Code),
                                  "Delegate Group" = field("Delegate Group");
                    SubPageView = where(Code = filter('CODE'));
                }
            }
        }
    }

    actions
    {
    }
}

