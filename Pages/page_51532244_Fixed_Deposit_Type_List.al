#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532244 "Fixed Deposit Type List"
{
    ApplicationArea = All;
    CardPageID = "Fixed Deposit Type";
    DeleteAllowed = false;
    Editable = false;
    PageType = List;
    SourceTable = "Fixed Deposit Type";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("No. of Months"; Rec."No. of Months")
                {
                    ApplicationArea = All;
                }
                field("Interest Method"; Rec."Interest Method")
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

