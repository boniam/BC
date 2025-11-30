#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532032 "HR Professional Bodies List"
{
    ApplicationArea = All;
    CardPageID = "HR Professional bodies";
    PageType = List;
    SourceTable = "HR Professional body Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                }
                field("Date Created"; Rec."Date Created")
                {
                    ApplicationArea = All;
                }
                field("Professional Body"; Rec."Professional Body")
                {
                    ApplicationArea = All;
                }
                field(Members; Rec.Members)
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

