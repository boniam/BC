#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532950 "Member Category"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "Member Category";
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
                field("Registration Fee"; Rec."Registration Fee")
                {
                    ApplicationArea = All;
                }
                field("Share Capital"; Rec."Share Capital")
                {
                    ApplicationArea = All;
                }
                field("Max. Installment"; Rec."Max. Installment")
                {
                    ApplicationArea = All;
                }
                field("Default Share Capital"; Rec."Default Share Capital")
                {
                    ApplicationArea = All;
                }
                field("Default Share Deposit"; Rec."Default Share Deposit")
                {
                    ApplicationArea = All;
                }
                field(Checkoff; Rec.Checkoff)
                {
                    ApplicationArea = All;
                }
                field("Can Take Loan"; Rec."Can Take Loan")
                {
                    ApplicationArea = All;
                }
                field("Auto Generate Staff No"; Rec."Auto Generate Staff No")
                {
                    ApplicationArea = All;
                }
                field(Acronym; Rec.Acronym)
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
                field("Premier Club Min.Deposits"; Rec."Premier Club Min.Deposits")
                {
                    ApplicationArea = All;
                }
                field("Member Nos."; Rec."Member Nos.")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control15; Notes)
            {
            }
            systempart(Control16; MyNotes)
            {
            }
            systempart(Control17; Links)
            {
            }
        }
    }

    actions
    {
    }
}

