#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532347 "Checkoff Buffer"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "Checkoff Buffer";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Upload No."; Rec."Upload No.")
                {
                    ApplicationArea = All;
                }
                field(Payroll; Rec.Payroll)
                {
                    ApplicationArea = All;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                }
                field("Loan No"; Rec."Loan No")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field(Interest; Rec.Interest)
                {
                    ApplicationArea = All;
                }
                field("Search Code"; Rec."Search Code")
                {
                    ApplicationArea = All;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                }
                field("Checkoff No"; Rec."Checkoff No")
                {
                    ApplicationArea = All;
                }
                field("Savings Account"; Rec."Savings Account")
                {
                    ApplicationArea = All;
                }
                field("Credit Account"; Rec."Credit Account")
                {
                    ApplicationArea = All;
                }
                field("Upload Response"; Rec."Upload Response")
                {
                    ApplicationArea = All;
                }
                field("Not Found"; Rec."Not Found")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Validate Buffer")
            {
                ApplicationArea = All;
                Image = Accounts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    MsgValidate: label 'Validation Successful';
                begin
                    PeriodicCheckoff.CheckoffValidate(Rec);
                    //**MESSAGE(MsgValidate);
                end;
            }
            action("Import Checkoff")
            {
                ApplicationArea = All;
                Image = import;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = XMLport "Checkoff Buffer";
            }
            action("Consolidtae Data")
            {
                ApplicationArea = All;
                Image = GetEntries;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    PeriodicCheckoff.ConsolidateBuffer(Rec);
                end;
            }
        }
    }

    var
        PeriodicCheckoff: Codeunit "Periodic Activities";
}

