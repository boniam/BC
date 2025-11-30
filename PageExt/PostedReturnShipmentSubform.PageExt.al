#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532328 pageextension70000200 extends "Posted Return Shipment Subform" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on "Comments(Action 1907504604)".


        //Unsupported feature: Property Modification (Name) on "ItemTrackingEntries(Action 1905987604)".


        //Unsupported feature: Property Modification (Name) on "ItemCreditMemoLines(Action 1903100004)".


        //Unsupported feature: Code Modification on "ItemCreditMemoLines(Action 1903100004).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            PageShowItemPurchCrMemoLines;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            ShowItemPurchCrMemoLines;
            */
        //end;
    }

    //Unsupported feature: Property Modification (Name) on "PageShowItemPurchCrMemoLines(PROCEDURE 2)".


    local procedure ShowItemTrackingLines()
    begin
        Rec.ShowItemTrackingLines;
    end;

    local procedure ShowLineComments()
    begin
        Rec.ShowLineComments;
    end;
}
