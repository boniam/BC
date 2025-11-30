#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532092 pageextension70000019 extends "Sales Order" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on "PagePostedSalesPrepaymentInvoices(Action 234)".


        //Unsupported feature: Property Modification (Name) on "PagePostedSalesPrepaymentCrMemos(Action 235)".


        //Unsupported feature: Property Insertion (RunObject) on "Comment(Action 37)".


        //Unsupported feature: Property Insertion (RunPageLink) on "Comment(Action 37)".


        //Unsupported feature: Property Modification (Name) on "MoveNegativeLines(Action 154)".


        //Unsupported feature: Property Modification (Name) on "PreviewPosting(Action 51)".

        modify(Comment)
        {
            Visible = false;
        }

        //Unsupported feature: Code Modification on "CopyDocument(Action 68).OnAction".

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
