#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532275 "Appraisal Salary Details"
{
    PageType = Card;
    SourceTable = "Appraisal Salary Details";

    layout
    {
        area(content)
        {
            repeater(Control1102760000)
            {
                field("Loan No"; Rec."Loan No")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Client Code"; Rec."Client Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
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
                field("No Of Units"; Rec."No Of Units")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Multiplier Qualification"; Rec."Multiplier Qualification")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        /*
        
        //**Prevent modification of approved entries
        LoanApps.RESET;
        LoanApps.SETRANGE(LoanApps."Loan  No.","Loan No");
        IF LoanApps.FIND('-') THEN BEGIN
         IF LoanApps."Approval Status"=LoanApps."Approval Status"::Approved THEN BEGIN
          CurrPage.EDITABLE:=FALSE;
         END ELSE
          CurrPage.EDITABLE:=TRUE;
        END;
            */

    end;

    var
        LoanApps: Record Loans;
}

