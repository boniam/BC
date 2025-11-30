#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532131 "prJournal Mapping"
{
    PageType = Card;
    SourceTable = "prJournal Trans Mapping";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Transaction Code"; Rec."Transaction Code")
                {
                    ApplicationArea = All;
                }
                field("GL Navision"; Rec."GL Navision")
                {
                    ApplicationArea = All;
                }
                field("GL Others"; Rec."GL Others")
                {
                    ApplicationArea = All;
                }
                field("Append StaffCode"; Rec."Append StaffCode")
                {
                    ApplicationArea = All;
                }
                field("Amount (Dr/Cr)"; Rec."Amount (Dr/Cr)")
                {
                    ApplicationArea = All;
                }
            }
            group(Analysis)
            {
                field(Analysis0; Rec.Analysis0)
                {
                    ApplicationArea = All;
                }
                field(Analysis1; Rec.Analysis1)
                {
                    ApplicationArea = All;
                }
                field(Analysis2; Rec.Analysis2)
                {
                    ApplicationArea = All;
                }
                field(Analysis3; Rec.Analysis3)
                {
                    ApplicationArea = All;
                }
                field(Analysis4; Rec.Analysis4)
                {
                    ApplicationArea = All;
                }
                field(Analysis5; Rec.Analysis5)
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

