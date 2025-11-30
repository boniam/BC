#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532377 pageextension70000249 extends "Purchase Order List"
{
    Editable = true;
    layout
    {

        //Unsupported feature: Code Insertion on ""Shortcut Dimension 1 Code"(Control 113)".

        //trigger OnLookup(var Text: Text): Boolean
        //begin
        /*
        DimMgt.LookupDimValueCodeNoUpdate(1);
        */
        //end;


        //Unsupported feature: Code Insertion on ""Shortcut Dimension 2 Code"(Control 111)".

        //trigger OnLookup(var Text: Text): Boolean
        //begin
        /*
        DimMgt.LookupDimValueCodeNoUpdate(2);
        */
        //end;
    }
    actions
    {

        //Unsupported feature: Property Modification (Name) on "PostedPurchaseInvoices(Action 1102601032)".


        //Unsupported feature: Property Modification (Name) on "PostedPurchasePrepmtInvoices(Action 1102601033)".

        addafter(RemoveFromJobQueue)
        {
            action("Delivery Note")
            {
                ApplicationArea = All;

                trigger OnAction()
                begin
                    DMS.Reset;
                    // DMS.SetRange(DMS.Key, DMS.Key::"Delivery Note");
                    // if DMS.Find('-') then begin
                    //     Hyperlink(DMS."url path" + Rec."No.");
                    // end;
                end;
            }
        }
    }

    var
        DimMgt: Codeunit DimensionManagement;

    var
        DMS: Record "Document Attachment";
}
//TODO