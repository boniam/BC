#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532094 pageextension70000020 extends "Sales Invoice" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on ""Invoice_CustomerCard"(Action 60)".


        //Unsupported feature: Property Insertion (RunObject) on "Comment(Action 21)".


        //Unsupported feature: Property Insertion (RunPageLink) on "Comment(Action 21)".

        modify(Comment)
        {
            Visible = false;
        }

        //Unsupported feature: Code Modification on ""Copy Document"(Action 64).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CopySalesDoc.SetSalesHeader(Rec);
            CopySalesDoc.RUNMODAL;
            CLEAR(CopySalesDoc);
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
