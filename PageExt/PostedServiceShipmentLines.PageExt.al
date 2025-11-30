#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532311 pageextension70000183 extends "Posted Service Shipment Lines" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on "Dimenions(Action 21)".


        //Unsupported feature: Property Modification (Name) on "ItemInvoiceLines(Action 38)".

    }
    local procedure ShowDimensions()
    begin
        Rec.ShowDimensions;
    end;

    local procedure ShowItemTrackingLines()
    begin
        Rec.ShowItemTrackingLines;
    end;
}
