#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532202 pageextension70000074 extends "Res. Availability Lines" 
{
    layout
    {
        modify(QtyOnAssemblyOrder)
        {
            Visible = false;
        }
    }

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        SetDateFilter;
        Res.CALCFIELDS(Capacity,"Qty. on Order (Job)","Qty. Quoted (Job)","Qty. on Service Order","Qty. on Assembly Order");
        CapacityAfterOrders := Res.Capacity - Res."Qty. on Order (Job)";
        CapacityAfterQuotes := CapacityAfterOrders - Res."Qty. Quoted (Job)";
        NetAvailability := CapacityAfterQuotes - Res."Qty. on Service Order" - Res."Qty. on Assembly Order";
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        SetDateFilter;
        Res.CALCFIELDS(Capacity,"Qty. on Order (Job)","Qty. Quoted (Job)","Qty. on Service Order");
        CapacityAfterOrders := Res.Capacity - Res."Qty. on Order (Job)";
        CapacityAfterQuotes := CapacityAfterOrders - Res."Qty. Quoted (Job)";
        NetAvailability := CapacityAfterQuotes - Res."Qty. on Service Order";
        */
    //end;
}
