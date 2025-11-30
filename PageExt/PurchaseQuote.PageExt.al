#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532103 pageextension70000024 extends "Purchase Quote" 
{
    layout
    {

        //Unsupported feature: Property Modification (SourceExpr) on ""Vendor Shipment No."(Control 16)".


        //Unsupported feature: Property Modification (Name) on ""Vendor Shipment No."(Control 16)".

        modify(Status)
        {
            Editable = true;
        }
    }
    actions
    {

        //Unsupported feature: Property Insertion (RunObject) on "Comment(Action 15)".


        //Unsupported feature: Property Insertion (RunPageLink) on "Comment(Action 15)".

        modify(Comment)
        {
            Visible = false;
        }

        //Unsupported feature: Code Modification on "CopyDocument(Action 66).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CopyPurchDoc.SetPurchHeader(Rec);
            CopyPurchDoc.RUNMODAL;
            CLEAR(CopyPurchDoc);
            IF GET("Document Type","No.") THEN;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..3
            */
        //end;
    }
}
