#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532108 pageextension70000027 extends "Purchase Credit Memo" 
{
    actions
    {

        //Unsupported feature: Property Insertion (RunObject) on "Comment(Action 17)".


        //Unsupported feature: Property Insertion (RunPageLink) on "Comment(Action 17)".

        modify(Comment)
        {
            Visible = false;
        }

        //Unsupported feature: Code Modification on ""Copy Document"(Action 54).OnAction".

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


    //Unsupported feature: Property Modification (Subtype) on "UserMgt(Variable 1004)".

    //var
        //>>>> ORIGINAL VALUE:
        //UserMgt : "User Setup Management";
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //UserMgt : UnknownCodeunit39005487;
        //Variable type has not been exported.


    //Unsupported feature: Code Modification on "OnNewRecord".

    //trigger OnNewRecord(BelowxRec: Boolean)
    //>>>> ORIGINAL CODE:
    //begin
        /*
        "Responsibility Center" := UserMgt.GetPurchasesFilter;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        "Responsibility Center" := UserMgt.GetPurchasesFilter;
         //Add dimensions if set by default here
         "Shortcut Dimension 1 Code":=UserMgt.GetSetDimensions(USERID,1);
         VALIDATE("Shortcut Dimension 1 Code");
         "Shortcut Dimension 2 Code":=UserMgt.GetSetDimensions(USERID,2);
         VALIDATE("Shortcut Dimension 2 Code");
        */
    //end;
}
