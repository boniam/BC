#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532719 "Loan Linking"
{
    PageType = Card;
    SourceTable = "Loan Linking";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field("Entered By"; Rec."Entered By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Processed; Rec.Processed)
                {
                    ApplicationArea = All;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                }
            }
            part(Control8; "Loan Linking List")
            {
                SubPageLink = No = field("No.");
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Update Records")
            {
                ApplicationArea = All;
                Image = UpdateDescription;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    if Rec.Status = Rec.Status::Approved then begin
                        LoanLinkingLine.Reset;
                        LoanLinkingLine.SetRange(LoanLinkingLine.No, Rec."No.");
                        if LoanLinkingLine.Find('-') then begin
                            repeat
                                if Loans.Get(LoanLinkingLine."Loan No") then begin
                                    Loans."Loan Linking No." := LoanLinkingLine."Loan Linking No.";
                                    Loans.Modify;
                                end;
                            until LoanLinkingLine.Next = 0;
                        end;
                        Message('Update Successful');
                    end else
                        Error('Document must be approved');
                end;
            }
        }
    }

    var
        Loans: Record Loans;
        LoanLinkingLine: Record "Loan Linking Line";
}

