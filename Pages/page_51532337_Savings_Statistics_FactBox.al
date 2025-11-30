#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532337 "Savings Statistics FactBox"
{
    Caption = 'Savings Statistics';
    PageType = CardPart;
    SourceTable = "Savings Accounts";

    layout
    {
        area(content)
        {
            group("Balance Details")
            {
                Caption = 'Balance Details';
            }
            field("No."; Rec."No.")
            {
                ApplicationArea = All;
                Caption = 'Account No.';

                trigger OnDrillDown()
                begin
                    ShowDetails;
                end;
            }
            field(Balance; Rec.Balance)
            {
                ApplicationArea = All;
            }
            field("Balance (LCY)"; Rec."Balance (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

                trigger OnDrillDown()
                var
                    DtldCustLedgEntry: Record "Savings Ledger Entry";
                    CustLedgEntry: Record "Savings Ledger Entry";
                begin
                    /*DtldCustLedgEntry.SETRANGE("Customer No.","No.");
                    //COPYFILTER("Global Dimension 1 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 1");
                    //COPYFILTER("Global Dimension 2 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 2");
                    //COPYFILTER("Currency Filter",DtldCustLedgEntry."Currency Code");
                    CustLedgEntry.DrillDownOnEntries(DtldCustLedgEntry);
                    */

                end;
            }
            group(OD)
            {
                Caption = 'Overdraft';
                field("Authorised Over Draft"; Rec."Authorised Over Draft")
                {
                    ApplicationArea = All;
                }
            }
            group(UE)
            {
                Caption = 'Uncleared Effects';
                field("Uncleared Cheques"; Rec."Uncleared Cheques")
                {
                    ApplicationArea = All;
                }
                field("Lien Placed"; Rec."Lien Placed")
                {
                    ApplicationArea = All;
                }
                field("ATM Transactions"; Rec."ATM Transactions")
                {
                    ApplicationArea = All;
                }
            }
            group(AB)
            {
                Caption = 'Available Balance';
                field(MinBalance; MinBalance)
                {
                    ApplicationArea = All;
                    Caption = 'Minumum Balance';
                }
                field("(""Balance (LCY)""+""Authorised Over Draft"")-(""Uncleared Cheques""+""ATM Transactions""+MinBalance+""Lien Placed"")"; (Rec."Balance (LCY)" + Rec."Authorised Over Draft") - (Rec."Uncleared Cheques" + Rec."ATM Transactions" + MinBalance + Rec."Lien Placed"))
                {
                    ApplicationArea = All;
                    Caption = 'Available Balance';
                }
                field("Savings Interest Earned"; Rec."Savings Interest Earned")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin

        MinBalance := 0;
        if ProdType.Get(Rec."Product Type") then begin
            MinBalance := ProdType."Minimum Balance";
        end;
    end;

    var
        Text000: label 'Overdue Amounts (LCY) as of %1';
        ProdType: Record "Product Factory";
        MinBalance: Decimal;

    local procedure ShowDetails()
    begin
        Page.Run(Page::"Savings Account Card", Rec);
    end;
}

