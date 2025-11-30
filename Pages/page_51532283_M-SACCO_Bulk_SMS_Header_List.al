#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532283 "M-SACCO Bulk SMS Header List"
{
    ApplicationArea = All;
    CardPageID = "MSACCO Bulk SMS Header";
    Editable = false;
    PageType = List;
    SourceTable = "M-SACCO Bulk SMS Header";
    UsageCategory = Lists;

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
                field(Message_; Rec.Message_)
                {
                    ApplicationArea = All;
                }
                field("SMS Type"; Rec."SMS Type")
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
                field("SMS Status"; Rec."SMS Status")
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

