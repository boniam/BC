#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532036 "HR Jobs Training Needs SF"
{
    PageType = ListPart;
    SourceTable = "HR Job Training Needs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("CODE"; Rec.CODE)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                //TODO field("Training Group"; Rec."Training Group")
                // {
                //     ApplicationArea = All;
                // }
                // field("No of Participants"; Rec."No of Participants")
                // {
                //     ApplicationArea = All;
                // }
            }
        }
    }

    actions
    {
    }
}

