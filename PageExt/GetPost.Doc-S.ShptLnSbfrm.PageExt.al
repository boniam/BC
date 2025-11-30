#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532300 pageextension70000172 extends "Get Post.Doc - S.ShptLn Sbfrm" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on "ShowDocument(Action 1902759804)".


        //Unsupported feature: Property Modification (Name) on "ItemTrackingLines(Action 1901652604)".


        //Unsupported feature: Code Modification on "ItemTrackingLines(Action 1901652604).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            ItemTrackingLines;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            PostedShipmentItemTrackingLns;
            */
        //end;
    }

    local procedure PostedShipmentItemTrackingLns()
    begin
        GetSelectedLine(Rec);
        Rec.ShowItemTrackingLines;
    end;
}
