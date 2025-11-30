#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532292 "Msacco Loans"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "M-SACCO Loans";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry no"; Rec."Entry no")
                {
                    ApplicationArea = All;
                }
                field(DocumentNo; Rec.DocumentNo)
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field("Requested Amount"; Rec."Requested Amount")
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Date Posted"; Rec."Date Posted")
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
                field("STO Amount"; Rec."STO Amount")
                {
                    ApplicationArea = All;
                }
                field("Total loans"; Rec."Total loans")
                {
                    ApplicationArea = All;
                }
                field("Latest Salary Amount"; Rec."Latest Salary Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Qualified Amount';
                }
            }
        }
    }

    actions
    {
    }
}

