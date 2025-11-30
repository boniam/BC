#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532070 pageextension70000008 extends "Customer Card"
{

    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Customer Card"(Page 21)".

    layout
    {
        modify(General)
        {
            Editable = DetailsEditable;
        }
        // modify(Communication)
        // {
        //     Editable = DetailsEditable;
        // }
        modify(Invoicing)
        {
            Editable = DetailsEditable;
        }
        modify(Payments)
        {
            Editable = DetailsEditable;
        }
        modify(Shipping)
        {
            Editable = DetailsEditable;
        }
        // modify("Foreign Trade")
        // {
        //     Editable = DetailsEditable;
        // }
        addafter("Last Date Modified")
        {
            field("Account Type"; rec."Account Type")
            {
                ApplicationArea = All;
            }
            field("Dont Charge Transactions"; rec."Dont Charge Transactions")
            {
                ApplicationArea = All;
            }
            field("Document Limit"; rec."Document Limit")
            {
                ApplicationArea = All;
            }
            field("Employee Job Group"; rec."Employee Job Group")
            {
                ApplicationArea = All;
            }
            field("Loan Qualification"; rec."Loan Qualification")
            {
                ApplicationArea = All;
            }
            field("Advice Method"; rec."Advice Method")
            {
                ApplicationArea = All;
            }
            field("Internal Staff Employer"; rec."Internal Staff Employer")
            {
                ApplicationArea = All;
            }
            field("Member No."; rec."Member No.")
            {
                ApplicationArea = All;
            }
            field("Monthly Rent"; rec."Monthly Rent")
            {
                ApplicationArea = All;
            }
            field("Rent Due"; rec."Rent Due")
            {
                ApplicationArea = All;
            }
            field(Status; rec.Status)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
    actions
    {

        //Unsupported feature: Property Modification (Name) on "NewBlanketSalesOrder(Action 1902575205)".


        //Unsupported feature: Property Modification (Name) on "NewSalesQuote(Action 1900246505)".


        //Unsupported feature: Property Modification (Name) on "NewSalesInvoice(Action 1906384905)".


        //Unsupported feature: Property Modification (Name) on "NewSalesOrder(Action 1904747105)".


        //Unsupported feature: Property Modification (Name) on "NewSalesCreditMemo(Action 1902583505)".


        //Unsupported feature: Property Modification (Name) on "NewSalesReturnOrder(Action 1905163705)".

        addfirst(Approval)
        {
            action("Reopen Document")
            {
                ApplicationArea = All;
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    if not Confirm(ConfirmMSG) then
                        exit;
                    // Status := Status::"Pending Approval";
                    Rec.Modify;
                end;
            }
        }
    }

    var
        DetailsEditable: Boolean;
        ConfirmMSG: label 'are you sure you want to set status of this document to open?';


    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ActivateFields;
    StyleTxt := SetStyle;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    ActivateFields;
    StyleTxt := SetStyle;
    SetControls;
    */
    //end;


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ActivateFields;

    IF NOT MapMgt.TestSetup THEN
      MapPointVisible := FALSE;

    CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..6
    SetControls;
    */
    //end;

    procedure SetControls()
    begin
        // if Status = Status::Approved then
        //TODO DetailsEditable := false else
        DetailsEditable := true;
    end;

    //Unsupported feature: Property Deletion (RefreshOnActivate).

}
