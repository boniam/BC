#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532170 pageextension70000058 extends "Reverse Transaction Entries"
{
    actions
    {
        addafter("VAT Ledger")
        {
            action("<Action57>")
            {
                ApplicationArea = All;
                Caption = 'Credit Ledger';

                trigger OnAction()
                begin
                    //TODO  ReversalEntry.ShowCreditAccLedgEntries;
                end;
            }
            action("<Action56>")
            {
                ApplicationArea = All;
                Caption = 'Savings Ledger';

                trigger OnAction()
                begin
                    //TODO  ReversalEntry.ShowSavingAccLedgEntries;
                end;
            }
        }
        addafter("Re&versing")
        {
            action(SendApprovalRequest)
            {
                ApplicationArea = All;
                Caption = 'Send A&pproval Request';
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = New;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    //CompInfo.GET;
                    VarVariant := Rec;
                    if CustomApprovalsCodeunit.CheckApprovalsWorkflowEnabled(VarVariant) then
                        CustomApprovalsCodeunit.OnSendDocForApproval(VarVariant);
                end;
            }
        }
    }

    var
        CustomApprovalsCodeunit: Codeunit "Custom Approvals Codeunit";
        VarVariant: Variant;

    //Unsupported feature: Variable Insertion (Variable: SavLedgEntry) (VariableCollection) on "GetEntryTypeText(PROCEDURE 3)".


    //Unsupported feature: Variable Insertion (Variable: CredLedEntry) (VariableCollection) on "GetEntryTypeText(PROCEDURE 3)".



    //Unsupported feature: Code Modification on "GetEntryTypeText(PROCEDURE 3)".

    //procedure GetEntryTypeText();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CASE "Entry Type" OF
      "Entry Type"::"G/L Account":
        EXIT(GLEntry.TABLECAPTION);
    #4..6
        EXIT(VendLedgEntry.TABLECAPTION);
      "Entry Type"::"Bank Account":
        EXIT(BankAccLedgEntry.TABLECAPTION);
      "Entry Type"::"Fixed Asset":
        EXIT(FALedgEntry.TABLECAPTION);
      "Entry Type"::Maintenance:
    #13..15
      ELSE
        EXIT(FORMAT("Entry Type"));
    END;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9
      //Bett
      "Entry Type"::Savings:
        EXIT(SavLedgEntry.TABLECAPTION);
      "Entry Type"::Credit:
        EXIT(CredLedEntry.TABLECAPTION);
      //Bett
    #10..18
    */
    //end;
}
