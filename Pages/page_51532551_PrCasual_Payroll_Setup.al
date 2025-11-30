#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532551 "PrCasual Payroll Setup"
{
    ApplicationArea = All;
    PageType = Card;
    SourceTable = "PrCasual Payroll Setup";
    UsageCategory = Documents;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Normal Hours Rate per Hour"; Rec."Normal Hours Rate per Hour")
                {
                    ApplicationArea = All;
                }
                field("Overtime Hours Rate per Hour"; Rec."Overtime Hours Rate per Hour")
                {
                    ApplicationArea = All;
                }
                field("PHs and Weekends Rate per Hour"; Rec."PHs and Weekends Rate per Hour")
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

