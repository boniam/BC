#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532669 "Prod. Appraisal Salary Set-up"
{
    PageType = Card;
    SourceTable = "Prod. Appraisal Salary Set-up";

    layout
    {
        area(content)
        {
            repeater(Control1102760000)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Amount Calculation Method"; Rec."Amount Calculation Method")
                {
                    ApplicationArea = All;
                }
                field("Rate Per unit"; Rec."Rate Per unit")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Multiplier Qualification"; Rec."Multiplier Qualification")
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

