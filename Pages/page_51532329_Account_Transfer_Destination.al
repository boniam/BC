#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532329 "Account Transfer Destination"
{
    PageType = ListPart;
    SourceTable = "Account Transfer Destination";

    layout
    {
        area(content)
        {
            repeater(Control1102760000)
            {
                field("Destination Account Type"; Rec."Destination Account Type")
                {
                    ApplicationArea = All;
                    Caption = 'Account Type';
                }
                field("Destination Account No."; Rec."Destination Account No.")
                {
                    ApplicationArea = All;
                    Caption = 'Account No.';
                }
                field("Product Name"; Rec."Product Name")
                {
                    ApplicationArea = All;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field("Destination Account Name"; Rec."Destination Account Name")
                {
                    ApplicationArea = All;
                    Caption = ' Account Name';
                }
                field("Destination Transaction Type"; Rec."Destination Transaction Type")
                {
                    ApplicationArea = All;
                    Caption = 'Transaction Type';
                }
                field("Destination Loan No."; Rec."Destination Loan No.")
                {
                    ApplicationArea = All;
                    Caption = 'Loan No.';
                }
                field("Destination Amount"; Rec."Destination Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Destination Amount';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(ActionGroup1000000002)
            {
                action("Import Bulk Refunds")
                {
                    ApplicationArea = All;
                    Image = ImportExcel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    //TODO  RunObject = XMLport "Account Transfer Destination Import";

                    trigger OnAction()
                    begin
                        /////ghhghghghg
                    end;
                }
                action("Print Report")
                {
                    ApplicationArea = All;
                    Caption = 'Print';
                    RunObject = Report "Account  Transfer Report";
                }
            }
        }
    }
}

