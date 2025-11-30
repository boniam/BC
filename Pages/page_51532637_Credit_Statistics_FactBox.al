#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532637 "Credit Statistics FactBox"
{
    Caption = 'Credit Statistics FactBox';
    PageType = CardPart;
    SourceTable = "Credit Accounts";

    layout
    {
        area(content)
        {
            field("No."; Rec."No.")
            {
                ApplicationArea = All;
                Caption = 'Customer No.';

                trigger OnDrillDown()
                begin
                    ShowDetails;
                end;
            }
            field(Name; Rec.Name)
            {
                ApplicationArea = All;
            }
            field("Total Loan Balance"; Rec."Total Loan Balance")
            {
                ApplicationArea = All;
            }
            field("Total Interest Balance"; Rec."Total Interest Balance")
            {
                ApplicationArea = All;
            }
            field("Total Principal Balance"; Rec."Total Principal Balance")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        CalcNoOfRecords;
    end;

    trigger OnFindRecord(Which: Text): Boolean
    begin
        NoOfQuotes := 0;
        NoOfOrders := 0;
        NoOfInvoices := 0;
        NoOfCreditMemos := 0;
        NoOfPostedShipments := 0;
        NoOfPostedInvoices := 0;
        NoOfPostedCreditMemos := 0;

        exit(Rec.Find(Which));
    end;

    trigger OnOpenPage()
    begin
        CalcNoOfRecords;
    end;

    var
        NoOfQuotes: Integer;
        NoOfOrders: Integer;
        NoOfInvoices: Integer;
        NoOfCreditMemos: Integer;
        NoOfPostedShipments: Integer;
        NoOfPostedInvoices: Integer;
        NoOfPostedCreditMemos: Integer;

    local procedure ShowDetails()
    begin
        Page.Run(Page::"Customer Card", Rec);
    end;

    local procedure CalcNoOfRecords()
    var
        ServHeader: Record "Service Header";
        ServShptHeader: Record "Service Shipment Header";
        ServInvHeader: Record "Service Invoice Header";
        ServCrMemoHeader: Record "Service Cr.Memo Header";
    begin
        ServHeader.Reset;
        ServHeader.SetRange("Document Type", ServHeader."document type"::Quote);
        ServHeader.SetRange("Customer No.", Rec."No.");
        NoOfQuotes := ServHeader.Count;

        ServHeader.Reset;
        ServHeader.SetRange("Document Type", ServHeader."document type"::Order);
        ServHeader.SetRange("Customer No.", Rec."No.");
        NoOfOrders := ServHeader.Count;

        ServHeader.Reset;
        ServHeader.SetRange("Document Type", ServHeader."document type"::Invoice);
        ServHeader.SetRange("Customer No.", Rec."No.");
        NoOfInvoices := ServHeader.Count;

        ServHeader.Reset;
        ServHeader.SetRange("Document Type", ServHeader."document type"::"Credit Memo");
        ServHeader.SetRange("Customer No.", Rec."No.");
        NoOfCreditMemos := ServHeader.Count;

        ServShptHeader.Reset;
        ServShptHeader.SetRange("Customer No.", Rec."No.");
        NoOfPostedShipments := ServShptHeader.Count;

        ServInvHeader.Reset;
        ServInvHeader.SetRange("Customer No.", Rec."No.");
        NoOfPostedInvoices := ServInvHeader.Count;

        ServCrMemoHeader.Reset;
        ServCrMemoHeader.SetRange("Customer No.", Rec."No.");
        NoOfPostedCreditMemos := ServCrMemoHeader.Count;
    end;
}

