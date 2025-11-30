#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532686 "E-Mail Notification"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "E-Mail Notification";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field("Path To Save Report"; Rec."Path To Save Report")
                {
                    ApplicationArea = All;
                }
                field("Sender Name"; Rec."Sender Name")
                {
                    ApplicationArea = All;
                }
                field("Sender E-Mail"; Rec."Sender E-Mail")
                {
                    ApplicationArea = All;
                }
                field("Send To CC"; Rec."Send To CC")
                {
                    ApplicationArea = All;
                }
                field("Send To BCC"; Rec."Send To BCC")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control10; Notes)
            {
            }
            systempart(Control11; MyNotes)
            {
            }
            systempart(Control12; Links)
            {
            }
        }
    }

    actions
    {
    }
}

