#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532240 pageextension70000112 extends "Assembly Order" 
{
    actions
    {

        //Unsupported feature: Code Modification on ""Copy Document"(Action 67).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CopyAssemblyDocument.SetAssemblyHeader(Rec);
            CopyAssemblyDocument.RUNMODAL;
            IF GET("Document Type","No.") THEN;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            CopyAssemblyDocument.SetAssemblyHeader(Rec);
            CopyAssemblyDocument.RUNMODAL;
            */
        //end;
    }
}
