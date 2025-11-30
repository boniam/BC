#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532080 pageextension70000013 extends "Item Card"
{
    layout
    {
        addafter("Last Date Modified")
        {
            field(Status; rec.Status)//TODO
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter(PreventNegInventoryDefaultNo)
        {
            field("Item G/L Budget Account"; rec."Item G/L Budget Account")
            {
                ApplicationArea = All;
            }
        }
    }
}
