#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532530 "Quotation Request Vendors"
{
    PageType = List;
    SourceTable = "Quotation Request Vendors";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Requisition Document No."; Rec."Requisition Document No.")
                {
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                }
                field("Vendor Name"; Rec."Vendor Name")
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
            action("Print/Preview")
            {
                ApplicationArea = All;
                Caption = 'Print/Preview';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    PQH.SetRecfilter;
                    PQH.SetFilter(PQH."Document Type", '%1', Rec."Document Type");
                    PQH.SetFilter("No.", Rec."Requisition Document No.");

                    repvend.SetTableview(PQH);
                    repvend.Run;
                end;
            }
        }
    }

    var
        PQH: Record "Purchase Quote Header";
        repvend: Report "RFQ Report";
        QuotationRequestVendors: Record "Quotation Request Vendors";
}

