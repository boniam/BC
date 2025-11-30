#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532344 "Checkoff Advice"
{
    Editable = false;
    PageType = List;
    SourceTable = "Checkoff Advice Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No"; Rec."Entry No")
                {
                    ApplicationArea = All;
                }
                field("Advice Header No."; Rec."Advice Header No.")
                {
                    ApplicationArea = All;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                }
                field(Names; Rec.Names)
                {
                    ApplicationArea = All;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                }
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                }
                field(Period; Rec.Period)
                {
                    ApplicationArea = All;
                }
                field("Amount On"; Rec."Amount On")
                {
                    ApplicationArea = All;
                }
                field("Amount Off"; Rec."Amount Off")
                {
                    ApplicationArea = All;
                }
                field("Balance On"; Rec."Balance On")
                {
                    ApplicationArea = All;
                }
                field("Balance Off"; Rec."Balance Off")
                {
                    ApplicationArea = All;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ApplicationArea = All;
                }
                field("Advice Date"; Rec."Advice Date")
                {
                    ApplicationArea = All;
                }
                field(Interest; Rec.Interest)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Payroll No"; Rec."Payroll No")
                {
                    ApplicationArea = All;
                }
                field("Advice Type"; Rec."Advice Type")
                {
                    ApplicationArea = All;
                }
                field("Product Search Code"; Rec."Product Search Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Export New Loans")
            {
                ApplicationArea = All;
                Image = Export;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = XMLport "Monthly Advice New Loans";
                Visible = false;
            }
            action("Export Stoppages")
            {
                ApplicationArea = All;
                Image = stop;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = XMLport "Monthly Advice New Loans";
                Visible = false;
            }
            action("Export Adjustments")
            {
                ApplicationArea = All;
                Image = AlternativeAddress;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = XMLport "Monthly Advice New Loans";
                Visible = false;
            }
            action("Generate Advice")
            {
                ApplicationArea = All;
                Image = CreateLinesFromJob;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    //PeriodicActivities.MonthlyCheckoffAdvice();
                end;
            }
        }
    }

    var
        PeriodicActivities: Codeunit "Periodic Activities";
}

